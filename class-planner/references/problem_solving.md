# Structured problem solving: the McMaster strategy (load only when needed)

Source: Felder & Brent (2016), ch. 9, §9.3–9.4 and appendix (Woods, 1985–2000, after Pólya, 1945). Summary:

**This is a special case, not a default.** Load this file only when a problem, activity, homework, lab question,
exam item or project is **complex and open-ended** (Bloom 4–6: analyze, evaluate, create; no obvious method;
several acceptable answers), or when the user asks for McMaster, Pólya, structured problem solving or PBL.
Routine problems ("evaluate this integral", "find the poles") get no scaffold: students solve and check.

## 1. The five steps and what students hand in

| Step | Students produce |
|---|---|
| **Define** | Knowns, unknowns, constraints, deliverables; a sketch or diagram (free-body, circuit, block diagram, flowchart). |
| **Explore** | The problem's classification (governing principle; transient or steady; linear or not; lumped or distributed; one answer or many) and the candidate approaches. |
| **Plan** | Ordered steps, **with how each step will be checked**. |
| **Implement** | The plan carried out. Going back to Define/Explore/Plan when something breaks is expected, not a failure. |
| **Reflect** | Answers to the five reflection questions below. |

The steps are not linear in practice; solvers jump between them. Their value is avoiding the false starts that come
from jumping straight to a solution.

**Reflection questions** (F&B Table 9.3-1):
1. Does the solution meet every condition and constraint and include every deliverable?
2. Do the numbers make physical sense?
3. Do the derived functions behave correctly at the limits (t = 0, t → ∞, zero input)? What other evidence of
   validity can I give?
4. Might a better solution exist? How would I look for it?
5. What did I learn from this problem?

Questions 2–3 build the checking habit (novices trust whatever MATLAB or the calculator gives). Question 5 moves
students from calculation to metacognition.

## 2. Teaching it

- Students have rarely written a problem definition or an exploration. **Model Define and Explore thinking aloud in
  class** before assigning them, then practise in class before homework.
- Give practice and feedback mainly on **Explore** and **Reflect**; those carry the metacognition.
- Say why: classifying and checking is what experts do, and novices should start early.
- Never require the full scaffold on every problem; that is "serious overkill" (F&B).

## 3. Turning a routine problem into a McMaster problem

Keep the "Given…, find…" problem as part (a) and add:
- **(b) Critical thinking (Bloom 5):** "The measured value differs from your prediction. Give three likely
  explanations, ranked by likelihood, with your reasoning."
- **(c) Creative thinking (Bloom 6):** "Prediction and measurement agree. Brainstorm up to N ways the system could
  still fail."
- Optional reflection prompt: "Propose a better solution than the one given."

Model answers are *one* acceptable solution, not "The Correct Solution"; grade (b) and (c) on reasoning, not on
matching a list.

## 4. Templates

- **Student worksheet:** one box per step with its prompt (the "Students produce" column), plus the five reflection
  questions at the end.
- **Rubric (only for McMaster activities):** criteria follow the steps. Build it with **rubric-design**, which
  proposes either five rows (one per step) or three merged rows (Define + Explore / Plan + Implement / Reflect), equal
  weights, and the user picks.

## 5. Problem-based learning (PBL)

A whole module built on such problems: teams, days to a semester, literature search, experiments, design or
programming; students hypothesize, test, find what information they need and iterate; the instructor guides and
gives feedback. Strong evidence for retention and problem-solving skills (Prince & Felder, 2006; Strobel & van
Barneveld, 2009). First-timers find it intimidating and ratings may drop before they rebound. Adopt in order:
active learning → cooperative learning → PBL. Resources: Duch et al. (2001), Marra et al. (2014), University of
Delaware PBL Clearinghouse.

## 6. Example (F&B ch. 9): waste treatment

Toxic S at 0.425 g/L must be below 0.01 g/L in the river. Proposal: batch tanks with catalyst B, discharge at
0.005 g/L.
- **(a)** Time to reach 0.005 g/L in a perfectly mixed tank. *Explore:* mass balance on S, transient, spatially
  uniform → ODE. *Plan:* derive dC/dt, solve, check the initial condition and differentiate back, solve for t.
- **(b)** The plant test is slower than predicted. Ranked: (1) the lab rate came from ideal conditions, while the
  real waste has interfering species and poor control; (2) other species disturb the analytical method;
  (3) calibration, sampling or conversion error.
- **(c)** Ways it could still fail: variable waste stream, catalyst deactivation, imperfect mixing, toxic
  decomposition products, a catalyst more hazardous than S, corrosion and leaks, operator or controller error,
  sabotage, faulty sensor, higher production, accidents, earthquake, flood, a stricter limit.
- **Reflect:** a better solution (a real reactor, a better catalyst, separating and selling S, removing S inside the
  process). Lessons: test a published correlation under your own conditions before designing on it; find how your
  first design can fail.
