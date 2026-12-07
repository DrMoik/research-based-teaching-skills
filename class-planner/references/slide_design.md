# Slide design (stage 6, any deck)

Read before designing or building slides. Research overrides earlier build rules on slides (the old rules were written without sources). Every rule carries its source tag; the tag key is at the end, and the
per-source notes (with effect sizes, samples and limits) are in the original papers (see `SOURCES.md`). When a case is unclear,
open the note, not just this digest.

## 0. What the evidence can and cannot say

- **Slides themselves do not raise learning.** PowerPoint vs. board or overheads: g = 0.07, college g = 0.01 [BAK18];
  most good comparisons found no difference [LS06; MIN01]. Media do not cause learning; the *methods* they carry do
  [CF05; MAY21]. So the question is never "slides or not" in general but *what each slide does*.
- **Students prefer slides, and preference is not learning.** They rate slides as organized and helpful while tested
  learning does not change [BAK18; LS06]; they judged the better assertion–evidence (AE) slides as having "a less
  appropriate amount of text" [GA13]; learners who got their *preferred* medium often learned less [CF05].
  Do not design to student taste; design to the mechanisms below.
- **Most principle effects are from short, lab, system-paced lessons with novices** [MAY21; MAY24]. In a live lecture,
  the instructor's voice is the narration, pace is shared, and students often keep the slides as notes [ALL06].
  The engineering-specific experiments (MRI process, geoscience, circuits) did replicate in classes and with engineers
  [ALL06; GA13; GAR11; GIN06].
- **Boundary conditions are part of every rule.** Almost every principle shrinks or reverses for learners who already
  know the material (expertise reversal) and matters only for complex material (high element interactivity)
  [SWE19; KAL05; GIN06; AS05]. "What is novice" changes topic by topic within one course.

## 1. When to use slides, the board, or the notes

| Content | Medium | Why |
|---|---|---|
| Plots, measured data, Bode/step responses, photos of hardware, block diagrams too complex to draw, simulations, videos | Slide | Visual evidence is what slides add [FB05; ALL13; MAY08 multimedia d 1.39] |
| Derivations, long equation chains | Board, or a partial derivation in the guided notes with blanks | Slides fragment derivations; students say board explanations are clearer [MIN01; KM24; FB05] |
| Simple diagrams you can draw while talking | Board | Drawing in sync is temporal contiguity; no need for a slide [FB05; MAY21] |
| Full reading text, every detail, references | Notes / handout (the notes are the full document) | Projected slides ≠ handout; detail on screen while you speak overloads [ALL13; GAR09T; KM24] |
| Brainstorming, collecting answers | Board | [ALL13] |
| Stories, acknowledgments, discussion | Blank screen (B key / black slide) | Focus moves to the speaker [ALL13] |

What is only spoken and never written must be learned elsewhere: secondary facts that appeared only on bullet slides were
recalled 69% vs. 39% [GAR11]. So every detail the course assesses lives in the notes, even if the slide omits it.

## 2. The slide unit: assertion–evidence

**Rule A1 — Headline = the slide's assertion as one sentence** (a result, an insight, an assumption), never a topic label
("Gain margin") or a bare question [ALL06; GA13; GAR11; ALL13].
- Evidence: facts placed in sentence headlines were recalled 79% vs. 69% (phrase 46→63%, none 23→57%, question 24→58%)
  in a 200-student course [ALL06]; AE decks improved essay comprehension d = 0.81 and one-week recall d = 0.89, with lower
  mental effort, in 110 engineering students [GA13]; students who *build* AE slides understand their topic better
  [AIP13].
- Why: signaling of the main idea, a first-level memory anchor, a safety net for whoever missed the transition, and it
  forces the author to know the takeaway before choosing evidence [ALL13; GAR09T].
- Format [ALL05; ALL13 Tables 4-2, 4-3]: ≤ 2 lines; top-left, left-justified; sentence case; 28 pt bold sans serif;
  break lines between phrases, no orphan word. ~1 headline sentence per ~10 spoken sentences (1–2 min per slide).
- **Exception — evidence first (teaching, complex or disputed claims):** show the evidence under a *question* headline,
  let students work on it, then reveal the assertion on the same slide (Appear) [ALL06; ALL13 evidence–assertion
  sequence]. A question headline left alone, with the answer scattered in the body, was the worst case (24%) [ALL06].
  This is the slide form of predict–then–reveal.

**Rule A2 — Body = visual evidence, not bullets** [ALL13; GA13; GAR09T].
- Evidence types: graph, diagram, photo, drawing, equation, short table (≤ 4 × 4), film.
- Match the representation to the knowledge structure [MAY05 ch3; MAY21]: process or signal flow → flow/block
  diagram; comparison → matrix or side-by-side plots; cycle → cycle diagram; feedback → diagram with return arrows
  (a bullet list cannot show feedback) [ALL13 Fig. 4-20]; chronology → timeline; spatial → call-outs around the image;
  enumeration → short list (only here).
- Pick the visualization that fits the *task* students must do next: an informationally equivalent but task-inappropriate
  picture harms even good students (structure-mapping) [SCH05].
- Images must explain or represent; decorative pictures do not count as evidence [GAR09A; FT05]. Of conference slide
  images only ~30–37% explained anything [GAR09T].
- If a list is unavoidable: 2–4 items, consider rendering it as a sequence of images or a small table [ALL13; SWE05].

**Rule A3 — Few projected words.** < 20 projected words per minute [ALL13]; AE decks ran ~20 words/slide vs. 30–42 for
topic–subtopic [GA13; GAR11]. Text blocks ≤ 2 lines (more than half the room skips ≥ 3-line blocks) [ALL13]. Never
project what you will read aloud: identical spoken + written text with a graphic hurts (redundancy) [MAY05 ch12;
SWE05 ch10] — but see boundary conditions (§4).

**Rule A4 — Words next to what they describe** (spatial contiguity, d 0.72–1.11; strongest in electrical circuits and
mechanics) [GIN06; MAY05 ch12; AS05].
- Label curves and parts directly on the figure; no legend boxes, no "see Figure 3" [MAY05 ch12; RDB14; OI08].
- In worked examples put each step next to the element it computes and write symbols next to their values
  ("from rest (u = 0) to v = 40 m/s") [AS05].
- Only for material that needs both sources; if the figure is self-explanatory, delete the text instead of integrating it
  (integrating redundant text makes it harder to ignore) [SWE05 ch10; AS05].

**Rule A5 — Say it while they see it** (temporal contiguity, d 1.31) [MAY24; GIN06]. Explain each part of a figure when
it appears, not before or after; up to ~7 s of lag is harmless, 14–21 s hurts [GIN06].

**Rule A6 — Build complex evidence in steps, never the headline alone.** Reveal parts of a figure, a table column, or the
connections from measurements to equations one at a time, ≤ 4 builds per slide, "Appear" only, no sound, no fly-in
[ALL13; GA13]. Keep some evidence visible from the first frame (a headline on an empty white slide is glare) [ALL13].
Segmenting into learner-paced or pause-separated steps: d 0.67–0.98 [MAY24; MAY05 ch11]. Progressive reveal of figures
improved later exam scores [BAK18].

**Rule A7 — Point at the part being explained.** Signaling: retention g 0.53, transfer 0.33 [SCH18]; spoken explanation of
a complex, unfamiliar diagram only helped when the referred part was highlighted [LS05; REN05]. Use a pointer,
a highlight build or a color cue; never flashing (flashing was harmful) [SCH18]. Highlight sparingly: emphasizing
everything emphasizes nothing [ALL13].

## 3. The deck: structure and pacing

- **Story first, software second.** Write the main message and the supporting assertions (sticky notes), order them as
  an argument, then make one slide per assertion; anything that supports no assertion is cut [ALL13 CE10; RDB14 rule 2].
  Do not mirror effort (90% of your work on X ≠ 90% of the talk) [ALL13].
- **Beginning answers four questions:** what is the subject, why it matters (money, safety, health, curiosity — the
  hook), what background is assumed, in what order it goes [ALL13 CE4]. Title slide with an orienting image, not just
  a title and names.
- **Pretrain components before the system** (d 0.78–0.92; replicated with electrical apprentices): name each block
  and what it does (plant, sensor, controller, disturbance) before showing closed-loop behavior [MAY05 ch11; VMK05;
  SWE19 isolated elements].
- **Map the session with images, ≤ 4 sections,** and repeat each section's image as a small corner icon on that
  section's slides; a topic anchored with a representative image is recalled about twice as often [ALL13 CE8 citing
  Paivio]. No "Introduction / Conclusion / Questions" items; no navigation bars eating the top or left of every slide.
  A simple hierarchical map helps novices; a complex network map hurts them [RP05; SHA05].
- **Signal transitions and the ending** in words ("That closes the gain margin; now the phase margin"), by the map icon,
  and by a pause; announce the ending so attention rises [ALL13 CE3–5].
- **End on a conclusion slide** that restates the main assertion and sub-assertions with the key image; leave it up
  during questions. Never "Thank you" or "Questions?" slides [ALL05; ALL13].
- **Pace:** ≥ 1 min per slide; title ≈ 60 s; graphs need "soak time" — define axes and curves, then the trend [ALL05;
  ALL13]. ≤ 4 sections; groups of 2–4 items [ALL13; SWE05].
- **Worked examples:** one step per build, a subgoal label on each step, pause to let students predict the next step,
  then fade (complete → one step blank → more blanks → problem) across the session [REN05; SWE19]. Prefer conceptual,
  modular equations over compact computational formulas [REN05].
- **Prompts for generative processing** (generative activity d 0.71): embedded questions, predict-then-show, explain to
  a partner, self-explain a figure [MAY24; BAK18; RC05; BET05]. Asking students to *predict* a system's behavior gave
  the same benefit as an animation; the two did not add [BET05]. Diagram-centred slides elicit more self-explanation
  than text [RC05].
- **Animation only for change over time students cannot infer** from key frames; prefer a sequence of static frames
  plus a prediction question; animate causal steps in causal order (congruence) and pause between them [BET05].
- **Conversational, second-person wording** in headlines and speech ("your loop", "you read the margin here")
  (personalization d 1.00); no seductive asides [MAY05 ch13; MAY24].
- **Vary the rhythm:** board, slides, activities of different lengths; any fixed pattern becomes boring [FB05].

## 4. Boundary conditions that change the rules

| Situation | What changes | Source |
|---|---|---|
| Recap of material students already know | Bare figure, ask students to explain it; drop labels/explanations (they now hurt) | [KAL05; SWE05 ch10; AS05] |
| Simple, low-interactivity content | Layout effects vanish (d ≈ 0.28); don't over-engineer | [GIN06; LS05] |
| Second-language (L2) students, technical terms, no graphic on the slide | Short on-screen key words, or the term written next to the graphic, help; the redundancy harm disappears | [FM21; MAY05 ch11–12] |
| Students take notes or pace themselves | Redundancy harm disappears | [FM21] |
| Learner-paced, static, difficult text | Written text can beat speech (control of processing) | [SCH05] |
| Decks taught by other professors | The slide still carries only the assertion and evidence; what to say goes in the teacher guide and speaker notes, not on the slide | [ALL13; GAR09T] |
| Slides posted as study notes | AE slides + notes pages work as a handout; the full text lives in the guided notes | [ALL13 CE8; ALL06] |

## 5. Color

**What the research supports.**
1. **Color helps when it codes meaning.** Color as a signaling cue improves transfer; it is the one graphic cue with a
   reliable positive effect [SCH18]. Coloring matching elements in text and picture the same speeds integration and
   improves retention and transfer [OZC09 abstract; FM21 integrative signaling]. Color-coding circuit quantities was
   tested in circuit instruction [SCH18 Table 1: Reisslein et al. 2015].
2. **Color helps when it differentiates.** Making the relevant content visually distinct from the rest (one colored,
   the other not) raised retention and transfer; coloring *everything* did not [DS24]. A color code works when it stands
   out from its surroundings [KUH15].
3. **Pleasant, warm, saturated, well-designed color raises learning modestly** (retention d 0.39, transfer d 0.33) and
   motivation; *random* color does not [BRO18]. Colorfulness alone raises mood and intrinsic motivation, not learning
   [DS24].
4. **Warm code colors are remembered best:** red and yellow bindings are recalled best, green worst (red vs. green
   d 0.51); color does not change memory for the item itself [KUH15]. Warm colors also attract attention faster [KUH15].
5. **Seductive color is still a detail:** a screen "overflowing with multicolored words and images" is the textbook
   counter-example [MAY05 ch3; MAY21]; extra colors, gradients and decoration are chartjunk [RDB14; CF05].

So the user's intuition holds in this form: **color builds a visual link when the same color means the same thing
everywhere**, not when slides are simply colorful. White itself is not a rule.

**Rules.**
- **C1 — One concept color code per course or session, used everywhere:** each recurring quantity gets one
  color, the same on slides, board markers, notes and MATLAB figures (e.g., plant = blue, controller = vermilion,
  reference/setpoint = orange, disturbance/noise = reddish purple, gain-margin marks = one color, phase-margin marks
  another). State the code once (pretraining) and never reuse a code color for decoration [SCH18; DS24; KUH15; OZC09].
- **C2 — Keep the code small:** 3–5 colors; give the most important concept a warm color (vermilion/orange); keep
  everything else neutral grey/black so the code stands out [KUH15; DS24; RDB14 rule 6].
- **C3 — Never color alone:** pair each color with a line style, marker, shape or position, and label directly on the
  figure; ~8% of men are red–green colorblind (>10 in a room of 250) [OI08; CRA20]. Use the Okabe–Ito palette:
  orange 230,159,0; sky blue 86,180,233; bluish green 0,158,115; yellow 240,228,66; blue 0,114,178; vermilion 213,94,0;
  reddish purple 204,121,167; black [OI08]. On thin lines and small text use blue and vermilion/orange, not sky blue
  or yellow [OI08]. Never red and green at similar lightness [CRA20; OI08; ALL13].
- **C4 — Contrast first:** text ≥ 4.5:1 (≥ 3:1 for ≥ 18 pt or 14 pt bold), graphics ≥ 3:1 [WCAG]; dark on light or
  light on dark; mid-tone backgrounds fail; no red text on dark backgrounds [ALL13; OI08; WCAG].
- **C5 — Background:** any high-contrast plain or subtly tinted background is acceptable; Alley uses white for short talks
  (graphs from other programs blend in) and a darker background for long ones (softer), white when the projector is
  weak or the room bright, and white if students print [ALL13]. Avoid hot full-slide backgrounds (red, orange, yellow;
  Alley's anecdote: yellow agitated his class) and any decorated stock background (wastes up to 23% of the slide)
  [ALL13; ALL05]. Default: warm paper `#F7F5F0` (less glare than white; MATLAB slide PNGs exported on the same color).
  *Not read: claims that background color works as a memory context
  (Isarida & Isarida 2007) — do not build rules on it until read.*
- **C6 — Continuous data:** perceptually uniform, ordered colormaps (viridis, cividis, batlow), never rainbow/jet; always
  a color bar [CRA20].
- **C7 — Highlight, don't repaint:** in a figure, color only the curve or region the headline is about; everything else
  grey [RDB14 rule 6; DS24].

### 5b. The course brand: two color systems that never mix

A single muted identity color (navy-grey ink only) was judged "boring" by the user; the research agrees that pleasant,
saturated color raises motivation [BRO18; DS24] as long as it is not random. The deck therefore uses **two systems**:

| System | Meaning | Where it appears | Never |
|---|---|---|---|
| **Concept code** (C1–C3) | a quantity: plant, controller, reference/input, disturbance, comparison case | inside figures, equations, board, notes | as decoration, section marker or slide chrome |
| **Section colors** | where you are in the session (§1–§4) | divider background, section chip, headline, bold leads, table header, activity bar and info strip, map tile, conclusion tile, title-slide strip | inside figures |

- **Section colors:** one dark, saturated hue per section, chosen in hue ranges the code does not use, dark enough to be
  told apart from the code's mid-tone lines; ≥ 8:1 contrast with the background and with white. Ink for slides outside
  sections (title, warm-up, agenda, break, exit ticket, references, conclusion). The course's values live in `<Course>/Brand/<course>_brand.json`. Light surfaces use a 90% tint of the section color;
  boxes on dark slides a 7% tint (white text keeps contrast).
- This is the visual link the user wanted: the map tile and caption of each question carry its section color, and
  every slide of that section repeats it in the chip and headline [ALL13 CE8 mapping; KUH15 distinctive color codes].
- **Code colors with two shades:** a line shade (≥ 3:1 on the background) and a darker text shade (≥ 4.5:1) for labels
  written in that color. The template in `assets/brand/` starts from the Okabe–Ito colorblind-safe set (plant, controller, reference,
  disturbance, comparison); reading marks and measured points in ink; context in grey. Each code color keeps its line style and marker (solid–circle, dashed–square, dash-dot–triangle,
  dotted–diamond).
- **One brand folder per course** (`<Course>/Brand/`): `<course>_brand.json` (tokens: background, ink, code, sections,
  type, rules), `brand_colors.m` (MATLAB palette, `B = brand_colors(); B.plant.line`), `make_brand_sheet.m` and the brand
  sheet PNG/PDF. Templates: `assets/brand/`. Reference implementation (brand folder and a deck generator that applies it): `<teaching-folder>/README.md`.
- **Choosing a new course's palette:** propose 2–3 rendered options (divider + content slide + one figure) and let the user pick by eye; compute every contrast, never eyeball it.

## 6. Format defaults (where research and practice agree)

- Sans serif (Calibri/Arial class), bold in rooms > 20; no italics, underline or ALL CAPS [ALL05; ALL13].
- Sizes: headline 28 pt; body text 18–24 pt; reference listings 12–14 pt (author, year) [ALL13].
- **Figures on slides: one figure, two exports, same proportions.**
  - The slide PNG is the notes figure itself: same layout, same fonts, same line widths; only the background
    changes to the brand background. Never rescale fonts or lines inside a fixed-size figure for the slide copy, and
    never draw a separate slide version at a different box size: labels positioned in data units then collide, and
    the user rejected both attempts.
  - On-slide text size is controlled only by how wide the figure is placed: slide pt = MATLAB pt × placement width /
    figure width. a font-check script reports it (see the reference deck); treat it as a diagnostic for placement, never as
    a target that forces font sizes. Body-text rules (18–24 pt) apply to slide text, not to figure labels.
  - If a figure is too small to read: place it wider, or simplify it (fewer labels, fewer ticks) in the shared
    script so notes and slides change together; propose this to the user before redesigning figures.
  - Figure titles stay in the notes copy; on slides the headline carries the message [RDB14 rule 3] — only remove a
    title if the user agrees, because it changes the layout.
- Blank space between elements so the slide "breathes"; images arranged in reading order (left→right, top→bottom)
  [ALL13]. Logos only on the first and last slides, never top-left [ALL13]. No clip art; real photos or diagrams [ALL13].
- No decorative motif, background art or sounds [ALL05; ALL13; MAY05 ch12 coherence d 1.32].
- Credit every borrowed image or graph on the slide [ALL13].

## 7. Per-deck checklist (run before the draft review)

Adapted from Alley's critique sheet [ALL13 appendix] plus the evidence above.
- [ ] Every content slide has a ≤ 2-line sentence headline stating its assertion (or a question headline whose
      assertion is revealed after the activity).
- [ ] Every body is visual evidence matched to the knowledge structure; no bullet lists; lists ≤ 4.
- [ ] Labels sit on the figure; no legends or "see Figure"; no figure titles duplicating the headline.
- [ ] Text blocks ≤ 2 lines; < 20 projected words per minute (count words ÷ planned minutes).
- [ ] Complex figures are built in ≤ 4 steps; first frame already shows evidence; "Appear" only.
- [ ] Session map with ≤ 4 image-anchored sections; icons on section slides; transitions scripted in the guide.
- [ ] Components named before system behavior (pretraining); worked examples built step by step and faded.
- [ ] At least one generative prompt (predict, explain, compare) per 10–15 min; evidence-first slides for discovery.
- [ ] Color code stated once and used identically on slides, notes and figures; ≤ 5 code colors; never color alone;
      contrast ≥ 4.5:1 text / 3:1 graphics; no red/green pairs; no decoration.
- [ ] Section colors only on slide chrome (divider, chip, headline, bars, map/conclusion tiles), never inside figures;
      map tiles match their sections; brand tokens come from the course's `Brand/` file.
- [ ] Conclusion slide with the main assertions stays up during questions.
- [ ] Everything assessable that is only spoken is also in the guided notes.
- [ ] Topics students already master are shown bare (expertise reversal); L2 key terms appear next to the graphic.

## Tag key (full notes in the original papers (see `SOURCES.md`))

AIP13 Aippersbach, Alley & Garner 2013 · ALL05 Alley & Neeley 2005 · ALL06 Alley et al. 2006 · ALL13 Alley 2013 book
(`notes/alley2013/`) · AS05 Ayres & Sweller 2005 (Handbook ch. 8) · BAK18 Baker et al. 2018 · BET05 Betrancourt 2005
(ch. 18) · BRO18 Brom et al. 2018 · CF05 Clark & Feldon 2005 (ch. 6) · CRA20 Crameri et al. 2020 · DS24 Désiron &
Schneider 2024 · FB05 Felder & Brent 2005 · FM21 Fiorella & Mayer 2021 · FT05 Fletcher & Tobias 2005 (ch. 7) · GA13
Garner & Alley 2013 · GAR09A Garner et al. 2009 ASEE · GAR09T Garner et al. 2009 TechComm · GAR11 Garner et al. 2011 ·
GIN06 Ginns 2006 · KAL05 Kalyuga 2005 (ch. 21) · KM24 Kara-Mohamed 2024 · KUH15 Kuhbandner et al. 2015 · LS05 Low &
Sweller 2005 (ch. 9) · LS06 Levasseur & Sawyer 2006 · MAY05 Mayer 2005 Handbook chapters (ch3 CTML, ch11 essential,
ch12 extraneous, ch13 social cues) · MAY08 Mayer 2008 · MAY21 Mayer 2021 book (ch. 1–2 only) · MAY24 Mayer 2024 ·
MIN01 Mines 2001 · OI08 Okabe & Ito 2008 · OZC09 Özçelik et al. 2009 (abstract only) · RC05 Roy & Chi 2005 (ch. 17) ·
RDB14 Rougier et al. 2014 · REN05 Renkl 2005 (ch. 15) · RP05 Rouet & Potelle 2005 (ch. 19) · SCH05 Schnotz 2005 (ch. 4)
· SCH18 Schneider et al. 2018 · SHA05 Shapiro 2005 (ch. 20) · SWE05 Sweller 2005 (ch. 2, ch. 10) · SWE19 Sweller et al.
2019 · VMK05 van Merriënboer & Kester 2005 (ch. 5) · WCAG W3C WCAG 2.2 SC 1.4.3.
