---
name: learning-objectives
description: Write, check, level and repair course goals and learning objectives ("Given…, do…" action-condition form), tag them with revised Bloom and Webb DOK levels, map them to goals, ABET/program outcomes and assessments, and turn them into exam study guides. Use when the user asks to write or review learning objectives, outcomes or goals, classify objectives or items by Bloom/DOK, fix objectives flagged by a rubric, build an LO-assessment alignment map, or make a study guide ("to do well on the exam you should be able to…").
argument-hint: "[course, unit or list of objectives to write or review]"
metadata:
  author: Miguel Ángel Gálvez Zúñiga
  version: "1.0.0"
---

# Learning Objectives

Objectives are the backbone of the teaching suite: **course-planning** writes them once, **syllabus-design**
publishes and maps them, **class-planner** opens and closes every session with them, and **test-construction**
blueprints exams against them. LO statements follow the rules below; any prose around them (study guides, rationale,
repair notes) is written with **academic-writing** loaded. The readings behind this skill are condensed in `references/theory.md`
(Felder & Brent ch. 2; Wankat & Oreovicz ch. 4; revised Bloom; Webb DOK). Read it before writing or judging objectives.

## Vocabulary

- **Goal**: a broad course outcome, 4–6 per course, one per major unit plus engineering practice. It may contain several verbs.
- **Learning objective (LO)**: an observable task a student can do after a section. Number it under its goal (`1.1, 1.2…`), with at most 3 per goal.
- **Session objective**: 1–3 per class, displayed at the start and checked off as the class covers them.
- ABET calls course-level objectives *student outcomes*; ABET *program educational objectives* describe graduates a few years out.

## Workflow

1. **Collect the frame**: the official program (at Tec, the *programa analítico*) or the topics, the program outcomes or
   ABET student outcomes the course must cover, and what downstream courses assume. Every LO must trace back to one of these.
2. **Draft each LO as "Given [what students receive], [one action verb] [task] [criterion if useful]."**
   - The condition fixes the content and the context.
   - The verb fixes the depth.
   - Add a criterion (to a tolerance, within a time limit, judged by a rubric) only when it matters.
     For higher-level LOs, use behavioural indicators instead of minimum standards.
3. **Check every LO against the rules below**, then tag it with one Bloom process and one DOK level.
   Decide the level by what is *routine for these students*, not by the verb alone.
4. **Check the set**:
   - a few LOs at Bloom 4–6 / DOK 3;
   - within a goal, LOs climb from analyze to design to build;
   - any material that is purely Level 1 goes to a handout, not to class time;
   - at least one "explain in your own words" LO for concepts students can apply without understanding them;
   - every LO is reached by some practice and by some assessment.
5. **Map it**: a table of LO × goal × program outcome × where it is practised × where it is assessed.
   A "—" in any assessed column is a misalignment. Fix it or justify it.
6. **Cut**: if no good LO can be written for a topic, propose dropping it (need-to-know vs. nice-to-know).
7. **Deliver**: the LO list goes into the syllabus (syllabus-design) and the schedule. Section-level LOs go into study guides.

## Rules (from the readings, and from the user's graded feedback)

- Observable and clear. Never use the "forbidden four": *know, learn, understand, appreciate*.
  The test: would you put this task on an exam? The student should be able to say "I can / can't do that yet",
  but the LO must not give away the exam question.
- **One verb, one cognitive level per LO.** "Select and justify" (apply + evaluate), "design and tune", "interpret and select",
  "build and validate" combine two levels and are marked down by syllabus rubrics.
  - Keep only the higher verb; it implies the lower one: "justify a control strategy", "design a PID".
  - Two verbs are acceptable only at the same level ("determine stability and the steady-state error").
  - Goals may be broad and use several verbs; LOs may not.
- Every LO uses the action-condition structure. Goals are visibly broader than LOs, and each LO maps visibly to a goal and to an assignment.
- Objectives are not activities: "derive the transfer function of…" is an LO; "watch a demo of…" is not.
- Affective goals (professional and ethical behaviour) are stated positively, as expectations of future engineers, never as threats.

## Leveling cheat sheet

| Revised Bloom | Typical engineering task | DOK |
|---|---|---|
| Remember | state a definition, plug numbers into a given formula | 1 |
| Understand | explain in your own words, interpret a simple plot, classify | 2 |
| Apply | carry out a taught procedure on a new case | 2 |
| Analyze | multi-step problem, predict system behaviour, interpret a complex plot | 3 |
| Evaluate | choose and justify among options, critique a solution, find errors | 3 |
| Create | design to specifications, plan an investigation (over days or weeks) | 3–4 |

- Explaining one's reasoning, or a task with more than one defensible answer that must be justified, is usually DOK 3.
  A one- or two-word explanation is DOK 2.
- DOK 4 needs extended time with several connections (a project), so on-demand tests rarely reach it.
- Long but repetitive work stays at DOK 2.
- Watch the **source of challenge**: an item must not be hard because of its reading load, cultural references or
  specialized knowledge that the LO does not target.

## Study guides (Felder & Brent)

For each exam, give students a section-level list one to two weeks before:
"To do well on this exam you should be able to…".
- The list covers *types* of questions, including the high-level ones.
- State that every exam question comes from the guide, then draw the exam from it.
- For a full exam package (formula sheet, practice items, wrapper), hand over to **test-construction**.

## Output

- A numbered LO table: `#`, LO text, goal, Bloom process, DOK, program outcome, practised in, assessed in.
- For each LO you repaired, give the old version, the new version and the rule it broke.
- Write in the course's language (EN or ES). Keep the LO numbering identical everywhere it appears.
