-- The Valley EMS — publish the approved general EMS handbook.
-- This updates ONLY the 12 standard EMS sections.
-- FTO, SWAT Medics, and Air 1 are not modified.
-- Safe to run again: each EMS section is upserted by department + section number.

insert into public.sop_sections
  (department_id, section_number, title, content, sort_order, published)
select d.id, v.section_number, v.title, v.content, v.sort_order, true
from public.departments d
cross join (values
  ('1', 'General Regulations', 1, $ems_section_1$
### 1.1 Department-Wide Rules
- All EMS personnel must follow the department's Standard Operating Procedures.
- Members are expected to remain professional while representing EMS.
- All personnel must follow instructions from authorized Supervisors, Command, and High Command.
- Members must use department equipment and vehicles responsibly.
- Ignorance of the SOP is not an excuse for breaking department rules.

### 1.2 Government & High Command Authority
- EMS operates under the authority of the Government and its appointed leadership.
- High Command is responsible for managing the department and enforcing its policies.
- Government may intervene in major departmental decisions when necessary.
- All EMS personnel must respect the authority of the established leadership.

### 1.3 SOP Updates & Enforcement
- SOPs may be updated when necessary by authorized High Command.
- Members are responsible for staying informed about changes.
- Violations may result in warnings, strikes, suspensions, or termination.

### 1.4 Department Representation
- EMS personnel must represent the department appropriately, both on and off duty.
- Members must not misuse their position, uniform, or department resources.
- Actions that damage the reputation of EMS may result in disciplinary action.
$ems_section_1$),
  ('2', 'Rank Structure & Hierarchy', 2, $ems_section_2$
### 2.1 Rank Structure

The EMS department follows this rank hierarchy, from highest to lowest:

1. Regional Director
2. Assistant Regional Director
3. Chief of EMS
4. Assistant Chief
5. Director of EMS Operations
6. Assistant Director
7. EMS Commander
8. Medical Director
9. Senior Medical Supervisor
10. Medical Supervisor
11. Clinical Supervisor
12. Lead Paramedic
13. Paramedic
14. Emergency Care Assistant (ECA)
15. Emergency Medical Technician (EMT)
16. Intern

### 2.2 Chain of Command
- Personnel must follow the established chain of command when reporting concerns or requesting assistance.
- Members should approach their immediate supervisor before escalating an issue, unless the situation requires immediate attention from higher leadership.
- Lower-ranking personnel must respect the authority of higher-ranking personnel.
- Leadership must treat all personnel fairly and professionally.

### 2.3 Rank Responsibilities

**High Command**
- Oversees the entire EMS department and its operations.
- Establishes and updates department policies and SOPs.
- Supervises Command and ensures leadership is functioning properly.
- Handles major administrative decisions and serious disciplinary matters.
- Approves major department changes, promotions, and leadership appointments.
- Communicates with Government when necessary.
- Holds final departmental authority, subject to Government oversight.

**Command**
- Assists High Command in managing the department.
- Oversees Supervisors and department operations.
- Manages staffing, activity, and personnel concerns.
- Reviews personnel performance and assists with promotions.
- Handles disciplinary matters within their authority.
- Organizes training, recruitment, and department operations.
- Reports major issues to High Command.

**Supervisors**
- Monitor personnel activity and conduct.
- Ensure members follow department SOPs.
- Resolve minor issues when possible.
- Help organize patrols and coordinate personnel.
- Monitor training progress and assist with evaluations when assigned.
- Report serious issues to Command.
- Provide guidance and maintain communication with assigned personnel.

### 2.4 Authority & Insubordination
- Personnel must follow reasonable instructions from authorized leadership.
- Refusing legitimate orders, disrespecting leadership, or deliberately undermining department authority may result in disciplinary action.
- Leadership must not abuse their rank or authority.
- Any concerns regarding leadership conduct should be reported through the chain of command.
$ems_section_2$),
  ('3', 'Professional Conduct', 3, $ems_section_3$
### 3.1 Professional Behavior
- All EMS personnel must maintain a professional attitude while on duty.
- Members must communicate respectfully with patients, civilians, and other departments.
- Disruptive behavior, unnecessary arguments, and unprofessional conduct are not acceptable.
- Personnel must take their assigned responsibilities seriously.

### 3.2 Respect & Harassment
- Discrimination, harassment, bullying, and targeted disrespect are prohibited.
- Members must treat everyone fairly regardless of rank or department.
- Threatening or intimidating other personnel may result in disciplinary action.
- Any incidents should be reported to the appropriate leadership.

### 3.3 Department Conflicts
- Personal disagreements must not interfere with EMS operations.
- Members should resolve conflicts privately and professionally.
- Arguments over radio or during active calls should be avoided.
- Serious or repeated conflicts should be reported to leadership.

### 3.4 Department Integrity
- Members must not misuse department permissions, resources, or authority.
- Falsifying department records, reports, or activity is prohibited.
- Sharing confidential department information without authorization is not allowed.
- Any abuse of department privileges may result in disciplinary action.
$ems_section_3$),
  ('4', 'On-Duty Regulations', 4, $ems_section_4$
### 4.1 Clocking In & Out
- Personnel must clock in before beginning official EMS duties.
- Members must clock out when ending their shift.
- Personnel must not remain clocked in while inactive or unavailable for department duties.
- Members must accurately record their working hours.

### 4.2 On-Duty Requirements
- Personnel must wear the appropriate EMS uniform while on duty.
- Members must use authorized EMS vehicles and equipment.
- Personnel must remain available for calls unless busy, on break, or assigned another duty.
- Members must follow instructions from authorized leadership.
- Members must not use EMS resources for personal activities.

### 4.3 Off-Duty Regulations
- Off-duty personnel must not represent themselves as actively working EMS.
- Department vehicles, uniforms, and equipment must not be used without authorization.
- Members must not use their EMS position to gain personal advantages while off duty.

### 4.4 Activity Requirements
- All EMS personnel must complete a minimum of **5 hours of department activity per week**.
- Activity must consist of legitimate department duties.
- Falsifying activity or hours is prohibited.
- Members who cannot meet the activity requirement should request a Leave of Absence.

### 4.5 Leave of Absence (LOA)
- Members who need time away from EMS must submit an LOA request.
- Standard LOAs may last a maximum of **2 weeks**.
- LOA requests must be reviewed by authorized leadership.
- Members must provide an accurate reason and expected return date.
- Extended absences require approval from High Command.
$ems_section_4$),
  ('5', 'Medical Operations', 5, $ems_section_5$
### 5.1 Responding to Medical Calls
- EMS personnel must respond to available medical calls when possible.
- Members should acknowledge dispatch information and communicate their response status.
- Personnel must avoid unnecessarily delaying responses.
- If unavailable, members should notify dispatch or other EMS personnel.

### 5.2 Scene Procedures
- Personnel must assess the situation before beginning roleplay treatment.
- Members should coordinate with other responding EMS personnel.
- If law enforcement is present, EMS should cooperate with scene coordination.
- Personnel must avoid unnecessary interference with other departments.
- Members should communicate when a scene is safe for EMS operations.

### 5.3 Patient Treatment
- All patients must be treated with respect and professionalism.
- Personnel should use the appropriate in-game medical roleplay procedures.
- Members must not intentionally neglect a patient.
- EMS personnel should communicate relevant information to other responding medical staff.
- Patient treatment must remain within the scope of the member's in-game role and certifications.

### 5.4 Hospital Procedures
- Patients may be transported to the hospital when necessary.
- EMS personnel should coordinate patient handovers appropriately.
- Members must not abandon patients during an active medical situation without a valid reason.
- Hospital procedures must follow the established roleplay systems and department expectations.

### 5.5 Law Enforcement Coordination
- EMS must cooperate with law enforcement when responding to shared scenes.
- Personnel should follow reasonable scene-safety instructions from law enforcement.
- EMS must remain focused on medical responsibilities.
- Members should communicate with law enforcement when patient transport or scene access is required.
- Department disagreements must not interfere with patient care.
$ems_section_5$),
  ('6', 'Radio Communications', 6, $ems_section_6$
### 6.1 Radio Requirements
- EMS personnel must use the designated EMS radio while on duty.
- Members must keep radio communications available during department operations.
- Personnel should notify others when they become unavailable.
- Radio communication must remain professional.

### 6.2 Radio Etiquette
- Keep transmissions clear, brief, and relevant.
- Avoid unnecessary talking over other members.
- Do not use the radio for personal arguments or unrelated conversations.
- Allow emergency transmissions to take priority.
- Repeat important information when requested.

### 6.3 Radio Channels
- Personnel must use the designated EMS radio channel for normal department communication.
- Additional channels may be used for specific operations when directed by leadership.
- Members must follow instructions regarding channel use during joint operations.

### 6.4 Communication Codes

**General Radio Codes**

| Code | Meaning |
|---|---|
| 10-0 | Head Popped / No One on Scene |
| 10-4 | Acknowledged / Understood |
| 10-6 | Busy / Currently Unavailable |
| 10-7 | On Break |
| 10-8 | Back From Break / Available |
| 10-9 | Repeat Last Transmission |
| 10-15 | Clocking In / Beginning Duty |
| 10-16 | Clocking Out / Ending Duty |
| 10-23 | Arrived on Scene |
| 10-76 | En Route to Location |
| 10-97 | En Route to Emergency Call |
| 10-98 | Call Completed / Assignment Finished |
| 10-99 | Emergency Assistance Required / Panic |

**Medical Codes**

| Code | Meaning |
|---|---|
| 11-0 | Minor Trauma |
| 11-1 | Critical Trauma |
| 11-2 | Code Blue / Patient Deceased |

### 6.5 Emergency Radio Communications
- Members must use 10-99 when emergency assistance is required.
- Personnel hearing a 10-99 should respond when available and provide assistance.
- Emergency transmissions must take priority over routine radio traffic.
- Members must provide relevant information when requesting emergency assistance.
$ems_section_6$),
  ('7', 'Patrol & Deployment', 7, $ems_section_7$
### 7.1 EMS Patrol Procedures
- EMS personnel should remain available for calls while on patrol.
- Members should patrol areas where medical assistance may be needed.
- Personnel must use authorized department vehicles.
- Members should coordinate patrols with other available EMS personnel.

### 7.2 Unit Deployment
- EMS personnel should coordinate vehicle deployment based on staffing and call volume.
- When there are a large number of calls and low EMS staffing, there must be at least **one EMS member per vehicle**.
- Leadership may adjust deployment based on current department needs.
- Members must avoid unnecessary vehicle usage.

### 7.3 Vehicle Regulations
- EMS vehicles must be operated responsibly.
- Personnel must follow the department's established speed limits:
  - **In-city:** 80
  - **Highway:** 120
- Members must not use EMS vehicles for personal purposes.
- Reckless driving or unnecessary damage to department vehicles may result in disciplinary action.
- Vehicles must be returned or stored appropriately after use.

### 7.4 Specialized Vehicle Usage
- Specialized EMS vehicles may only be used by personnel authorized to operate them.
- Certain vehicles may require specific certifications.
- Members must follow leadership instructions regarding specialized vehicle deployment.
- Unauthorized use may result in disciplinary action.

### 7.5 Equipment & Supplies
- EMS equipment must be used responsibly and for department purposes.
- Members must not misuse or intentionally damage department supplies.
- Personnel should report missing or damaged equipment to leadership.
- Unauthorized distribution or use of department equipment is prohibited.
$ems_section_7$),
  ('8', 'Training & Certifications', 8, $ems_section_8$
### 8.1 Intern Training
- Interns are the primary entry-level trainees within EMS.
- Newly hired Interns must complete training with an approved Field Training Officer (FTO).
- There is no fixed number of training hours required for Interns.
- Training continues until the FTO determines the Intern is ready for evaluation.
- Interns must demonstrate sufficient understanding of department expectations before advancing.
- Interns must follow their assigned FTO's instructions during training.

### 8.2 EMT Training
- EMTs are considered experienced trainees but are still required to complete further training.
- EMTs must continue developing their knowledge of department procedures and expectations.
- After **one week at the EMT rank**, members must take an advancement test.
- Passing the test qualifies the member for advancement to Emergency Care Assistant (ECA), subject to the department's promotion process.
- Members who do not pass may be given another opportunity to improve and retake the test.

### 8.3 Field Training Officers (FTOs)
- Personnel must submit an application to become an FTO.
- FTO applications must be reviewed and approved by authorized EMS leadership.
- There is no fixed required training time for FTOs.
- When a new Intern is hired, the person who hired them may request an available FTO over the radio.
- An approved and available FTO will then be assigned to the Intern.
- FTOs are responsible for training Interns and helping them understand department procedures.
- FTOs must provide fair and professional training.
- An FTO must not approve an Intern who is not ready for evaluation.

### 8.4 Training Evaluations
- Personnel may be evaluated to determine their understanding of department procedures.
- Evaluations may include practical roleplay, knowledge checks, and general performance.
- Evaluations must be conducted fairly.
- Members who do not meet the required standard may be asked to complete additional training.

### 8.5 Advancement Examinations
- Certain rank advancements may require an examination.
- Members must meet the relevant eligibility requirements before taking an examination.
- Examinations must be conducted or approved by authorized personnel.
- Results must be communicated to the member.
- Passing an examination does not automatically guarantee promotion unless all promotion requirements are met.

### 8.6 Medical Certifications
- Certain EMS responsibilities may require additional certifications.
- Certifications are intended to confirm that personnel understand the expectations of their assigned duties.
- Members must receive authorization before performing duties restricted to certified personnel.
- Certification requirements and evaluations must be handled by the appropriate department leadership.

### 8.7 Air-One Certification
- Air-One operations are restricted to personnel who have received the required certification.
- Members must complete the appropriate training and evaluation before operating Air-One.
- Certified personnel must follow department rules regarding aircraft use.
- Unauthorized use of Air-One is prohibited.

### 8.8 SWAT Medic Certification
- SWAT Medic is an EMS certification that operates in coordination with SWAT Command.
- Selection and operational coordination are handled with SWAT leadership.
- EMS maintains responsibility for the medical certification and its department standards.
- Members must meet the established eligibility requirements and receive approval before serving as a SWAT Medic.
- Certified SWAT Medics must follow EMS policies as well as applicable SWAT operational instructions.
$ems_section_8$),
  ('9', 'Promotions & Evaluations', 9, $ems_section_9$
### 9.1 Promotion Eligibility
- Members must demonstrate consistent activity and professionalism.
- Personnel must meet the requirements of their current rank.
- Members must have a suitable disciplinary record.
- Required training, evaluations, and examinations must be completed when applicable.

### 9.2 Promotion Requirements
- Promotions must be based on performance, activity, conduct, and department needs.
- Members must demonstrate the ability to handle the responsibilities of the next rank.
- Leadership may consider training contributions, reliability, and overall department involvement.
- Promotions must not be granted solely because of personal relationships.

### 9.3 Performance Evaluations
- Leadership may conduct evaluations to review member performance.
- Evaluations may consider activity, professionalism, teamwork, and knowledge of department procedures.
- Members may receive feedback and guidance when improvements are needed.
- Repeated performance concerns may affect promotion eligibility.

### 9.4 Promotion Authority
- Promotions must be approved by personnel with the appropriate authority.
- High Command retains authority over major leadership promotions and appointments.
- Members must not independently promise or grant promotions without authorization.
- All promotions must be communicated through the appropriate department channels.

### 9.5 Demotions & Rank Reviews
- Members may be reviewed if they are not meeting the expectations of their rank.
- Demotions may occur due to inactivity, misconduct, poor performance, or abuse of authority.
- Leadership should review relevant circumstances before making a decision.
- Major rank changes must be handled by authorized leadership.
$ems_section_9$),
  ('10', 'Disciplinary Procedures', 10, $ems_section_10$
### 10.1 Disciplinary Overview
- All EMS personnel are expected to follow department rules and SOPs.
- Violations may result in warnings, strikes, suspensions, or termination.
- Disciplinary action should reflect the seriousness of the violation.
- Leadership must handle disciplinary matters fairly and consistently.
- Serious violations may result in stronger disciplinary action depending on the circumstances.

### 10.2 Warning System
- Minor violations may result in a verbal or written warning.
- Warnings are intended to correct behavior and prevent repeated issues.
- Repeated violations may lead to strikes or stronger disciplinary action.
- Leadership must communicate the reason for a warning to the member.

### 10.3 Strike System
- Strikes are issued for violations of department rules and SOPs.
- **Each strike represents one week of disciplinary time.**
- When a member has multiple strikes, one strike is cleared per week.
- For example, a member with two strikes will have one cleared after the first week and the remaining strike cleared after the second week.
- Strikes do not all reset at the same time.
- Reaching **3 strikes** results in a suspension. However, the suspension length and severity are determined by EMS leadership based on what the member did and the seriousness of the violation.
- Reaching **5 strikes** results in termination from the department.
- Serious violations may receive stronger disciplinary action when appropriate.

### 10.4 Suspensions
- Suspensions may be issued for serious violations or repeated misconduct.
- A suspension prevents the member from performing EMS duties for the period determined by leadership.
- The length of a suspension depends on the violation and its severity.
- Members must follow all suspension instructions.
- Returning from suspension does not remove the responsibility to follow department SOPs.

### 10.5 Termination
- Members may be terminated for serious misconduct, repeated violations, abuse of authority, or reaching 5 strikes.
- Leadership must review the circumstances before issuing termination when appropriate.
- Terminated members must stop representing themselves as EMS personnel.
- Department permissions and access may be removed following termination.

### 10.6 Appeals & Reviews
- Members may request a review of disciplinary action if they believe it was issued unfairly.
- Appeals must be submitted through the appropriate chain of command.
- Leadership may review relevant evidence and circumstances.
- Final disciplinary decisions rest with authorized EMS leadership, subject to Government oversight.
$ems_section_10$),
  ('11', 'Patient Rights & Medical Ethics', 11, $ems_section_11$
### 11.1 Patient Respect
- All patients must be treated with respect, regardless of their identity, actions, or circumstances.
- EMS personnel must not mock, threaten, or intentionally disrespect patients.
- Members must remain professional during difficult interactions.

### 11.2 Patient Privacy & Confidentiality
- Patient-related information must not be shared unnecessarily.
- Members must not disclose private medical roleplay information without an appropriate reason.
- Patient information must not be used for personal advantage or harassment.
- Confidential information must be handled responsibly.

### 11.3 Patient Consent & Refusal
- Personnel should respect a patient's decisions during medical roleplay.
- Members should communicate treatment and transport options clearly.
- Patient refusals should be handled professionally and according to the server's roleplay expectations.
- Personnel must not use their EMS position to force unnecessary interactions.

### 11.4 Medical Neutrality
- EMS personnel must provide fair treatment regardless of a patient's criminal history, department, or personal relationships.
- Members must not deny medical roleplay treatment as a form of punishment.
- Personal conflicts must never interfere with patient care.

### 11.5 Professional Medical Responsibility
- Members must remain within their assigned role and certification.
- Personnel must not claim qualifications they do not have.
- Medical roleplay must be conducted responsibly and in accordance with department expectations.
- Any uncertainty regarding a medical situation should be addressed with an appropriate supervisor.
$ems_section_11$),
  ('12', 'Administrative Procedures', 12, $ems_section_12$
### 12.1 Department Reports
- Members must submit reports when requested by authorized leadership.
- Reports must be accurate and include relevant information.
- Falsifying or intentionally withholding important information is prohibited.
- Leadership may request additional details when necessary.

### 12.2 Department Announcements
- Official department announcements must be posted through authorized channels.
- Members are expected to read important announcements and follow relevant instructions.
- Only authorized personnel may issue official department-wide announcements.
- Members must not misuse announcement channels.

### 12.3 Resignations
- Members who wish to leave EMS should submit a formal resignation.
- Resignations should be communicated to the appropriate leadership.
- Members must return or stop using department resources and permissions as directed.
- Leadership may review resignation requests and update department records accordingly.

### 12.4 Administrative Requests
- Requests involving rank changes, LOAs, certifications, permissions, or other department matters must be submitted through the appropriate channels.
- Members must provide accurate information when submitting requests.
- Requests must be reviewed by personnel with the appropriate authority.
- Members must not bypass established approval procedures.

### 12.5 Department Records
- EMS leadership is responsible for maintaining accurate department records.
- Records may include personnel information, activity, promotions, training, certifications, and disciplinary actions.
- Only authorized personnel should access or modify official department records.
- Members must not falsify or tamper with department records.

### 12.6 Final Departmental Authority
- All EMS personnel are required to follow these Standard Operating Procedures.
- High Command is responsible for the overall enforcement and administration of the SOPs.
- Government retains oversight of the department.
- Any situation not specifically addressed in this handbook may be reviewed and handled by authorized EMS leadership.
- These SOPs may be revised when necessary to support the department's operations and standards.

---

**END OF THE VALLEY EMS STANDARD OPERATING PROCEDURES**
$ems_section_12$)
) as v(section_number, title, sort_order, content)
where d.slug = 'ems'
on conflict (department_id, section_number) do update
set title = excluded.title,
    content = excluded.content,
    sort_order = excluded.sort_order,
    published = true,
    updated_at = now();

-- Verification: this should return 12 rows, all published.
select s.section_number, s.title, s.published,
       length(s.content) as content_characters
from public.sop_sections s
join public.departments d on d.id = s.department_id
where d.slug = 'ems'
order by s.sort_order, s.section_number;
