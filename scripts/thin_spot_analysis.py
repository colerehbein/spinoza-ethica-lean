#!/usr/bin/env python3
"""Measure Spinoza's proof/scholium proportions across Parts I-III.

Purpose: test the hypothesis that the propositions whose demonstratio is
compressed ("Patet ...") carry disproportionately long scholia — i.e. that
the text itself signals where the geometric form is doing less work than it
appears to.

Reproducible, read-only: reads texts/ethica{1,2,3}_la.txt, prints a table.
No writes, no network. Exits 0 always (it is an analysis, not a gate).

Usage:  python3 scripts/thin_spot_analysis.py [--json]
"""
import json
import re
import statistics
import sys
from pathlib import Path

TEXTS = Path(__file__).resolve().parent.parent / "texts"
PARTS = {"I": "ethica1_la.txt", "II": "ethica2_la.txt", "III": "ethica3_la.txt"}
ROMAN = {"I": 1, "V": 5, "X": 10, "L": 50, "C": 100}


def roman_to_int(s: str) -> int:
    total, prev = 0, 0
    for ch in reversed(s):
        v = ROMAN[ch]
        total += -v if v < prev else v
        prev = max(prev, v)
    return total


def parse_part(path: Path):
    """Yield {num, demo, schol, patet, demo_head, schol_head} per proposition."""
    txt = path.read_text(encoding="utf-8", errors="ignore")
    marks = list(re.finditer(r"PROPOSITIO\s+([IVXLC]+)\s*:", txt))
    for i, m in enumerate(marks):
        start = m.end()
        stop = marks[i + 1].start() if i + 1 < len(marks) else len(txt)
        body = txt[start:stop]
        d = body.find("DEMONSTRATIO")
        if d < 0:
            continue
        demo = body[d + len("DEMONSTRATIO"):]
        cut = len(demo)
        for mk in ("SCHOLIUM", "COROLLARIUM"):
            k = demo.find(mk)
            if k > 0:
                cut = min(cut, k)
        demo = demo[:cut].strip()
        s = body.find("SCHOLIUM")
        schol = body[s + len("SCHOLIUM"):].strip() if s >= 0 else ""
        clean = re.sub(r"^[^A-Za-zÆæ]+", "", demo)
        yield {
            "num": roman_to_int(m.group(1)),
            "demo": len(demo),
            "schol": len(schol),
            "patet": clean.lower().startswith("patet"),
            "demo_head": clean[:100].replace("\n", " "),
            "schol_head": re.sub(r"^[^A-Za-zÆæ]+", "", schol)[:100].replace("\n", " "),
        }


def main() -> int:
    rows = []
    for part, fname in PARTS.items():
        for r in parse_part(TEXTS / fname):
            r["part"] = part
            rows.append(r)

    patet = [r for r in rows if r["patet"]]
    other = [r for r in rows if not r["patet"]]

    def corr(a, b):
        if len(a) < 2:
            return 0.0
        ma, mb = statistics.mean(a), statistics.mean(b)
        num = sum((x - ma) * (y - mb) for x, y in zip(a, b))
        den = (sum((x - ma) ** 2 for x in a) * sum((y - mb) ** 2 for y in b)) ** 0.5
        return num / den if den else 0.0

    summary = {
        "propositions": len(rows),
        "patet_count": len(patet),
        "patet_pct": round(100 * len(patet) / len(rows), 1),
        "mean_schol_patet": round(statistics.mean([r["schol"] for r in patet]), 0),
        "mean_schol_other": round(statistics.mean([r["schol"] for r in other]), 0),
        "median_schol_patet": statistics.median([r["schol"] for r in patet]),
        "median_schol_other": statistics.median([r["schol"] for r in other]),
        "corr_demo_schol": round(
            corr([r["demo"] for r in rows], [r["schol"] for r in rows]), 3
        ),
        "patet_ratios": [
            {
                "prop": f"{r['part']}.{r['num']}",
                "demo": r["demo"],
                "schol": r["schol"],
                "ratio": round(r["schol"] / r["demo"], 1) if r["demo"] else None,
                "demo_head": r["demo_head"],
            }
            for r in sorted(patet, key=lambda x: -(x["schol"] / max(x["demo"], 1)))
        ],
        "longest_scholia": [
            {
                "prop": f"{r['part']}.{r['num']}",
                "demo": r["demo"],
                "schol": r["schol"],
                "schol_head": r["schol_head"],
            }
            for r in sorted(rows, key=lambda x: -x["schol"])[:8]
        ],
    }

    if "--json" in sys.argv:
        print(json.dumps(summary, indent=2))
        return 0

    print(f"propositions parsed (Parts I-III): {summary['propositions']}")
    print(f"demonstratio opens 'Patet': {summary['patet_count']} "
          f"({summary['patet_pct']}%)")
    print()
    print("--- scholium size, patet vs other ---")
    print(f"  mean   patet {summary['mean_schol_patet']:>7.0f}   "
          f"other {summary['mean_schol_other']:>7.0f}")
    print(f"  median patet {summary['median_schol_patet']:>7.0f}   "
          f"median other {summary['median_schol_other']:>7.0f}")
    print(f"  corr(demonstratio, scholium) over all props: "
          f"{summary['corr_demo_schol']:+.3f}")
    print()
    print("--- the 'Patet' propositions, by scholium:proof ratio ---")
    for r in summary["patet_ratios"]:
        if r["schol"]:
            print(f"  {r['prop']:>6}  demo={r['demo']:>5}  schol={r['schol']:>6}"
                  f"  ratio={r['ratio']:>5}x  | {r['demo_head'][:52]}")
    print()
    print("--- longest scholia in the Ethics ---")
    for r in summary["longest_scholia"]:
        print(f"  {r['prop']:>6}  demo={r['demo']:>5}  schol={r['schol']:>6}"
              f"  | {r['schol_head'][:60]}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
