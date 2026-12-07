---
name: course-planning
description: Plan or redesign a university course (or a bloque/module) end to end - frame from the official program, need-to-know content filter, goals and learning objectives, session-by-session schedule, constructive alignment of activities and assessments, assessment plan, textbook/tool choice, and the continuous-improvement loop - and route each deliverable to the right teaching-suite skill (learning-objectives, syllabus-design, class-planner, test-construction, rubric-design). Use when the user asks to plan, design, restructure or reschedule a course or module, decide what to cut or move, map a course to ABET/program outcomes, or asks "what should week N contain".
argument-hint: "[course name or what to plan]"
metadata:
  author: Miguel Ángel Gálvez Zúñiga
  version: "2.0.0"
---

# Course Planning

This skill is the hub of the **teaching suite**. It designs the course and hands each piece to the skill that builds it:

| Skill | Builds |
|---|---|
| **learning-objectives** | goals, LOs, Bloom/DOK tags, alignment map, study guides |
| **syllabus-design** | the syllabus document, policies, assignment table, design record / reflection |
| **class-planner** | session plans, guided notes + key, activities, demos/labs, first week, post-class reflection |
| **test-construction** | prerequisite test, quizzes, partials, finals, platform delivery |
| **rubric-design** | every rubric, checklist or scoring guide (type choice first), called by the skills above |
| **career-applications** | sourced professional applications per topic (hooks, project themes, course description), kept in `<COURSE>/Applications.md` |
| **buzan-mindmap** | one-page visual summaries (readings, course map) |
| **academic-writing** | how every text reads: all skills above load it before writing prose (plan document included) |

**Suite rule: content before files.** Every skill above shows its content (options, choices, examples, questions) in chat
and gets the user's approval before building a final document, slide deck or lab. Present alternatives with a recommendation;
the user validates and discusses, then the file is built from the approved content only.

The theory is condensed in `references/theory.md` (F&B ch. 1 and 3; Wankat ch. 4; alignment research). Read it before planning.

**Reference implementation, course list and institutional conventions:** `<teaching-folder>/README.md`.

## Workflow (the user approves at each gate)

1. **Read everything first, completely.**
   - the official program (the institution's program document: intention, outcome, topics, suggested evaluation, bibliography);
   - the regulations and any previous syllabus or plan;
   - the prerequisite course, and the downstream courses that rely on this one;
   - the readings.
   Do not plan from a skim.
2. **Frame (fixed by the institution).**
   - Record hours, sessions per week, weeks, delivery mode, language, and the tools students have (MATLAB, Python, R, Minitab…).
     Check that the tool and toolboxes are really installed when a script will need them.
   - For a **bloque** (code ending in B or C), plan only the user's modules, inside the block's calendar.
   - Never justify institutional decisions as the instructor's design choices.
3. **Need-to-know filter.** For every topic, decide whether it is needed for the program's outcome and how deep:
   full depth; interpretation with software doing the computing; or out.
   - Make the hours fit; content must be doable in the contact hours.
   - Record every cut or reduced depth with its reason: it will need justifying.
   - If no good LO can be written for a topic, that is a sign to cut it.
4. **Goals, then LOs**, using **learning-objectives**.
   - 4–6 goals: one per unit, plus engineering practice. ABET enters mainly through the practice/project goal.
   - ≤3 LOs per goal, in "Given…, do…" form, one verb and one cognitive level each.
   - Within a goal, LOs climb from analyze to design to build.
5. **Schedule.**
   - Distribute the LOs across sessions; every session names its LO(s). Order topics so each one's prerequisites come first.
   - Week 1: orientation plus the prerequisite study guide.
   - A graded **prerequisite test in Week 2** (small weight, one attempt).
   - A **midterm evaluation around weeks 4–5**.
   - An open lab before the end; **no new content in the last week(s)**.
   - Exams come after the sessions that teach their LOs.
   - Plan ≤2 h of preparation per class hour.
6. **Assessments (constructive alignment).** For each LO, ask what evidence would show a student reached it, and match the institution's suggested evaluation.
   - Analyze-only LOs go to exams (**test-construction**).
   - Design / build / communicate LOs go to the project (the integrating case). If the project or a module is
     problem-based (PBL) or uses the McMaster strategy, read `../class-planner/references/problem_solving.md` (§5: adopt PBL only after active and cooperative learning).
   - Practise each key method across the term (interleaving, spaced repetition), not only in the week it is introduced (F&B ch. 9).
   - Weekly rhythms of **retrieval and deliberate practice**: pre-class self-study sets (above-level, graded on effort, completeness and reflection)
     and in-class warm-up quizzes with peer feedback.
   - Every graded component names its LO(s); a "—" counts as a misalignment.
7. **Materials and tools.** Choose the textbook with must-haves plus weighted wants (Wankat): examples, coverage, accuracy, cost, learning-friendliness.
   Choose the course tool, the language, and the house style (LaTeX student/key notes; scripts that generate every figure).
8. **Hand off**:
   - syllabus → **syllabus-design**;
   - first week and each session → **class-planner**;
   - prerequisite test and exams → **test-construction**.
9. **Improve.**
   - post-class notes after each session (class-planner);
   - a midterm evaluation (helps / hinders / feature X / what you can do);
   - peer observation;
   - a post-course reflection;
   - revise the plan before the next offering. After 2–3 offerings it converges.

## Plan document

`<Course>/01_plan_del_curso.md` (or `Syllabus/Course_Plan.md`) contains:
- the frame;
- the filter table (topic · depth · reason);
- goals and LOs (numbered);
- the schedule table (session · hours · topic · LOs · main activity · assessment);
- the assessment table (component · weight · LOs · when);
- the bibliography.

**Folder layout:**
- `<Course>/Syllabus/`: official program, syllabus .docx/.pdf, design record;
- `<Course>/WeekN/<Item>/` (or `SemanaN/`, `moduloN/`): notes, scripts, self-study and problem sets;
- `<Course>/Tests/`: one folder per test;
- `<Course>/Guidelines/`.

When a later request changes the plan (moving a topic to another week, switching tools), update the plan or flag the mismatch.
Never leave the plan silently out of date.

## Standing rules (user's decisions)

- Keep answers and explanations **simple** and conceptual: "ideas, not calculator".
- Course summaries and reading maps show only the sources' ideas. The user's own positions go in reflections and design records, marked as theirs.
- Show the plan (frame, filter, goals/LOs, schedule, assessments) for approval **before** building materials.
- Every figure or number in course materials comes from a verified script in the course's tool (named per course in `<teaching-folder>/README.md`).
- Record decisions and open follow-ups in the project memory, so later sessions continue where this one stopped.
