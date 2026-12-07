---
name: matlab-lab
description: Build a self-guided MATLAB or Simulink lab as three student documents - Instructions (setup, files, how to run the script and model, troubleshooting), a Tutorial with Predict boxes and an answer key, and a Results document opened only after each run - plus a student script with ___ blanks and an instructor solution generated from ONE source file, all verified headless. Use when the user asks for a MATLAB lab, Simulink lab, práctica/laboratorio, lab tutorial, lab instructions, results/response document, or wants a lab like an earlier one. class-planner hands labs to this skill.
---

# MATLAB / Simulink Lab

A lab here is something a pair of students completes **on their own**, with the instructor only as support. It
ships as three documents and two scripts:

| Deliverable | What it is | When students use it |
|---|---|---|
| `<Lab>_Instructions.pdf` | Setup, files, how to run cells and drive the model, resume table, troubleshooting. No theory. | Once, before starting; again when something fails. |
| `<Lab>_Tutorial.pdf` (+ `_KEY.pdf`) | Explanation, equations, a **Predict** box before every run, a **Think about it** box after it. Never shows results. | Open the whole time; their predictions and answers are the lab record. |
| `<Lab>_Results.pdf` | Per section: the exact console output, the plots, what to compare, an **If yours differs** box. | Only after running each cell. |
| `<Lab>.m` (student) | One cell per tutorial section, `___` blanks with a comment saying what each blank is. | The whole time. |
| `<Lab>_Solution.m` (instructor) | Same cells, blanks filled, plus checks (`assert`), figure export and extra prints. | Instructor only; it generates every number in the Results and the key. |

**Reference implementations:** `<teaching-folder>/README.md` (read the one in the course's language before writing).

**Related skills:** load **academic-writing** before writing any of the three documents; **class-planner** owns the
session around the lab (warm-up, slides, teacher guide); **rubric-design** if the lab is graded beyond completion.

## Workflow

1. **Read first.** Course plan, the session's LOs, the previous session's materials, the textbook sections the lab
   applies (follow the textbook's order of ideas), and the course's file conventions and language. Check the installed
   MATLAB release and toolboxes (`matlab -batch "ver"`); use only tested functions.
2. **Design the arc.** 4–6 sections, each one idea: *explain → predict → run → compare → think*. Put the hardest
   surprise (the thing the linear model or the textbook leaves out) where a prediction will fail. Choose numbers that
   make each lesson visible (scan them in a scratch script first: a 2 % effect is not a lesson).
3. **Write the single source** `source/<Lab>_source.m` (markers below) and build both scripts with
   `python3 ../matlab-lab/assets/build_lab.py source/<Lab>_source.m --student <Lab>.m --solution <Lab>_Solution.m --outdir .`
4. **Run the solution headless** (`matlab -batch`) until every `assert` passes; it exports the figures (vector PDF,
   light theme, `bw_print`) and prints every number the documents quote. Fill the student script's blanks in a scratch
   copy, run it, and confirm it prints the same.
5. **Write the Results document** from the solution's real output (copy the console lines, do not retype numbers),
   then check it: `matlab -batch "<Lab>_Solution" > sol_out.txt` and
   `python3 ../matlab-lab/assets/check_results.py sol_out.txt <Lab>_Results.tex` (rerun after any model change).
   *Only when a lab section asks an open-ended question* (design, troubleshoot, several acceptable answers): read
   `../class-planner/references/problem_solving.md` and end that section with its reflection questions 2–3 (numbers physically sensible? limits behave?).
6. **Write the Tutorial** (student copy + key from one `.tex` with `\ifkey`).
7. **Write the Instructions.**
8. **Verify and deliver** (checklist at the end): compile all, render every page and look at it, check leaks in the
   files students receive, print code listings (`assets/code_listing.tex`), delete aux files.

## The single-source script

| Marker | Student script | Solution |
|---|---|---|
| `«answer»` | `___` | `answer` |
| `%@sol <code>` | dropped | `<code>` (asserts, exports, extra prints) |
| `%@sol-begin` … `%@sol-end` | dropped | the block (whole instructor-only cells) |
| `%@support-begin` … `%@support-end` | each function becomes its own `.m` file next to the scripts | same |

Script rules:
- **Header cell:** what the lab is, where the tutorial is, how to run a cell (Ctrl+Enter / Cmd+Return, *Run Section*),
  *never Run/F5* (it stops at the first `___`), "predict, fill, run, then open the Results at the same section".
- **One cell per tutorial section**, titled the way the tutorial names it (`%% Step 3a · …` ↔ "cell 3a").
- **Blanks** are expressions or values the student derives from the tutorial, not code to copy. Each blank line
  carries a comment that names the quantity and its unit or role (`% integral gain that puts the PI zero on the motor
  pole`), never the expression. Give literal code in the tutorial only for **new syntax** (a function they have not
  used, a `set_param` call), and then leave the *idea* as the blank (the mode name, the coefficient vector).
- Plot colors that work in MATLAB's dark theme; every curve with its own marker and line style; `bw_print` in the solution.
- Results go to the Command Window as one `fprintf` line per run, in a format the Results document can quote.

## Simulink rules (when the lab has a model)

- **Build the model with a script** (`Lab_build_model.m`), never by hand: it is reproducible, it documents the model,
  and it lets students on an older release rebuild it (`.slx` files do not open in earlier releases). Ship it.
- Model the plant **from first principles** with integrators, gains and sums (one integrator per state), so students
  can find each equation in the diagram. Use real component data (data sheet) when the course uses real hardware, and
  validate the model against the data sheet in the first section.
- **Every parameter is a base-workspace variable** read at simulation start (`'Gain','kt'`, `'P','Kp'`). The script
  sets them and calls `o = sim('<model>')`; students never edit the model. Log signals with *To Workspace* (`'Array'`).
- Switch behaviors with variables (`fb` opens/closes the loop, `use_pos` selects the fed-back signal), not by
  rewiring. A `set_param` toggle inside a cell must be undone at the end of that cell.
- Block names may not contain `/`. Use rectangular *Sum* blocks and aligned ports so the printed diagram has no
  diagonal wires; print diagrams with `print('-s<model>/<subsystem>','-dpdf',…)` and `pdfcrop`.
- Use a stiff-capable solver (`ode23t`) when a fast pole (e.g., L/R) is present; set `MaxStep`.

## Writing the Tutorial

Load **academic-writing** first. Every section: a signpost paragraph (what this section does and why), structured
paragraphs (topic sentence first), every chain of equations followed by a sentence that reads it, and a link to the
next section at the end. No contractions. Do not mention exams.

- **It never reveals a result.** No expected plot, value or "you should see" text. Numbers that the run will print
  (poles, overshoot, final values) are blanks the student estimates first.
- **Predict box before every run**, then the line "Run cell N, then open the Results, §N, and compare with your
  prediction." Then a **Think about it** box whose questions compare prediction and result ("Which row broke your
  table, and why?"), with answers only in the key.
- A concept the course has not taught yet gets a short box ("X in one paragraph; we study it in Session N") and no
  question that requires more than the box.
- **Blanks are full, clear sentences**. The sentence around a blank says *what* goes in it, so
  nobody has to guess, without saying *what the answer is*:
  - name the quantity and its unit or form after the blank: "the ideal no-load speed at 12 V is \_\_\_ rpm";
  - for a choice, list the options in the sentence: "friction should make it slightly (higher / lower): \_\_\_";
  - for a reason, ask a question and state the expected length: "Why …? Answer in one sentence.";
  - one blank per sentence when possible; never two unlabeled blanks in a row;
  - not obvious: do not put the direction, the formula already substituted, or the answer's first word in the prompt;
  - not over-guided: give the relation or the data, not the arithmetic steps.
  | Avoid | Write instead |
  |---|---|
  | "Final speed: \_\_\_; higher or lower? \_\_\_" | "From the speed constant, the ideal no-load speed at 12 V is \_\_\_ rpm. Friction should make the simulated speed slightly (higher / lower) than that: \_\_\_." |
  | "Why more? \_\_\_" | "The simulated overshoot is larger than the formula predicts. What in the closed loop explains the difference? (one sentence)" |
  | "Kp = \_\_\_ (= tau/(K*taucl))" | "The proportional gain that gives $\tau_{cl} = 0.1$ s is $K_p =$ \_\_\_." |
- Key: red answers through `\ifkey`; short instructor notes (`\inote`) only in the key.

## Writing the Results document

One section per tutorial section, same numbering. Each section: a topic sentence that states the outcome in general
terms, the **real console output** (copied from the solution run), the figure, one paragraph that says *what to
compare* with the prediction (not *why* it happens: that is the Think box), and an **If yours differs** box listing
the 2–3 most common causes (wrong units, a cell skipped, a blank filled with the wrong variable). An intro box says:
open each section only after predicting and running.

## Writing the Instructions

Sections, in this order (see the references):
1. **What you will do** and the cycle (read → predict → fill → run → compare → think), with why predicting first matters.
2. **What you need:** release, toolboxes (or "no toolbox"), hardware (headphones…), and a **files table** (file → what
   it is for → when to use it), including support functions, data files and the model builder.
3. **Set up MATLAB once:** folder layout (draw it), Current Folder, open the script, a **start-up test** (run the
   header cell and the first section; say exactly what must appear).
4. **Run cells in order:** what a cell is, how to run one, never F5, filling blanks, where output appears, and a
   **resume table** (to restart at §N, first run these cells).
5. **The model** (Simulink labs): how the script drives it, the **variable → block → what it sets** table, the result
   struct (`o.tout`, `o.y`, …), how to look inside without changing anything, "answer No if asked to save", and the
   rebuild command for older releases.
6. **If something fails:** a table "what you see → what to do" with the real error messages.
7. **What to hand in** (if anything): the tutorial with predictions and Think answers; say how it is scored.

## Verification checklist

- [ ] Solution runs headless with every `assert` passing; student script with blanks filled (scratch copy) prints the same.
- [ ] Every number in the Tutorial key and the Results comes from the solution output (`check_results.py` passes).
- [ ] Leak check on the files students receive: student `.m` (no `«`, no `%@`, no answer in comments), Tutorial student
      PDF (`pdftotext` and search for the key's answers), Instructions and Results contain no Think-box answers.
- [ ] The Tutorial student PDF shows no result values; every blank sits in a full sentence that names what goes in it.
- [ ] Simulink: the shipped `.slx` opens; the builder recreates it in a scratch folder; release noted in Instructions.
- [ ] All PDFs compiled, every page rendered (`pdftoppm`) and looked at; code listings printed; aux files deleted.
- [ ] Abbreviations and symbols: in **each** document, the first occurrence of every abbreviation (DC, PID, EMF, SI…)
      is spelled out and every symbol or subscripted quantity ($t_{63}$, $\tau_{cl}$, $t_s$, $u(0)$…) is explained in
      words, including names printed in console output and plot legends. Scan with
      `pdftotext <doc>.pdf - | grep -o -n -E "\b[A-Z]{2,}\b|[a-z]_?[0-9]{2}"` and check each first hit.
- [ ] A lab-plant structure note: when the lab uses several plants or controllers, the Tutorial says why each plant gets
      the terms it gets (e.g., first order without integrator → PI; natural integrator → PD; lightly damped, no
      integrator → PID).
- [ ] Lab slides (if any, via class-planner) are only a briefing: warm-up, how the lab works, break, wrap-up.
