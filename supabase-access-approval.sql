-- The Valley EMS SOP portal: Super Owner-controlled management access
-- Run once in Supabase SQL Editor AFTER the existing schema.
alter table public.profiles
  add column if not exists access_status text not null default 'pending'
  check (access_status in ('pending','approved','denied')),
  add column if not exists is_super_owner boolean not null default false;

-- Ensure the browser client can read its profile; RLS still limits which rows are visible.
grant usage on schema public to authenticated;
grant select on public.profiles to authenticated;

-- Existing owner accounts remain approved; everyone else must be approved by Super Owner.
update public.profiles
set access_status = case when role = 'owner' then 'approved' else 'pending' end
where access_status is distinct from case when role = 'owner' then 'approved' else 'pending' end;

create or replace function public.is_super_owner()
returns boolean
language sql stable security definer
set search_path = public
as $$
  select exists (
    select 1 from public.profiles
    where id = auth.uid() and active = true and is_super_owner = true
  );
$$;

-- Management permissions are only effective after approval.
create or replace function public.my_role()
returns text
language sql stable security definer
set search_path = public
as $$
  select case when is_super_owner then 'owner' else role end from public.profiles
  where id = auth.uid() and active = true
    and (access_status = 'approved' or is_super_owner = true)
$$;

create or replace function public.can_manage_department(target uuid)
returns boolean
language sql stable security definer
set search_path = public
as $$
  select exists (
    select 1 from public.profiles p
    where p.id = auth.uid() and p.active = true
      and (p.is_super_owner = true
        or p.role in ('owner','admin')
        or (p.role in ('department_head','editor') and p.department_id = target))
      and (p.access_status = 'approved' or p.is_super_owner = true)
  );
$$;

-- The Super Owner is the only account allowed to approve or deny management access.
create or replace function public.review_management_access(target_user uuid, decision text)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  if not public.is_super_owner() then
    raise exception 'Only the Super Owner can review management access requests';
  end if;
  if decision not in ('approved','denied') then
    raise exception 'Decision must be approved or denied';
  end if;
  update public.profiles
  set access_status = decision,
      active = true
  where id = target_user;
  if not found then
    raise exception 'Account not found';
  end if;
end;
$$;

revoke all on function public.review_management_access(uuid,text) from public, anon;
grant execute on function public.review_management_access(uuid,text) to authenticated;

-- Prevent ordinary admins from changing approval/super-owner flags directly.
revoke update on public.profiles from authenticated;
grant update (display_name, role, department_id, active) on public.profiles to authenticated;

-- Ensure a Super Owner can still review requests through the protected RPC.
-- The existing profile SELECT policy lets users see their own profile and
-- owners/admins see staff; add Super Owner visibility for all pending requests.
drop policy if exists "Super Owner reads all profiles" on public.profiles;
create policy "Super Owner reads all profiles" on public.profiles
for select using (public.is_super_owner());

-- Bootstrap your own account exactly once after signing up:
-- Replace the UUID with your Supabase Authentication user UUID.
-- update public.profiles
-- set role = 'owner', active = true, access_status = 'approved', is_super_owner = true
-- where id = 'YOUR_AUTH_USER_UUID';


-- Ensure the independent EMS department records exist.
insert into public.departments(slug,name,description,sort_order,enabled) values
 ('ems','Valley Emergency Medical Services','Department-wide rules, responsibilities, training standards, and operational procedures for EMS personnel.',1,true),
 ('fto','Field Training Officers','EMS Field Training Officer standards, responsibilities, and training procedures.',2,true),
 ('swat-medics','SWAT Medics','EMS SWAT Medic certification, selection, and operational standards.',3,true),
 ('air1','Air 1','EMS Air 1 certification and operational standards.',4,true)
on conflict (slug) do update set
 name=excluded.name, description=excluded.description,
 sort_order=excluded.sort_order, enabled=excluded.enabled;

-- Ensure the 12 EMS section headings exist as unpublished drafts.
insert into public.sop_sections
  (department_id,section_number,title,content,sort_order,published)
select d.id,v.section_number,v.title,'',v.sort_order,false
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
on conflict (department_id,section_number) do nothing;
