"""Build the student script and the instructor solution of a MATLAB lab from ONE source file.

Markers in the source (.m):
  «answer»                     student: ___        solution: answer
  %@sol <code>                 student: (dropped)  solution: <code>          (checks, exports, extra prints)
  %@sol-begin ... %@sol-end    block only in the solution (also accepts %@sol-ini / %@sol-fin)
  %@support-begin ... %@support-end
                               support functions: each one is written to its own .m file next to the scripts
                               (also accepts %@apoyo-ini / %@apoyo-fin)
The solution gets bw_print.m appended (black-and-white-safe figures, class-planner asset).

Usage:  python3 build_lab.py SOURCE.m --student Lab_X.m --solution Lab_X_Solution.m [--outdir DIR]
        [--title-tag "SOLUTION · "]
Checks: no marker survives in the student script; prints the number of blanks.
"""
import argparse, re
from pathlib import Path

ap = argparse.ArgumentParser()
ap.add_argument('source'); ap.add_argument('--student', required=True); ap.add_argument('--solution', required=True)
ap.add_argument('--outdir', default=None); ap.add_argument('--title-tag', default='SOLUTION · ')
a = ap.parse_args()
src = Path(a.source); out = Path(a.outdir) if a.outdir else src.parent
text = src.read_text(encoding='utf-8')
bw = (Path(__file__).resolve().parents[2] / 'class-planner/assets/bw_print.m').read_text(encoding='utf-8')

BEGIN_SOL, END_SOL = {'%@sol-begin', '%@sol-ini'}, {'%@sol-end', '%@sol-fin'}
BEGIN_SUP, END_SUP = {'%@support-begin', '%@apoyo-ini'}, {'%@support-end', '%@apoyo-fin'}


def fill(line, sol):
    """Replace «answer» markers; keep a trailing % comment in the column it had in the source."""
    if '«' not in line:
        return line
    m = re.match(r'^(.*»[^%\n]*?)(\s+)(%.*)$', line)      # code (up to after the last marker), gap, comment
    new = re.sub(r'«(.*?)»', r'\1' if sol else '___', m.group(1) if m else line)
    if not m:
        return new
    col = len(m.group(1)) + len(m.group(2))
    return new + ' ' * max(2, col - len(new)) + m.group(3)


def build(sol):
    lines, in_sol, in_sup = [], False, False
    for line in text.splitlines():
        s = line.strip()
        if s in BEGIN_SUP | END_SUP:
            in_sup = s in BEGIN_SUP; continue
        if in_sup:
            continue
        if s in BEGIN_SOL | END_SOL:
            in_sol = s in BEGIN_SOL; continue
        if in_sol and not sol:
            continue
        if s.startswith('%@sol'):
            if sol:
                lines.append(re.sub(r'%@sol ?', '', line, count=1))
            continue
        lines.append(fill(line, sol))
    body = re.sub(r'\n{3,}', '\n\n', '\n'.join(lines) + '\n')
    if sol:
        body = re.sub(r'^%% ', '%% ' + a.title_tag, body, count=1)
        body += '\n' + bw
    return body


# support functions, one file each (so a cell with ___ never stops them from loading)
m = re.search(r'%@(?:support-begin|apoyo-ini)\n(.*?)%@(?:support-end|apoyo-fin)', text, re.S)
if m:
    for f in re.split(r'\n\s*\n(?=function )', m.group(1).strip()):
        name = re.match(r'function .*?(\w+)\(', f).group(1)
        (out / f'{name}.m').write_text(f.strip() + '\n', encoding='utf-8')
        print('support:', name + '.m')

student, solution = build(False), build(True)
assert '«' not in student and '%@' not in student, 'a marker survived in the student script'
(out / a.student).write_text(student, encoding='utf-8')
(out / a.solution).write_text(solution, encoding='utf-8')
print(f'{a.student}: {student.count("___")} blanks;  {a.solution}: written')
