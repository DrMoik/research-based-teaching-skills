---
name: career-applications
description: Find real, sourced professional applications of a course topic - who uses it at work (role, company or sector, preferably in the students' region), the task where it appears, real numbers from a real system, and a failure case - from public job postings, public LinkedIn posts, O*NET occupation tasks, vendor application notes and customer case studies, engineering blogs, and accident/recall reports. Never invents an example; never logs in to or crawls LinkedIn. Use when the user asks "where is X used in industry/professional life", "why do students need this", for a hook, motivation, real-world example or career link for a session or course; class-planner, course-planning and syllabus-design call it whenever they need the professional relevance of a topic.
argument-hint: "[topic and course, e.g. 'root locus' or 'FFT']"
metadata:
  author: Miguel Ángel Gálvez Zúñiga
  version: "0.2.0"
---

# Career Applications

Part of the teaching suite. **class-planner** uses the result for the session hook, the worked example's numbers and the
closing "where you'll use this" box; **course-planning** and **syllabus-design** use it for the course description, goals
and project themes. Why it matters: real-world contexts and practicing professionals raise interest and transfer
(`class-planner/references/motivation.md`, `theory.md`). Writing from memory produces generic textbook examples
("cruise control", "car suspension"); this skill exists to replace them with sourced, specific ones.

## Rules

- **Every application has a source link** that was opened (WebFetch) and says what is claimed. No source → it does not go
  in the card. If nothing specific turns up, say so; never fill the gap from memory.
- **LinkedIn without scraping**: use public posts and job ads found through web search, or links the user pastes. Never log
  in, crawl feeds or profiles, or collect personal data. Name the company, lab or product, not the person who posted
  (unless they are a published case-study author).
- **Posts are promotional**: a post can supply the application and a video or picture for the hook; numbers used in the
  example need a second source (datasheet, application note, paper) when one exists, and the card marks unverified ones.
- **Specific beats famous**: a role + company + task ("Controls engineer at a local appliance plant tunes the PID of
  the dryer drum motor") beats "used in aerospace".
- Prefer applications students can reach: industry in the students' region first (region, sectors and job boards in
  `<teaching-folder>/README.md`), then global companies with plants there, then any.

## Workflow

1. **Pin the topic**: the session or unit LO and the concept in plain words (e.g. "steady-state error and system type").
   Check the course's bank first (step 5); reuse what is there.
2. **Search** (load `WebSearch`/`WebFetch` with ToolSearch; send searches in parallel), one or two queries per source:

   | Source | Query pattern | Gives |
   |---|---|---|
   | Job postings (regional job boards, company career pages, LinkedIn public results) | `"<concept>" engineer job <region>`, `"<concept>" engineer job <sector>` | Roles and companies that ask for it; requirement wording |
   | LinkedIn posts (public) and links the user pastes | `site:linkedin.com/posts "<concept>" <robot/industry>`, `site:linkedin.com/pulse <concept> application` | New, recent applications (strong for robotics, automation, AI); demo videos |
| O*NET (onetonline.org) | `<occupation> tasks site:onetonline.org` | What the job does day to day |
   | Vendor application notes, customer case studies | `<concept> application note site:ti.com / maxongroup.com / siemens.com / mathworks.com/company/user_stories` | A real system with real numbers |
   | Engineering blogs, trade press (IEEE Spectrum, Control Engineering, Automation World) | `<concept> case study <industry>` | Story, context, pictures |
   | Failures (NTSB, CSB, recalls, post-mortems) | `<concept> failure investigation report` | "This went wrong because…" hook |

3. **Shortlist 2-4 applications and let the user choose** (one line each + source + your recommendation). Chat about them;
   the user may add a post or contact of their own. Only the user's picks are marked *selected* in the card.
   Shortlist criteria: (a) the session's math can carry with the source's numbers, (b) students recognize or
   could work on, (c) span different sectors. Keep one failure case if available.
4. **Write the card** (Spanish or English, matching the course):

   ```
   ## <Topic> (<course>, <session/unit>)
   | Role · company/sector | Task where the topic is used | Numbers for the example | Source |
   |---|---|---|---|
   Hook candidate: <one sentence question built on the best application>
   Failure case: <one line + source>  (or "none found")
   Job-posting wording: "<requirement quoted from a posting>" — <source>
   Searched, nothing specific: <sources that gave nothing, so the next search skips them>
   ```

5. **Save to the course bank**: append the card to `<teaching-folder>/<COURSE>/Applications.md`
   (create it if missing, one section per topic, newest first) with the search date. The caller then uses the card; this
   skill does not write session materials.
