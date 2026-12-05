-- The Valley EMS — create the 12 agreed EMS SOP headings as unpublished drafts.
-- Safe to run more than once. Existing section numbers are left untouched.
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

-- FTO, SWAT Medics, and Air 1 are intentionally left empty for later setup.
