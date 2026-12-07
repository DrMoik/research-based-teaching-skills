---
name: test-construction
description: Design, write, verify and deliver course exams (partials, midterms, finals, quizzes, prerequisite tests) grounded in test-construction research - learning-objective grids, Webb DOK / revised Bloom levels, multiple-choice item-writing guidelines, short- and long-answer design, rubrics, test length, study guides, exam wrappers and item analysis. Use whenever the user asks to create, design, blueprint, review or improve a test, exam, quiz or its items, solutions, rubric, grid, study guide or formula sheet, or to deliver one on the course platform.
argument-hint: "[exam name, e.g. 'Partial 2' or 'Final']"
metadata:
  author: Miguel Ángel Gálvez Zúñiga
  version: "1.0.0"
---

# Test Construction

Part of the teaching suite: objectives and DOK tags come from **learning-objectives**, the course schedule from **course-planning**,
in-class quizzes and exit tickets live in **class-planner**, every rubric is built with **rubric-design** (call it for
step 5 and the long-answer rules), and all prose (instructions, stems, solutions, study guide, wrapper, guides) is
written with **academic-writing** loaded.

Build fair, rigorous exams that reveal *understanding*, not calculator skill, following five sources condensed in
`references/theory.md`: Clegg & Cashin (1986, IDEA Paper 16); Haladyna, Downing & Rodriguez (2002, 31 MC guidelines);
Wankat & Oreovicz (2015, *Teaching Engineering* Ch. 11); Felder & Brent (2016, *Teaching and Learning STEM* Ch. 8);
Webb's Depth of Knowledge and the revised Bloom taxonomy. Read that file before designing items.

**Reference implementation:** `<teaching-folder>/README.md`. Keep **one folder per test**, so that editing one test never regenerates another: `Prerequisite_Test/` and `Partial1/`. Each folder holds `<Test>.tex` (one source builds the test and a separate Solutions & Rubric), `<Test>_Figures.m`, `<Test>_Verify.m`, `build_grid.py` (its own objectives) and `build.sh`. A test delivered on the platform also has an import builder (e.g., `build_canvas_qti.py`). The shared pieces sit in the course's `Tests/`: `exam_style.tex` and `grid_builder.py`. A prerequisite test must stay within the prerequisite study guide handed to students; never grade course content on it. Reuse them; do not start from scratch.

## Workflow (the user approves at each gate)

1. **Read first, completely.** Course learning objectives (syllabus), the notes/sessions the exam covers, and every
   reading in the course's `Tests/` folder — `find` recursively (new PDFs appear over time; check subfolders) and read
   every page, including scanned PDFs (read them as images). Never report on a document you only skimmed.
2. **Blueprint → PDF for approval.** (a) goals/LO table with the assessed LOs marked; (b) DOK × item-type table (the
   objective-grid template); (c) item table: #, type, points, LO, DOK, Bloom process, estimated minutes, draft stem,
   grading mode. Check against the Hard rules below before showing it.
3. **Write the items** (rules per type below). Every number in a stem is chosen so answers are clean.
4. **Figures and numbers in MATLAB.** All plots come from a figures script (light theme,
   `exportgraphics(..., 'Width',w,'Height',h,'Units','centimeters')`), printed in black and white, so `LineWidth` ≥ 2.5
   (dashed ≥ 3), `MarkerSize` ≥ 8, and a distinct marker plus line style on every curve (`MarkerIndices` to thin them). A verification script recomputes *every* key,
   distractor and number quoted in the solutions and must report **0 failures**; give `build.sh` a `--text` flag that skips both MATLAB steps, and use it when only wording changed; failures in the checker itself get
   fixed and explained, never waved away.
5. **Solutions & rubric** as a separate document: key, worked solution, why each distractor is wrong, alternative
   solutions, tolerance of each auto-graded item, and a level-based rubric for each long answer (build it with **rubric-design**; default type: task-specific analytic).
   *Only for an open-ended long answer or design item* (Bloom 4–6, several acceptable answers): read `../class-planner/references/problem_solving.md`;
   its (b)/(c) extension (ranked explanations, failure brainstorm) can supply the high-level 10–20 %, and the rubric follows the McMaster steps.
6. **Support documents:** study guide (objectives checklist, format, practice items of every type with answers, a
   long-answer example with a strong and a weak response scored by the rubric, how to study, appeals policy); formula
   sheet (look-up formulas only — nothing an item asks for); ungraded comment box at the end of the exam; exam wrapper;
   instructor administration guide.
7. **Grid** in the course template (.docx and .pdf): plain black text, no highlighting, every item listed exactly once.
8. **Build and look.** One build script regenerates everything in dependency order; render every page and check layout
   (items not split across pages, labels readable, no answer given away by a figure title).
9. **Deliver** (only after the user approves the content PDF): on the institution's platform (settings in `<teaching-folder>/README.md`).

## Hard rules (user's decisions — do not relitigate)

Length and mix below are **defaults for a partial exam**: confirm them for each test (a quiz or another course's exam
may differ). Course-specific notation lives in the course's `Tests/CONVENTIONS.md`; read it first.

- **Length:** points printed at every item; total time and points set per test (the course's `Tests/CONVENTIONS.md` gives its format).
  The author's solve time stays under 1/3 of student time, or 1/4–1/5 if computation-heavy (Felder & Brent) — flag if at risk. Time a self-solve before release.
- **Item-type mix (partials):** ≥2 multiple choice (MC), ≥2 short answer (SA), ≥2 long answer (LA). A calculation *with* choices is
  MC; *without* choices it is SA.
- **High-level share: at least 25 % of the points** (DOK 3). The user chose this deliberately above Felder & Brent's
  10–20 %; state it in the design record, don't argue it.
  Count DOK **per long-answer part**, not per item: calculation parts are DOK 2; only decide/predict/justify parts
  (ideally with more than one defensible answer) count toward the 25 points.
- **Design for timely feedback:** grading must be agile. Auto-graded MC and numeric SA give students most of their score and
  item feedback right away; hand-graded long answers are kept to what the professor can grade and return within one week
  (Felder & Brent: feedback delay erodes formative value; Wankat: feedback must be prompt). Long answers are reserved for
  what MC cannot do — students formulating and justifying their own answer (Clegg & Cashin).
- **Ideas, not calculator:** analytical items use values that give clean answers; complex-number and symbolic work is
  tested for the idea. The user dislikes superficial MC — MC must require interpretation or application.
- **Only practised skills:** new plants and plots, but only task types taught in class, notes, homework or study guide.
- **No names or titles at the start of items, problems, plant blocks or the rules box** (no "**A tracking system with an
  observer.**", "**The valve actuator.**", "**How this exam works.**"): start directly with the content. Item numbers, points,
  "Figure n" and "Table n" are the only labels.
- **Mathematical notation, never software commands** in stems, options, tables and solutions: "the controllability
  matrix $\mathcal{C}$ has rank 2", "the eigenvalues of $A-BK$", not `rank(ctrb(A,B))`, `eig(A-B*K)` or "MATLAB prints".
  Use the proper names (controllability/observability matrix, characteristic polynomial). MATLAB only makes the plots and
  checks the numbers; data from it are "simulated runs", not "MATLAB output".
- **Figures are called "Figure 1", "Figure 2"** — never "stimulus", "S1", "S2" (in tests, solutions, plot titles).
- **Course conventions:** notation and wording rules per course in `<teaching-folder>/<COURSE>/Tests/CONVENTIONS.md`.
- **Delivery constraints:** the platform and exam conditions (how long answers are entered, calculator, allowed
  materials) are in `<teaching-folder>/README.md` and the course's `Tests/CONVENTIONS.md`. If long answers are typed, never require drawing.

## Item rules

**Multiple choice** (Haladyna et al.; IDEA 16; Felder & Brent)
- Prefer *item sets* (interpretive exercises): 2–5 items on one new plot (from the course's tool) or table.
- Stem is a complete, positive question with the central idea; minimal reading; no window dressing, no trick items.
- 3–4 options; every distractor is a real, documented student error (write the SA version first, then build distractors
  from its typical wrong answers). Options homogeneous and about equal length; the key is never the longest; no
  negatives in options; no "none/all of the above"; no "always/never"; vertical list, capital letters.
- Options in logical or numerical order; spread keys across A–D by choosing the order of *distractors*, not by shuffling.
- MC replaces short answers, never long problems (no partial credit).

**Short answer**
- One or two objectives; 3–5 lines of work; auto-graded numeric answer with ±1 % (±0.5° for angles); several boxes ⇒ several
  platform questions.
- Keep items independent: an item must not need another item's answer, and no stem may reveal another item's answer (e.g.
  giving the solution form that a MC item asks for).

**Long answer**
- DOK 3: a decision or explanation justified in a paragraph, built on computed parts.
- Level-based rubric per part with partial credit, follow-through credit for earlier slips, reasoning weighted over
  arithmetic, and the alternative solutions to accept.

## Platform delivery
Build an import file only from the approved content. Platform settings (question groups, numeric and essay types,
time, attempts, lockdown browser, accommodations) are in `<teaching-folder>/README.md`.

## After the exam
Anonymous, one-item-at-a-time essay grading; return within one week; item analysis (top vs. bottom quarter, H − L) and
distractor counts; reteach the most-chosen distractors; scale (not curve) if the exam was at fault; written appeals within
one week, only the disputed item regraded; exam wrapper; update the item bank.
