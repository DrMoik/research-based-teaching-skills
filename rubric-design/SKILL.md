---
name: rubric-design
description: Design, choose, review and repair grading rubrics and scoring guides - first deciding the most appropriate rubric type for the case (answer key, checklist, rating scale, holistic, analytic, single-point; general vs task-specific; number of levels), then criteria, performance-level descriptions, weights, piloting and grader calibration. Use when the user asks to create, choose, review, fix or explain a rubric, scoring guide, grading criteria or checklist for any student work (exam long answers, lab/design reports, projects, presentations, reflections, in-class activities), or asks "what kind of rubric should I use". Other teaching-suite skills (test-construction, syllabus-design, class-planner, course-planning) call this skill whenever they need a rubric.
argument-hint: "[the student work to grade, e.g. 'lab report' or 'exam long answers']"
metadata:
  author: Miguel Ángel Gálvez Zúñiga
  version: "0.1.0"
---

# Rubric Design

Part of the teaching suite. The calling skill supplies the context: **test-construction** (exam long answers),
**syllabus-design** (the "how it is graded" field of each assignment), **class-planner** (labs, activities,
homework), **course-planning** (the assessment plan). Objectives come from **learning-objectives**. This skill
returns the rubric and its type decision; the caller places it in its own document. Criteria and level descriptions
are written with **academic-writing** loaded (parallel, concrete, plain wording).

A rubric has two parts: **criteria** (what counts) and **performance-level descriptions** (what each criterion looks
like at each level of quality) (Brookhart, 2018; Andrade, 2000). Read before working:
- `references/rubric_types.md`: the type-selection guide (step 1, always).
- `references/theory.md`: criteria, levels, technical quality and use with students (steps 2-5).

## Workflow (the user approves at each gate)

1. **Choose the rubric type, before writing any criterion.** Gather the case facts listed in
   `references/rubric_types.md` (task, LOs, purpose, who reads it and when, graders, turnaround, student
   experience, stakes). Ask the user only for facts the caller or the course files don't give. Run the decision
   procedure there and present a **type decision record**: the chosen type on each axis (scale, scoring, scope,
   levels) with a one-line reason and its source, plus the runner-up you rejected. Wait for approval.
2. **Criteria**: *McMaster activities only* (open-ended problems built with
   `../class-planner/references/problem_solving.md`): criteria follow the strategy's steps; propose five rows (Define, Explore, Plan,
   Implement, Reflect) or three merged (Define + Explore / Plan + Implement / Reflect), equal weights, and the user
   picks. Every other rubric: one criterion per LO-relevant quality, substantive not compliance ("uses relevant, credible sources", not
   "has three sources"). Weights follow the LOs, not the effort.
3. **Levels**: write the top (or proficient) level first, then the others by changing only quality words; check the
   result against Goldberg's seven flaws (`references/theory.md`).
   - **Never score quality by counting elements present** ("all four elements" / "three elements"): that is a
     checklist, and poor instructions still earn full credit. Presence goes in a 0-point
     submission checklist; each level describes how *good* the work is.
   - For untrained graders (peers, TAs), make quality checkable: give each row a **quality test** phrased as an
     observable property of the work ("The plan is detailed enough to teach from without its author"), describe
     levels by how far the work falls from it ("one gap / several gaps"), and give a concrete example of a weak
     feature next to each lower level.
   - **Descriptors describe the output, not a person**: the subject of every sentence is
     the work ("The plan…", "The rationale…", "The instructions…"), never "a classmate could…", "participants felt…"
     or "the student…".
4. **Pilot**: score 2-3 real or invented samples (a strong, a middling, a weak one). The best work must get the best
   score; if not, revise. With several graders, write a calibration note (grade the same samples together).
5. **Use with students**: say when students see it, how they self-assess with it, and which model work goes with it
   (novices need models, not just the rubric). Task-specific rubrics that give away answers stay with graders.

## Output

- Rubric table (.docx/.pdf or LaTeX, matching the caller's document), type decision record, pilot scores.
- LMS (e.g., Canvas): analytic rubrics map directly to LMS rubrics (criteria rows, ratings columns, points per rating).
