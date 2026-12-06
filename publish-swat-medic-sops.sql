-- The Valley EMS — publish the approved SWAT Medic SOPs.
-- This updates ONLY the SWAT Medics department.
-- Safe to run again: section 1 is upserted by department + section number.
-- FTO, EMS, and Air 1 sections are not modified.

insert into public.sop_sections
  (department_id, section_number, title, content, sort_order, published)
select d.id, '1', 'SWAT Medic Standard Operating Procedures', $swat_medic_sops$
### 1.1 Program Overview

The SWAT Medic Certification (SMC) is a specialized joint program operated under the SWAT Division with medical support and training provided by the Emergency Medical Services (EMS) Department.

SWAT Medics are specially trained personnel authorized to provide medical assistance during qualifying SWAT operations. Their primary responsibility is preserving lives and providing medical attention to injured officers, hostages, and civilians during situations requiring specialized medical support.

SWAT Medics are not regular EMS units and must not use their certification as a replacement for standard EMS duties.

The program is managed by SWAT Command, with EMS providing medical instruction, training resources, and medical expertise.

### 1.2 Chain of Command

The SWAT Medic Division operates under the authority of SWAT Command.

**Chain of Command:**

1. Head of SWAT
2. Head of SWAT Medics (SM-01)
3. Supervisory SWAT Medics (SM-02 through SM-05)
4. SWAT Medics (SM-06 through SM-16)

**Head of SWAT**

- Holds the highest authority over the SWAT Medic program.
- Has final approval over major division decisions.
- Oversees the Head of SWAT Medics.

**Head of SWAT Medics**

- Manages the SWAT Medic Division.
- Oversees members, supervisors, and division activity.
- Makes recommendations regarding recruitment, promotions, training, and disciplinary matters.
- Ensures members follow established procedures.

**Supervisory SWAT Medics**

- Assist the Head of SWAT Medics with daily management.
- Monitor member activity and conduct.
- Assist with training and evaluations.
- Report violations and concerns to division leadership.

**SWAT Medics**

- Follow the established chain of command.
- Maintain their certifications.
- Follow SWAT and EMS operational procedures.

### 1.3 Callsign Structure

The SWAT Medic Division will have a maximum roster capacity of 16 members.

| Callsign | Position |
| --- | --- |
| SM-01 | Head of SWAT Medics |
| SM-02 – SM-05 | Supervisory SWAT Medics |
| SM-06 – SM-16 | SWAT Medics |

Callsigns are assigned according to division positions and must be used during SWAT Medic operations and communications.

### 1.4 Membership Requirements

SWAT Medic Certification is available to selected SWAT Command members and approved personnel.

Eligible applicants include:

- SWAT Command members B-1 through B-5.
- Four additional members handpicked by the Head of SWAT.

Applicants must:

- Hold the rank of PD Sergeant or higher if applying through PD.
- Have no active SWAT strikes.
- Receive approval from the Head of SWAT and Head of SWAT Medics.
- Complete all required training and examinations.

EMS personnel may also join the program, provided they meet the selection requirements.

### 1.5 Training and Certification

Every SWAT Medic must demonstrate competency in both medical procedures and SWAT operations, regardless of their original department.

**EMS Personnel**

- Must complete SWAT operational training.
- Must understand SWAT communications, procedures, rules, and chain of command.
- Must demonstrate the ability to operate appropriately during SWAT deployments.

**PD Personnel**

- Must complete the required medical training provided by EMS.
- Must understand approved medical procedures and treatments.
- Must pass the required medical assessment before receiving certification.

No member may perform medical procedures or operational duties beyond their training and authorization.

The Head of SWAT Medics and Head of SWAT oversee certification approval. EMS personnel provide the medical training and instruction.

### 1.6 Deployment Procedures

SWAT Medics are specialized support personnel and are NOT required to attend every SWAT raid or deployment.

Their presence will depend on the situation, operational requirements, and whether medical support is considered necessary.

Deployment guidelines:

- SWAT Command determines whether SWAT Medic support is needed.
- The Head of SWAT Medics may coordinate available personnel when support is requested.
- SWAT Medics must follow SWAT Command's operational instructions.
- Members must not independently insert themselves into an operation without authorization.
- When deployed, members must prioritize their medical responsibilities.

SWAT Medics should only be deployed when their presence provides a meaningful benefit to the operation.

### 1.7 Operational Rules

When deployed as a SWAT Medic, members temporarily prioritize their medical responsibilities over their regular specialization for that scene.

Their primary objective is to preserve lives and provide medical assistance to injured officers, hostages, and civilians.

- Lethal force must remain a last resort and may only be considered when necessary to address an immediate threat to life.
- SWAT Medics are not permitted to use Class 3 or higher weaponry unless they are B-1 through B-5 (SWAT Command) and are otherwise authorized.
- SWAT Medics must not pick up or revive criminals. They may only death-stabilize them when permitted by the situation and applicable procedures.
- Members must follow SWAT operational instructions and approved EMS medical procedures.
- Members must not abuse their certification or use it for personal benefit.

### 1.8 Restrictions on Regular EMS Duties

SWAT Medic Certification does not authorize members to replace regular EMS personnel.

The following activities are prohibited:

- Picking up criminals.
- Responding to ordinary civilian medical calls unrelated to SWAT operations.
- Picking up officers during incidents unrelated to SWAT operations.

An exception may be granted for civilian medical assistance when regular EMS availability is insufficient, provided approval is obtained from EMS Command.

Officers injured during non-operational incidents, such as horseplay in the PD garage, may receive medical assistance.

### 1.9 Officer Removal From Active Scenes

When a SWAT Medic removes an officer from an active scene for medical treatment, that officer must remain out of physical participation in the operation for thirty (30) minutes.

During this period:

- The officer cannot physically participate in the ongoing scene.
- The officer may continue providing communications or intelligence.
- The officer cannot return to active physical participation until the thirty-minute period has elapsed.

### 1.10 Discipline and Violations

All SWAT Medics are expected to follow these SOPs and maintain professional conduct.

Violations may result in:

- Verbal warnings.
- Formal strikes.
- Temporary suspension from SWAT Medic duties.
- Removal of SWAT Medic Certification.

Disciplinary action will depend on the severity and circumstances of the violation.

The Head of SWAT Medics handles division-level disciplinary matters, with the Head of SWAT retaining final authority over major disciplinary decisions.

### 1.11 Final Authority

All SWAT Medic members are required to follow these SOPs.

The Head of SWAT holds the highest authority over the program, followed by the Head of SWAT Medics.

The Head of SWAT Medics is responsible for maintaining the division and ensuring its members remain properly trained, certified, and operationally prepared.

EMS provides medical expertise and training support but does not supersede the SWAT chain of command.

Failure to follow these procedures may result in disciplinary action or removal from the SWAT Medic program.
$swat_medic_sops$, 1, true
from public.departments d
where d.slug = 'swat-medics'
on conflict (department_id, section_number) do update
set title = excluded.title,
    content = excluded.content,
    sort_order = excluded.sort_order,
    published = true,
    updated_at = now();

-- Verify the SWAT Medics section is published.
select d.name as department, s.section_number, s.title, s.published,
       length(s.content) as content_characters
from public.sop_sections s
join public.departments d on d.id = s.department_id
where d.slug = 'swat-medics'
order by s.sort_order, s.section_number;
