---
name: syllabus-design
description: Write, revise or audit a course syllabus and its design rationale - course description, goals and learning objectives, assignment-description table, grading scheme, policies (late work, integrity, AI use, attendance, regrades, accommodations/DRC, communication), schedule with an LO column, LO-assessment alignment table, and the reflection/design record that justifies each choice with readings. Use when the user asks to write, update, personalize, grade-check or translate a syllabus (or "programa"/"encuadre"), draft course policies, prepare a syllabus reflection, or apply rubric feedback to a syllabus.
argument-hint: "[course + institution template]"
metadata:
  author: Miguel Ángel Gálvez Zúñiga
  version: "1.0.0"
---

# Syllabus Design

A syllabus is a contract, a permanent record and a learning tool (Parkes & Harris).
It is also a *promise*: what the course offers, what students will do, and how both will know (Bain).

This skill turns a planned course into that document. Its inputs come from **course-planning**
(frame, goals, schedule, assessments) and **learning-objectives** (the LO list). All prose is written with **academic-writing**.
The readings are in `references/theory.md`; a graduate syllabus-design rubric, as a checklist, is in `references/rubric_checklist.md`.

**Reference implementation and institutional conventions:** `<teaching-folder>/README.md`.

## Workflow (the user approves each draft)

1. **Read everything first.**
   - the official program (the institution's program document: intention, outcome, topics, suggested evaluation, bibliography);
   - the institution's syllabus template and regulations;
   - any previous syllabus;
   - the course plan.
   Fixed institutional items (hours, calendar, regulations) are *stated*, never justified as the instructor's design choices.
2. **Fill the sections** listed below in the institution's template.
   - Keep what a student needs.
   - Drop sections the institution already covers elsewhere or doesn't use, and record the reason in the design record.
   - Add sections the rubric requires even when the template lacks them.
3. **Build the alignment table** (one row per LO): goal · self-study / practice · in-class activity · project milestone · exam.
   - Every graded component and every milestone names its LO(s).
   - A "—" in a graded column counts as a misalignment. Never write that something "doesn't map to an LO"; state what it practises.
   - An exam lists only the LOs it can actually measure (communicate and build LOs go to the project).
4. **Write the assignment-description table**: the same five fields for every graded component.
   - purpose
   - what you do and submit
   - how it is graded (rubric or key; choose the rubric type with **rubric-design**)
   - when it is due
   - weight
   Milestones also get a deliverable column.
5. **Write the policies** (see below). Each one prevents a specific misunderstanding; no boilerplate policy without a purpose.
6. **Schedule**:
   - week/session × topic × LO column × what to do before class × what is due;
   - exam dates fall after the sessions that teach their LOs;
   - no new content in the final week(s);
   - add the line "subject to change; changes announced in [channel]".
7. **Check against `references/rubric_checklist.md`**, then the language pass with **academic-writing** loaded (it also governs the
   design record in step 8). The voice is a promise, warm and direct:
   "you will…", what the course offers, how we'll both know it's working.
8. **Design record / reflection** (when asked, or as `Syllabus/DESIGN_RECORD.md`): the rationale for the goals and content,
   the assessments, the policies, which template elements were added or dropped, and **explicit justification of anything
   that departs from the readings or the official program**. Cite readings in APA.
   - The user's own positions are marked as theirs.
   - Reading summaries contain only the readings' ideas.
9. **Deliver** `.docx` and `.pdf` (use the `docx`/`pdf` skills, or python-docx). Render the PDF pages and check them.
   When revising after feedback, also deliver a highlighted-changes version.

## Sections (Purdue/CIE template + institutional practice)

| Section | What it must contain |
|---|---|
| Course number and title, instructor | contact info, office hours, reply time, preferred channel |
| Course description | what the course is about, why it matters to these students' goals and to later courses/profession (connect to people the engineering serves; sourced roles and companies from **career-applications**) |
| Prerequisites | skills + courses; announce the prerequisite study guide and test |
| Course goals (4–6) | broad, may be multi-verb, numbered |
| Learning objectives (≤3 per goal) | "Given…, [one verb]…", numbered x.y, mapped to goals |
| Course requirements | assignment-description table (5 fields) + weights summing to 100 |
| Texts and materials | full citations, where to get them (library/online/cost), software (MATLAB/Python versions) |
| Policies | email/communication, late arrival, devices, tech issues, participation/preparation, grading scale, integrity, AI use, attendance, missed/late work and make-ups, regrades, copyright/notes, emergencies |
| Students with disabilities (DRC) | **required even if the template omits it**: whom to contact (the institution's office, listed in `<teaching-folder>/README.md`; confirm it with the coordinator), notify within the first 2 weeks / before the first graded test, how accommodations are applied (extra time/separate setting on the platform and in person), confidentiality (no diagnosis needed) |
| Nondiscrimination, violent behaviour, grief absence | institutional statements as required |
| Schedule | with LO column, readings/pre-class work, due dates, exam dates |
| Alignment table | LO × activity × assessment |

## Policy guidance (readings + user's decisions)

- **Grading rules are fixed before Day 1, with no surprises and no curving.**
  - Criterion-referenced cutoffs, with gray zones allowed if stated.
  - Scale (not curve) an exam only if the exam was at fault.
  - Homework and practice count a little; formative work comes first.
  - Grades are reported as informational feedback on mastery, never framed as threats or motivators (SDT).
- **Late work**: an exact penalty and an exact window. **Regrades**: a written, specific request within a stated time; only the disputed item is regraded.
- **Integrity**: define cheating concretely, follow the institution's procedure, and state positively the professional conduct expected of future engineers.
- **AI use**: define it activity by activity (allowed / allowed with disclosure / not allowed) and say why for each.
- **Teams**: peer evaluation *only* to handle a teammate who doesn't contribute (with evidence and a split option).
- **Extra credit**: limited and stated.
- **Language**: autonomy-supportive. Give a rationale for each rule ("so that…"), avoid "must/should" walls, acknowledge workload,
  and offer meaningful choices where possible (project topic, a dropped lowest quiz, revision opportunities).
- **Large classes**: more structure (exam dates as a contract, formal missed-exam rules, regrade procedure, attendance tracking).
