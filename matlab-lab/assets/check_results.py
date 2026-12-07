"""Check that every line in the Results document's console boxes is printed, exactly, by the solution run.

Usage:  matlab -batch "<Lab>_Solution" > sol_out.txt
        python3 check_results.py sol_out.txt <Lab>_Results.tex [--env console]
Lines are compared after collapsing whitespace and undoing LaTeX escapes (\\%, \\_, \\^{}, \\textasciicircum).
Exit code 1 and a list of mismatches (with the closest run line) if any line was retyped or is stale.
"""
import re, sys, argparse
ap = argparse.ArgumentParser(); ap.add_argument('run'); ap.add_argument('tex'); ap.add_argument('--env', default='console')
a = ap.parse_args()
norm = lambda s: re.sub(r'\s+', ' ', s).strip()
run = [norm(l) for l in open(a.run, encoding='utf-8') if l.strip()]
tex = open(a.tex, encoding='utf-8').read()
bad = 0
for blk in re.findall(r'\\begin\{%s\}(.*?)\\end\{%s\}' % (a.env, a.env), tex, re.S):
    for raw in blk.split('\\\\'):
        l = norm(raw.replace('\\%', '%').replace('\\_', '_').replace('\\^{}', '^').replace('\\textasciicircum ', '^'))
        if l and l not in run:
            bad += 1
            key = l.split(':')[0]
            print('MISMATCH:', l, '\n   run has:', [r for r in run if r.startswith(key)][:2])
print('all console lines match the run' if not bad else f'{bad} mismatched line(s)')
sys.exit(1 if bad else 0)
