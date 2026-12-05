-- The Valley EMS SOP Management — independent Supabase schema
-- Run this entire file in Supabase SQL Editor.
create extension if not exists pgcrypto;

create table if not exists public.departments (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  name text not null,
  description text not null default '',
  sort_order integer not null default 0,
  enabled boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default '',
  email text not null default '',
  role text not null default 'viewer' check (role in ('owner','admin','department_head','editor','viewer')),
  access_status text not null default 'pending' check (access_status in ('pending','approved','denied')),
  is_super_owner boolean not null default false,
  department_id uuid references public.departments(id) on delete set null,
  active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.profiles add column if not exists access_status text not null default 'pending' check (access_status in ('pending','approved','denied'));
alter table public.profiles add column if not exists is_super_owner boolean not null default false;

create table if not exists public.sop_sections (
  id uuid primary key default gen_random_uuid(),
  department_id uuid not null references public.departments(id) on delete cascade,
  section_number text not null,
  title text not null,
  content text not null default '',
  sort_order integer not null default 0,
  published boolean not null default false,
  updated_by uuid references auth.users(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique(department_id, section_number)
);

create table if not exists public.audit_log (
  id bigint generated always as identity primary key,
  actor_id uuid references auth.users(id) on delete set null,
  action text not null,
  table_name text not null,
  record_id text,
  department_id uuid,
  summary jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create index if not exists sop_sections_department_order_idx
  on public.sop_sections(department_id, sort_order, section_number);
create index if not exists audit_log_created_idx on public.audit_log(created_at desc);

insert into public.departments(slug,name,description,sort_order) values
 ('ems','Valley Emergency Medical Services','Department-wide rules, responsibilities, training standards, and operational procedures for EMS personnel.',1),
 ('fto','Field Training Officers','EMS Field Training Officer standards, responsibilities, and training procedures.',2),
 ('swat-medics','SWAT Medics','EMS SWAT Medic certification, selection, and operational standards.',3),
 ('air1','Air 1','EMS Air 1 certification and operational standards.',4)
on conflict(slug) do update set name=excluded.name, description=excluded.description, sort_order=excluded.sort_order;

-- Create the 12 agreed EMS handbook headings as unpublished drafts.
-- FTO, SWAT Medics, and Air 1 intentionally start with no SOP sections.
insert into public.sop_sections
  (department_id, section_number, title, content, sort_order, published)
select d.id, v.section_number, v.title, '', v.sort_order, false
from public.departments d
cross join (values
  ('1','General Regulations',1),
  ('2','Rank Structure & Hierarchy',2),
  ('3','Professional Conduct',3),
  ('4','On-Duty Regulations',4),
  ('5','Medical Operations',5),
  ('6','Radio Communications',6),
  ('7','Patrol & Deployment',7),
  ('8','Training & Certifications',8),
  ('9','Promotions & Evaluations',9),
  ('10','Disciplinary Procedures',10),
  ('11','Patient Rights & Medical Ethics',11),
  ('12','Administrative Procedures',12)
) as v(section_number,title,sort_order)
where d.slug='ems'
on conflict (department_id, section_number) do nothing;


create or replace function public.set_updated_at()
returns trigger language plpgsql as $$
begin new.updated_at = now(); return new; end; $$;

drop trigger if exists departments_updated_at on public.departments;
create trigger departments_updated_at before update on public.departments
for each row execute function public.set_updated_at();
drop trigger if exists profiles_updated_at on public.profiles;
create trigger profiles_updated_at before update on public.profiles
for each row execute function public.set_updated_at();
drop trigger if exists sop_sections_updated_at on public.sop_sections;
create trigger sop_sections_updated_at before update on public.sop_sections
for each row execute function public.set_updated_at();

create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles(id, display_name, email, role, active)
  values (new.id, coalesce(new.raw_user_meta_data->>'name',''), coalesce(new.email,''), 'viewer', true)
  on conflict(id) do nothing;
  return new;
end; $$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
for each row execute function public.handle_new_user();

create or replace function public.my_role()
returns text language sql stable security definer set search_path = public as $$
  select case when is_super_owner then 'owner' else role end from public.profiles where id = auth.uid() and active = true and (access_status = 'approved' or is_super_owner = true)
$$;
create or replace function public.can_manage_department(target uuid)
returns boolean language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from public.profiles p
    where p.id = auth.uid() and p.active = true
      and (p.is_super_owner = true or p.role in ('owner','admin')
        or (p.role in ('department_head','editor') and p.department_id = target))
      and (p.access_status = 'approved' or p.is_super_owner = true)
  )
$$;

alter table public.departments enable row level security;
alter table public.profiles enable row level security;
alter table public.sop_sections enable row level security;
alter table public.audit_log enable row level security;

drop policy if exists "Public can read enabled departments" on public.departments;
create policy "Public can read enabled departments" on public.departments for select using (enabled = true or public.my_role() in ('owner','admin'));
drop policy if exists "Admins manage departments" on public.departments;
create policy "Admins manage departments" on public.departments for all using (public.my_role() in ('owner','admin')) with check (public.my_role() in ('owner','admin'));

drop policy if exists "Users read own profile or admins read all" on public.profiles;
create policy "Users read own profile or admins read all" on public.profiles for select using (id = auth.uid() or public.my_role() in ('owner','admin'));
drop policy if exists "Owners and admins manage profiles" on public.profiles;
drop policy if exists "Owners and admins update profiles" on public.profiles;
create policy "Owners and admins update profiles" on public.profiles for update
using (public.my_role() = 'owner' or (public.my_role() = 'admin' and role <> 'owner'))
with check (public.my_role() = 'owner' or (public.my_role() = 'admin' and role <> 'owner'));

drop policy if exists "Public can read published SOP sections" on public.sop_sections;
create policy "Public can read published SOP sections" on public.sop_sections for select using (published = true or public.can_manage_department(department_id));
drop policy if exists "Authorized staff insert SOP sections" on public.sop_sections;
create policy "Authorized staff insert SOP sections" on public.sop_sections for insert with check (public.can_manage_department(department_id));
drop policy if exists "Authorized staff update SOP sections" on public.sop_sections;
create policy "Authorized staff update SOP sections" on public.sop_sections for update using (public.can_manage_department(department_id)) with check (public.can_manage_department(department_id));
drop policy if exists "Authorized staff delete SOP sections" on public.sop_sections;
create policy "Authorized staff delete SOP sections" on public.sop_sections for delete using (public.can_manage_department(department_id));

drop policy if exists "Admins read audit log" on public.audit_log;
create policy "Admins read audit log" on public.audit_log for select using (public.my_role() in ('owner','admin'));
-- Audit entries are written by database triggers, not directly by browser clients.
revoke insert, update, delete on public.audit_log from anon, authenticated;

create or replace function public.write_sop_audit()
returns trigger language plpgsql security definer set search_path = public as $$
declare dept uuid; rec text; act text; secno text; sectitle text;
begin
  if tg_op = 'DELETE' then
    dept := old.department_id; rec := old.id::text; act := 'DELETE';
    secno := old.section_number; sectitle := old.title;
  else
    dept := new.department_id; rec := new.id::text;
    act := case when tg_op = 'INSERT' then 'INSERT' else 'UPDATE' end;
    secno := new.section_number; sectitle := new.title;
  end if;
  insert into public.audit_log(actor_id, action, table_name, record_id, department_id, summary)
  values(auth.uid(), act, 'sop_sections', rec, dept,
    jsonb_build_object('section_number', secno, 'title', sectitle));
  if tg_op = 'DELETE' then return old; else return new; end if;
end; $$;
drop trigger if exists sop_sections_audit on public.sop_sections;
create trigger sop_sections_audit after insert or update or delete on public.sop_sections
for each row execute function public.write_sop_audit();

-- After creating your own account in the panel, promote that account once:
-- update public.profiles set role='owner', display_name='Your Name' where id='AUTH_USER_UUID';

-- Record department and staff-permission changes in the audit log as well.
create or replace function public.write_admin_audit()
returns trigger language plpgsql security definer set search_path = public as $$
declare rec text; dept uuid; act text; details jsonb;
begin
  if tg_op = 'DELETE' then
    rec := old.id::text; act := 'DELETE';
    if tg_table_name = 'profiles' then dept := old.department_id; details := jsonb_build_object('email',old.email,'role',old.role);
    else details := jsonb_build_object('name',old.name,'slug',old.slug); end if;
  else
    rec := new.id::text; act := case when tg_op='INSERT' then 'INSERT' else 'UPDATE' end;
    if tg_table_name = 'profiles' then dept := new.department_id; details := jsonb_build_object('email',new.email,'role',new.role);
    else details := jsonb_build_object('name',new.name,'slug',new.slug); end if;
  end if;
  insert into public.audit_log(actor_id,action,table_name,record_id,department_id,summary)
  values(auth.uid(),act,tg_table_name,rec,dept,details);
  if tg_op='DELETE' then return old; else return new; end if;
end; $$;
drop trigger if exists departments_audit on public.departments;
create trigger departments_audit after insert or update or delete on public.departments
for each row execute function public.write_admin_audit();
drop trigger if exists profiles_audit on public.profiles;
create trigger profiles_audit after update on public.profiles
for each row execute function public.write_admin_audit();


-- Preserve previous subsection wording whenever an SOP section is updated.
create table if not exists public.sop_revisions (
  id uuid primary key default gen_random_uuid(),
  section_id uuid not null references public.sop_sections(id) on delete cascade,
  content text not null,
  actor_id uuid references auth.users(id) on delete set null,
  created_at timestamptz not null default now()
);
create index if not exists sop_revisions_section_created_idx
  on public.sop_revisions(section_id, created_at desc);
alter table public.sop_revisions enable row level security;
drop policy if exists "Authorized staff read revisions" on public.sop_revisions;
create policy "Authorized staff read revisions" on public.sop_revisions
  for select using (exists (
    select 1 from public.sop_sections s
    where s.id = sop_revisions.section_id
      and public.can_manage_department(s.department_id)
  ));
drop policy if exists "Authorized staff restore revisions" on public.sop_revisions;
create policy "Authorized staff restore revisions" on public.sop_revisions
  for insert with check (exists (
    select 1 from public.sop_sections s
    where s.id = sop_revisions.section_id
      and public.can_manage_department(s.department_id)
  ));
create or replace function public.capture_sop_revision()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if old.content is distinct from new.content then
    insert into public.sop_revisions(section_id,content,actor_id)
    values(old.id,old.content,auth.uid());
  end if;
  return new;
end; $$;
drop trigger if exists sop_sections_revision on public.sop_sections;
create trigger sop_sections_revision before update on public.sop_sections
for each row execute function public.capture_sop_revision();
-- Explicit API grants; row-level security above remains the authorization layer.
grant usage on schema public to anon, authenticated;
grant select on public.departments to anon, authenticated;
grant insert, update, delete on public.departments to authenticated;
grant select, update on public.profiles to authenticated;
grant select on public.sop_sections to anon, authenticated;
grant insert, update, delete on public.sop_sections to authenticated;
grant select on public.audit_log to authenticated;
grant select, insert on public.sop_revisions to authenticated;

