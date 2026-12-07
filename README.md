# Research-based teaching skills

A suite of skills (reusable instruction sets) that guide an AI assistant through the main tasks of planning and teaching an engineering course. Each skill turns findings from research on learning into explicit design rules that can be checked, so the materials it helps produce follow those findings by design. The instructor reviews and validates every output.

## Skills

| Skill | What it helps the instructor do | Research base |
|---|---|---|
| `course-planning` | Plan or redesign a course end to end: goals, schedule, alignment of activities and assessments | `course-planning/references/` |
| `syllabus-design` | Write a syllabus that is aligned with the learning objectives and checked against a rubric | `syllabus-design/references/` |
| `learning-objectives` | Write observable objectives, tag them by revised Bloom and Webb DOK levels, and map them to assessments | `learning-objectives/references/` |
| `class-planner` | Plan sessions in stages and build guided notes, assertion–evidence slides, teacher guides and activities | `class-planner/references/`, `class-planner/SOURCES.md` |
| `test-construction` | Build exams from an objective grid, following item-writing guidelines | `test-construction/references/` |
| `rubric-design` | Choose the rubric type for a task, then write criteria and performance levels | `rubric-design/references/` |
| `matlab-lab` | Build self-guided MATLAB/Simulink labs: instructions, tutorial, results, and a student script with its solution | `matlab-lab/SKILL.md` |
| `career-applications` | Find real, sourced professional applications of a course topic | `career-applications/SKILL.md` |

Each `references/` folder condenses the research behind the skill's rules and cites its sources. The papers themselves are not included in this repository; `class-planner/SOURCES.md` lists the full references for the slide-design and guided-notes rules.

## Writing style

The skills refer to a separate writing-style skill (`academic-writing`) for the prose they produce. It is not part of this repository; without it, the skills still work, using the assistant's default style.

## Your teaching folder

Paths in the skills are relative, so the suite works on any computer. Cross-references between skills (`../class-planner/...`) are relative to the skill's own folder. Your own course material lives in a folder you choose, written as `<teaching-folder>` in the skills. Its `README.md` holds your institution's conventions: course list, language, platform settings, accommodations office and branding. Tell the assistant where that folder is (for example, in your project instructions); each course gets its own subfolder (`<teaching-folder>/<COURSE>/`).

## Installation

Copy the skill folders into your assistant's skills directory (for Claude Code, `~/.claude/skills/`). Each skill is self-contained in its folder; `SKILL.md` describes when it is used and the steps it follows.
