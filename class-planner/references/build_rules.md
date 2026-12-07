# Build rules (stage 6-7)

Read before building any file. These are the user's standing decisions about how materials look and are
made; the planning stages decide *what* goes in them.

## Materials

- **Frame box at the top of the notes:** the session objectives, an agenda with clock times that add up to the
  real session length (break included), a reference reading, and the file names.
- **Write all prose with the `academic-writing` skill loaded**. Notes, tutorials, results
  companions, homework, teacher guides, slide text and self-study sets need structured paragraphs, not loose sentences between blanks:
  - each section opens with a signpost (what this section does and why) and ends with a link to the next;
  - each paragraph opens with its main claim (topic sentence), develops it with the evidence or reasoning, then links on;
    one idea per paragraph; line up the topic sentences: they should read as a summary of the section;
  - reader-first: background the student needs, concrete number or example next to every abstraction, strong verbs,
    no contractions, no empty openers. Activities, blanks and boxes stay; the prose around them follows these rules.
- **Labs are built with the `matlab-lab` skill**: three documents
  (Instructions, Tutorial + key, Results) and a student script + solution generated from one source. The tutorial
  explains and asks for a prediction before every run, never shows a result, and words every blank as a full sentence
  that says what goes in it; results live only in the Results document, opened after each run.
- **Every sequence of equations is followed by a sentence that reads it**.
  A chain with ⇒, a derivation of several lines, or two or more equations displayed together is never left alone:
  the next sentence says in plain words what it means or how to read it (e.g., "In words: putting the PI zero on the
  motor pole leaves a pure integrator in the loop, so the closed loop is first order with a time constant we choose.").
  This applies to notes, keys, tutorials, self-study sets and slides (on slides, a one-line caption under the equations).
  A single short equation that the surrounding sentence already explains needs nothing extra.
- **One source → student copy + key** (LaTeX `\ifkey`, red answers). Start from `assets/guided_notes_template.tex`,
  or reuse the course's existing style.
- **Every figure and number comes from a script in the course's tool, cell by cell for live use, run headless and checked.**
  - MATLAB:
    - pair the notes with a `<Session>_Demo.m` (instructor) and a student `Practica_*.m`/`Lab_*.m` with `___` blanks;
    - use colors that work in MATLAB's dark theme (no black markers);
    - **figures must survive black-and-white printing:** `LineWidth` ≥ 2.5 (dashed/dotted ≥ 3; stems and
      `xline`/`yline` too), `MarkerSize` ≥ 8, and every curve gets its own marker (o, s, ^, d, v, x) **and** line style
      (`-`, `--`, `-.`, `:`) so students can tell lines apart without color. On dense curves thin the markers with
      `MarkerIndices` (≈ 10–15 per line). The legend must show the marker and the style. Check the exported PDF in grayscale.
      Shortcut: copy `assets/bw_print.m` to the end of the script and call `bw_print(f)` after `theme(f,'light')`;
      it also handles Control System Toolbox charts (bode/step/rlocus). Draw >4 step responses with `plot(t, step(T,t))`;
    - export with `theme(f,'light')` and `exportgraphics(..., 'ContentType','vector','Width',w,'Height',h,'Units','centimeters')`;
    - **3-D surfaces as PNG** (`'Resolution',300`), because a vector surf export hangs.
  - Python: the same pattern, with matplotlib (`lw`≥2.5, distinct `marker`/`ls`, `markevery`) and a `__main__` self-check.
- **PDFs of everything.**
  - `publish` fails on scripts that contain `___` and mangles comment headers, so print code with
    `assets/code_listing.tex`: `pdflatex -jobname=<Script> "\def\script{<Script>.m}\input{code_listing.tex}"`.
  - It handles accents and Greek letters through `literate`; add any missing characters there.
- **Course language:** Spanish courses get Spanish notes, comments and figure labels. Keep the course's file-naming pattern.
- **Term-heavy content** develops each term in four layers: Theory, The gist of it, Picture it, Memorize it.
- **Slides are not self-explanatory without instructions**.
  - Every activity slide carries an instruction bar: format + minutes, plus an imperative, student-facing instruction
    that names the section of the notes where students write.
  - Every deck ships with a **teacher guide** (`<Session>_Teacher_Guide` / `_Guia_Docente`, in the course's language, `.docx/.pdf`): a preparation checklist,
    rules for running activities, a session-at-a-glance table, and one section per slide (thumbnail, time, objective,
    what to say verbatim, how to run it, expected answers, common errors, transition).
  - The guide and the speaker notes come from ONE source (`guia_docente.json`, or the speaker notes themselves),
    so they never diverge.
    Reference generators (JavaScript and python-pptx): `<teaching-folder>/README.md`.
- **Slides follow `references/slide_design.md`** (research overrides the earlier slide rules,
  which were written without sources). In short: one assertion per slide as a ≤ 2-line sentence headline; visual
  evidence in the body (no bullets); labels on the figure; < 20 projected words per minute; complex figures built in
  ≤ 4 steps; a small concept color code used identically on slides, notes and figures; conclusion slide last.
  **Colors come from the course brand** (`<Course>/Brand/`, `slide_design.md` §5b): concept code inside figures, one
  section color per section on the slide chrome, warm paper background. If the course has no brand folder yet, propose
  2–3 rendered options at stage 5 and let the user choose before building.
  The earlier user rules that remain, adapted to the research:
  - **One idea per slide, stated completely in the headline** (gain margin and phase margin get separate slides);
    answer headlines state the conclusion ("Answer: house B lags 4.8 h, so its wall is the slower filter").
  - **Decks are taught by different professors**: the gaps are closed in the teacher guide
    and speaker notes (what to say, verbatim if needed), not by putting the spoken explanation on the slide
    (redundancy, coherence: `slide_design.md` §2, §4).
  - **Every concept carries its meaning and how to read its equation**. Full order
    (meaning in words → equation → how to read each symbol → one sentence reading it → worked example → what it is for)
    lives in the **notes**. On the slide: the headline gives the meaning, the evidence is the figure or the equation with
    each symbol labelled next to it and a one-line reading under it; the worked example is built step by step.
  - **Notes are a full reading document, not a skeleton** (`guided_notes.md`): a student who
    missed class can learn from them alone; everything assessable that the slides omit is there.
  - **State the assumptions a formula depends on** before the formula (e.g., population vs. sample before variance).
  - **Answer slides show the steps and the interpretation**, built step by step, not just the numbers.
  - **Every question posed to students is answered on the slide right after it**: warm-up, activity, concept question,
    isomorphic question and the exit ticket (shown only after the tickets are collected). The answer slide carries the
    "Answers"/"Respuestas" tag, one row or step per question, and the interpretation. No exceptions: the opening
    question/vote is also answered on the next slide (the closing slide may return to it, but never as the first answer).
    After inserting slides, update the slide numbers in the teacher guide.
  - **Activity slides are self-contained:** data, numbered steps and the figure on the slide (repeat the figure
    rather than "see the previous slide"); an evidence-first slide with a question headline, revealing the assertion
    after the activity, is the default activity form (`slide_design.md` A1 exception).
- **One storyline**.
  - The opening application poses one question; a map slide with ≤ 4 image-anchored sections, each mapped to a
    sub-question; the section image repeats as a corner icon (`slide_design.md` §3).
  - Sections follow a recognisable arc (guiding question → concept slides → activity → answer → quick check), but vary
    activity type, length and medium (board, slides, pairs) so the rhythm does not become predictable (Felder & Brent 2005).
    The closing conclusion slide answers the opening question and stays up during questions.
  - Long sessions: a running scoreboard that gains one key idea per section (mirrored in the notes) may replace the
    breadcrumb; no navigation bars across the top or left of every slide.
- **Presentation clarity (apply silently; never cite style manuals in teacher or student materials):**
  - up to 3 numbers in a sentence, 4–20 in a table, more in a figure;
  - figures in the notes numbered, with a caption and the data source; on slides no figure title (the headline says it),
    a short source listing (author, year);
  - axes and columns labelled with units, abbreviations defined where they first appear;
  - no gridlines or decoration;
  - text contrast at least WCAG AA (white on orange needs a dark orange such as #B8420A), and line styles or
    patterns as well as colour;
  - the same term for the same thing across slides, notes and code;
  - a references slide (before the conclusion slide, or in the notes).
- **Breaks every 60–90 minutes** in long sessions (about three 10-min breaks in 5 h).
- **Hand methods and plots must agree:** when the notes compute something by hand (e.g., quartiles by median of
  halves), draw the figures from those same values (`ax.bxp` with hand quartiles) rather than letting the plotting
  library recompute them differently.
- **Warm-ups that recall earlier sessions show the material** (the figure or example), not just its name.
- **Units:** never write a unit that collides with a variable in use (e.g., "s⁻¹" in a Laplace session).
  Prefer dimensionless products (σT) or units written out in words.
- **Homework goes in its own document, never in the notes**. The notes end with the exit ticket.
  - A short session homework (a few hand exercises + one tool-verification task) is `Tarea/<Session>_Tarea.tex`
    (or `Homework/`), with the same one-source student copy + key, and the slides point to that file.
  - It must stand alone: no references to notebook variables or note sections a student may not have at hand.
  - Larger weekly study sets are not this skill's job (see the suite list above).
- **Check the file students actually receive**: when a student copy is generated from a key
  (blanks, `«answer»` markers, `.ipynb` from `.py`), the leak check must open the delivered file itself (the `.ipynb`,
  the PDF), not an intermediate. Answers hidden in cell headers or comments leaked once because only the `.py` was checked.
  Also test any offline/fallback path the instructions promise.

## Deliverables (one folder per week, same subfolders every week)

```
<Course>/
  Syllabus/                   plan / syllabus (.md/.docx/.pdf)
  SemanaN/ (WeekN/)
    Notas/                    <Session>_Notes.tex -> .pdf (student) + _KEY/_CLAVE.pdf  (no homework inside)
    Tarea/ (Homework/)        <Session>_Tarea.tex -> .pdf + _CLAVE.pdf (separate homework document)
    MATLAB/ (or Python/)      <Session>_Demo + student lab with ___ blanks, their PDFs, code_listing.tex, figs/
    Presentacion/             slides .pptx + .pdf; fuente/ = generator, equation and figure PNGs
  README.md                   folder index + how to regenerate
```

- The notes `.tex` uses `\graphicspath{{../MATLAB/figs/}}`; run the demo from inside its folder so `figs/` lands there.
- Course plan and syllabus live in `Syllabus/`, never loose in the course root.
- Optional extras: a mind map (`buzan-mindmap`); slides via the `pptx` skill (pptxgenjs or python-pptx, rendered
  equation PNGs, answers on the slide after each activity) following the slide rules above. Render every slide
  (`soffice --convert-to pdf` + `pdftoppm`) and look at it: titles that wrap must not collide with the body.
