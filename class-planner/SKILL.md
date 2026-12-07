---
name: class-planner
description: Plan class sessions WITH the user in stages - intake, session objectives, real application and opening, storyboard, content chunk by chunk, choice of deliverables, draft review - each stage proposed with options and a recommendation, decided by the user and logged in the session's PLAN.md, before building guided notes (student copy + key), slides and teacher guide, activities, demos, labs, exit tickets, a separate homework and the verifying MATLAB/Python script, with PDFs of everything. Use when the user asks to prepare, plan or continue a class, session, week, lecture, lesson, guided notes, handout, activity, lab/practice, demo, problem set, first day of class, or to make a session more engaging/active, or to reflect on and revise a session after teaching it.
argument-hint: "[course + session/week + topic]"
metadata:
  author: Miguel Ángel Gálvez Zúñiga
  version: "2.1.0"
---

# Class Planner

Build class sessions in which students *do* the thinking, **planned together with the user**. A session is never
one-shot: each stage below ends with a question to the user, not with a file. Read the theory first:
`references/theory.md` (F&B ch. 1, 4, 5, 6, 7, 9; Wankat ch. 6; Chi's active-constructive-interactive modes; flipping; AI; problem-solving skills) and `references/motivation.md`
(SDT, the Howard et al. meta-analysis, *How People Learn II* ch. 6, the humanistic side of engineering).
How materials look and are built is in `references/build_rules.md`; slide design is in `references/slide_design.md` and
guided notes in `references/guided_notes.md` (read all three at stage 6).

The rest of the suite:
- **learning-objectives** supplies the session objectives;
- **course-planning** decides which objectives go in which session;
- **career-applications** finds sourced professional applications (stage 2);
- **test-construction** handles quizzes and exams;
- **rubric-design** builds the rubric or checklist for any graded lab, activity or homework;
- **buzan-mindmap** makes one-page visual summaries;
- **academic-writing** governs every piece of prose this skill writes;
- **matlab-lab** builds any MATLAB/Simulink lab (Instructions, Tutorial, Results, single-source scripts);
- weekly **self-study / study sets** (pre-class retrieval and practice, as in `course-planning`) belong to a dedicated
  study-set skill. If no such skill is installed, say so and ask before building one; never fold a study set into the notes.

**Reference implementations and course conventions** (language, tool, brand, platform): `<teaching-folder>/README.md`.
Read the implementation in the course's language before building.

## How the conversation runs

- **One stage per turn** (stage 4: one chunk per turn). End every turn with the decision you need, never with
  "shall I continue?". Use `AskUserQuestion` for discrete choices (2-4 options, recommended first); use plain chat
  for open discussion, and keep discussing until the user decides.
- **Propose, don't ask blank questions.** Bring a concrete draft or 2-4 options with a recommendation and one line of
  reason each; the user reacts. Ask open questions only for facts only the user knows (stage 0).
- **Log every decision in `PLAN.md`** (template below) in the session folder as soon as it is made: the choice, the
  reason, and open questions. A new conversation starts by reading `PLAN.md` and resumes at the first open stage.
  Logged decisions are not reopened unless the user reopens them.
- **"You decide" / "skip"** is allowed: proceed with the recommendation, mark it *assumed* in `PLAN.md`, and list all
  assumed items at the draft review (stage 6).
- **Going back is normal.** If a later stage shows an earlier decision is wrong (the storyboard does not fit the time,
  the application cannot carry the math), say so, propose the fix, and update `PLAN.md` once the user agrees.
- **No files except `PLAN.md` and verification scripts before stage 6.** Numbers shown in stage 4 already come from
  a script run in a scratch folder, so what the user approves is correct.
- If the request conflicts with the course plan (a different week, topic or tool), raise it at stage 0.

## Stages

0. **Intake.** Read completely: the course plan and syllabus (the session's objectives and its place in the schedule),
   the previous session's materials and `PLAN.md` (its post-class notes), the course conventions (language, tool,
   file names, LaTeX vs. Markdown, `Tests/CONVENTIONS.md`), and the course's `Applications.md`. Check which software
   is actually installed (e.g. `ver` in MATLAB). Then report in a few lines what you found and what is missing, and
   ask (one `AskUserQuestion`, ≤4 questions) only what the files cannot tell: how the last session went and its
   muddiest points, session length and room, anything the user wants to try or avoid. Create `PLAN.md`.
1. **Session objectives.** Propose 1-3 objectives with verbs taken from the course LOs (via **learning-objectives**),
   and what students should be able to do at the exit ticket. User keeps, cuts or rewords.
2. **Application and opening.** Run **career-applications**: show 2-4 sourced candidates (role, company/sector,
   task, numbers available, link) and, for each, the opening question it would pose; recommend one. The user may bring
   a LinkedIn post or contact of their own. Decide the application, the opening question and how the session returns
   to it at the end.
3. **Storyboard.** A timeline table: block, clock minutes, purpose, activity type and format, group size, **mode (P/A/C/I)**; it adds up
   to the real session length with breaks. Follow the session template and planning rules below: chunks of ≤10–15 min, each followed by an activity; teach
   inductively (the application or a challenge before the theory, examples before generalization). Offer alternatives
   only for the doubtful blocks. Decide the arc before any content is written.
4. **Content, chunk by chunk.** For each chunk, in order, show:
   - the idea in 2-4 sentences (what it means, how to read its equation);
   - the worked example with its numbers (from the scratch script) and the case the activity uses instead;
   - the activity: student-facing instruction, format, minutes, **the output students produce and its mode (C or I?)**,
     expected answers, common errors;
   - the planned questions with answers (question types and activity menu in `references/theory.md`; vary format,
     length and group size).
   The user approves or changes the chunk; log it; go to the next. After the last chunk, show the closing (return to
   the opening question) and the exit ticket.
5. **Deliverables.** Propose the file list for this session (notes + key, slides + teacher guide, lab via
   **matlab-lab**, homework, script, rubric via **rubric-design**) and the language. The user picks; build nothing else.
6. **Build and draft review.** Read `references/build_rules.md`, `references/slide_design.md` and `references/guided_notes.md`, then build only the approved content and deliverables.
   Show the drafts (PDF paths and rendered pages) with a short list: the *assumed* decisions, and the 3-5 places you
   are least sure about. Revise until the user says the drafts are final. Never call a draft final yourself.
7. **Verify and deliver.**
   - run the scripts headless; fill in the student script's blanks in a scratch copy and run it;
   - check every key number against the script output;
   - compile both versions, render every page (`pdftoppm`) and look at them: layout, label overlaps, nothing clipped,
     no answer given away by a figure title; check the file students actually receive;
   - fix, rebuild and look again; deliver PDFs of everything (notes, key, every script as a listing PDF);
   - delete `.aux`, `.log` and other temporary files; report the file list, the verification and any conflicts.
8. **After teaching** (when the user reports back): ask what worked, what didn't, and the muddiest points; write
   them in `PLAN.md` under *Post-class*, with what to change next time. Judge a change by exit-ticket and
   isomorphic-question results, not by whether students liked it (metacognitive illusions; theory §6). The next session's intake starts there.

## PLAN.md (in the session folder)

```markdown
# <Course> · <Week/Session> · <Topic>
Status: stage <n> of 8 · last updated <date>

## Decisions
| Stage | Decision | Reason | Assumed? |
|---|---|---|---|
| 1 Objectives | ... | ... | |

## Storyboard        (stage 3 table, kept current)
## Chunks            (one subsection per approved chunk: idea, example + numbers, activity, questions)
## Deliverables      (approved list)
## Open questions
## Post-class        (stage 8)
```

## Session template (adapt the timings)

| Block | Purpose | Typical activity |
|---|---|---|
| Hook (5–10 min; unlabeled for students) | attention + a need to know | **a cool real application of the topic (first choice)**, a surprising demo or result, predict-then-show, a puzzle, a real failure, case or short video, a "boring" topic opened with why you'll need it |
| Chunk → activity (×3–6) | build understanding in small pieces | think-pair-share, TAPPS on a worked example, card sort/matching, "take the next step", gap filling, ConcepTest/poll, brainstorm |
| Jigsaw / team task (optional) | derive or apply something bigger | expert groups → teach back → table |
| Lab / practice (in long sessions) | transfer to the tool | scripted blanks + predict-then-run + a small design challenge |
| Return to hook | closure | answer the opening question with today's idea |
| Exit ticket (≤5 min) | retrieval + formative feedback | main point in one sentence, one quick application, muddiest point |

Use **variety**: no cuckoo-clock rhythm. Vary activity type, duration (5 s–3 min), the interval between activities
(1–15 min) and group size (1–4).

## Planning rules (user's decisions)

- **Never use "card" ("tarjeta" in Spanish) as a label or category.** No "tool card", "concept card", "Card 3", or "one card per slide",
  and that goes for notes, slides, teacher guides, PLAN.md and chat. Use a plain heading or the thing's real name instead ("Tool: …",
  "Slide 12", "Summary box"). This rule does not cover a real physical activity such as a card sort.

- **The hook is an attractive idea, not a section name.** Students should feel it, not read the word "Hook" (or "Gancho" in Spanish materials).
  If it isn't something you'd stop scrolling for, find a better one. An abstract math setup ("three exponentials")
  is not a hook; the gadget it explains is.
- **Active learning in every session.** The notes show each activity in a highlighted box with its format and minutes.
  The key adds short instructor notes (common errors, what to ask).
- **Ideas, not calculator.** Choose numbers that give clean answers, and test the idea, not the arithmetic.
  Keep explanations simple and conceptual.
- **Depth of every activity (Chi, theory §6).** Tag each block P, A, C or I by the *output* it asks for. Most activity
  blocks should be C or I, and a lecture chunk (P) is followed by a C or I block. An activity is only interactive if
  partners must use each other's ideas ("agree, extend, or find the flaw in your partner's answer"). Otherwise it is
  two self-explanations side by side. Constructive prompts: explain why, justify this step, compare two cases,
  predict and then check, draw the diagram, complete the faded step, find the error, write a deep question for
  your partner.
- **Problem-solving skills (theory §7).** Every worked example starts with "What type of problem is this? Which
  method?". At least one example per session is solved thinking aloud, with a check and, where natural, a wrong turn
  that gets caught. Homework mixes in one problem from an earlier topic and, when it fits, one the current method can't solve.
- **McMaster only when needed.** If a problem, activity, homework or project is open-ended (Bloom 4–6, no obvious
  method, several acceptable answers), or the user asks for McMaster, Pólya, structured problem solving or PBL, read
  `references/problem_solving.md` and offer the McMaster scaffold (and its (b)/(c) extension) as an option. Never
  apply it to routine problems.
- **Concept-question cycle:** individual vote → peer discussion (groups of 3–4) → instructor explanation → a **new
  isomorphic question** (same idea, new surface), planned in advance.
- **Script critique.** Students won't challenge each other unprompted. Give a role ("skeptic"), a sentence opener
  ("I disagree with ___ because…") or a planted wrong answer to attack.
- **Teach-back:** in jigsaws, tell experts at the start that they *will* teach, and ask them to connect ideas, not recite.
- **Constructive steps stay oral or in ungraded scratch work.** When explanations are typed and recorded, students copy
  instead of thinking.
- **Video and simulation:** segments ≤6 min (≤10 max), each wrapped in predict → watch/run → compare.
- **Pre-class work (only if the user wants it):** short interactive material plus a quiz with feedback, never a whole
  chapter or full recorded lecture. Open the session on the most common error (JiTT). Never re-lecture the pre-work.
  Retrieval matters more than the device: cards or mini-whiteboards are as good as clickers.
- **Technology and AI:** choose the tool from the objective (what it practises, what feedback it gives) and reuse
  before building. AI use must move students up the modes: students question, critique or teach the AI (find its
  error, explain to it), never just receive its answer. Pair every AI step with a peer or justification step, to
  counter the digital dependence and reduced interaction that the evidence reports.
- **Questions:** give thinking time first (≥5 s, or a pair activity), then call on anyone, not only volunteers.
  No cold-calling without thinking time. Collect several answers before revealing one, and respond to wrong answers with respect.
- **Two kinds of example**:
  - **By-hand worked examples and activities use something mundane** that everyone lives (e.g., commute times on two
    routes), with clean numbers. Do not run the hand calculations on an unfamiliar industrial variable.
  - **The real application carries the industry flavour** (from **career-applications**: a real system, dataset or
    plant model, whatever the course works with). Introduce it with 2–3 context slides before using it: what is
    measured or controlled, why it matters (cost, quality, safety, customer), and how it works (the physics, in plain
    words). Mirror that context as a short section in the notes.
  - Make the bridge explicit ("the plant's quality limit plays the role of the 30-minute commute limit"), and close by answering the
    opening question for both the everyday example and the real application.
- **Never mention exams, partials or quizzes** in notes, slides, guides or homework unless the user explicitly asks
 . Motivate tasks by what they practise or build, not by a test.

## Motivation checklist (see `references/motivation.md`)

- **Meaning:** connect to students' interests, goals, prior knowledge and real people (users, clients, community).
  Give a rationale for every required task.
- **Competence:** challenge that is optimal (neither trivial nor frustrating), with structure (clear goals, scaffolds, hints)
  and informational feedback. Praise effort and strategy, not ability.
- **Autonomy:** small meaningful choices. Use non-controlling language ("you'll find problems 6–9 useful for Friday")
  rather than "you must"/"should". Acknowledge feelings and difficulty.
- **Relatedness and belonging:** use names. Frame difficulty as normal ("everyone struggles with this at first").
  Keep a mastery climate in which errors are part of learning, and avoid public ranking.

## First day / first week

Use F&B ch. 3 (see `references/theory.md`):
- introduce yourself; learn names; ask for students' goals, rumors they've heard and their expectations of you;
- go over the key policies and define cheating;
- explain why the class uses active learning (this pre-empts resistance);
- use a course map (graphic organizer), applications, a demo with prediction, and an open-ended problem to revisit at the end;
- hand out the prerequisite study guide (the prerequisite test is built with **test-construction**);
- finish with a minute paper.
