-- The Valley EMS — publish the approved Air 1 SOPs.
-- This updates ONLY the Air 1 department.
-- Safe to run again: section 1 is upserted by department + section number.
-- EMS, FTO, and SWAT Medics sections are not modified.

insert into public.sop_sections
  (department_id, section_number, title, content, sort_order, published)
select d.id, '1', 'Air 1 Standard Operating Procedures', $air1_sops$
### 1.1 Air 1 Responsibilities

- Air 1 is responsible for providing aerial medical support and assisting ground EMS units.
- Maintain communication with EMS Command and ground units.
- Provide an aerial overview of emergency scenes when needed.
- Assist in locating injured individuals in hard-to-reach areas.

### 1.2 Deployment & Activation Requirements

- Air 1 may activate without prior authorization.
- Air 1 may only activate when **3 or more EMS personnel are actively on duty**.
- If fewer than 3 EMS personnel are active, Air 1 must remain inactive.
- Air 1 should not be deployed without a valid reason or active assignment.

### 1.3 Communication

- Air 1 must maintain radio communication with EMS Dispatch and ground units.
- Provide updates regarding landing zones, patient locations, and scene conditions.

### 1.4 Landing & Safety

- Always ensure the landing area is clear and safe before landing.
- Avoid landing near civilians, vehicles, or other hazards.
- Coordinate with ground units before landing at an active emergency scene.
- Do not perform unnecessary or reckless flight maneuvers.

### 1.5 Medical Support & Coordination

- Air 1 should assist with locating patients and transporting medical personnel when appropriate.
- Coordinate with ground EMS units to ensure patients receive proper medical attention.
- Air 1 should prioritize patient safety and follow EMS procedures throughout every deployment.
$air1_sops$, 1, true
from public.departments d
where d.slug = 'air1'
on conflict (department_id, section_number) do update
set title = excluded.title,
    content = excluded.content,
    sort_order = excluded.sort_order,
    published = true,
    updated_at = now();

-- Verify the Air 1 section is published.
select d.name as department, s.section_number, s.title, s.published,
       length(s.content) as content_characters
from public.sop_sections s
join public.departments d on d.id = s.department_id
where d.slug = 'air1'
order by s.sort_order, s.section_number;
