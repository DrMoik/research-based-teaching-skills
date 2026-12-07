# Brand templates (class-planner)
Copy to `<Course>/Brand/`, rename the JSON, change the colors, run `make_brand_sheet.m` and look at the sheet.
- `course_brand_template.json`: tokens (background, identity ink, code colors with line/text shades and styles, section colors, type, rules).
- `brand_colors.m`: MATLAB palette (keep it in sync with the JSON).
- `make_brand_sheet.m`: draws the one-page brand sheet (16:9) with `print` (exportgraphics crops the frame).
Rules: `references/slide_design.md` §5–5b. Check every contrast with a script (WCAG relative luminance), not by eye.
