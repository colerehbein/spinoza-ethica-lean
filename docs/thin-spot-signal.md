# Thin-spot signal — tested and FALSIFIED as a gap predictor

**Date**: 2026-12-12
**Status**: negative result, recorded so nobody re-runs the heuristic
**Reproduce**: `python3 scripts/thin_spot_analysis.py` (read-only; `--json` for machine output)

## The hypothesis

Reading Spinoza's compressed demonstratios, a natural conjecture: where the
proof is short ("*Patet ex axiomate 4*") the geometric form is doing less
work than it appears, and Spinoza knows it — so the scholium grows to carry
what the demonstratio didn't. On that conjecture, **scholium:proof ratio
would predict where mechanization gets hard.**

It was worth testing because the first case looked striking: 2p7's
demonstratio is 109 characters against a 1,758-character scholium (16:1),
and 2p7 is the proposition where the committed register failed to derive
the scholium's identity claim (kernel-witnessed by `pointwiseIdentityFails`,
`Models/ParallelismBench.lean`, GAP-39). 2p40 — the second-highest ratio at
14.7:1 — is likewise a proposition whose demonstratio is carried by a priced
§5 bridge (`hadequatSequuntur`, GAP-43). Two hits.

## The measurement

Parts I–III, 144 propositions with a `DEMONSTRATIO`:

| metric | value |
|---|---|
| demonstratios opening "*Patet*" | **10 of 144 (6.9%)** |
| mean scholium, *Patet* props | 1,054 chars |
| mean scholium, all others | 996 chars |
| corr(demonstratio length, scholium length) | **−0.005** |

Across the whole Ethics, proof length and scholium length are **uncorrelated**.
Spinoza does not systematically expand where he compresses. (Mean scholium is
marginally *higher* for *Patet* propositions, but on 10 observations against a
median scholium of 0 that difference carries no weight.)

The four *Patet* propositions with a substantial scholium:

| prop | demonstratio | scholium | ratio |
|---|---|---|---|
| II.7 | 109 | 1,758 | 16.1× |
| II.40 | 362 | 5,304 | 14.7× |
| III.47 | 114 | 1,472 | 12.9× |
| II.17 | 483 | 2,004 | 4.1× |

## The falsification

The decisive test is not whether the ratio flags 2p7 and 2p40 — it does —
but whether it flags the *other* deep gaps. Taking the 18 propositions with
heavy §5 pricing from `docs/gaps.md` (GAP-34/38/39/40/42/43/44 families) and
asking how many have below-median demonstratios (median = 468 chars):

**7 of 18.** Chance would be about 9 of 18. The heuristic is not merely weak;
it is anti-correlated with the thing it was supposed to predict.

The counter-examples are decisive on their own: 2p11 (803 chars, 186-char
scholium), 2p12 (540/97), 2p19 (1086/0), 2p22 (578/0), 2p23 (959/0), 2p38
(803/0), 2p39 (928/0) — every one of these is a priced gap in the register,
and every one has an ordinary-length proof and little or no scholium. The
worst-mechanizing stretch of Part II (the human-mind arc, GAP-40) is almost
invisible to this metric.

## What the ratio actually tracks

Scholium size tracks **polemic**, not thinness. The Ethics' longest scholia
are the showpieces where Spinoza is arguing with named opponents or
correcting a whole tradition:

- 3p59 (27,497 chars) — the complete catalogue of affects
- 2p49 (11,771) — the will, the intellect, and Buridan's ass
- 2p13 (9,436) — the mind–body union and the physical interlude
- 1p15 (7,251) — *"Sunt qui Deum instar hominis…"*, the anthropomorphists
- 3p2 (6,763) — *"quid corpus possit, nemo hucusque determinavit"*
- 1p33 (6,082) — the *"luce meridiana clarius"* passage on contingency

That is an **importance** signal, not a difficulty signal. 2p7 and 2p40 appear
on both lists because they are load-bearing showpieces — and load-bearing
showpieces are where a formalization is most likely to find a gap, for the
mundane reason that they carry the most content. The correlation with our gap
list is real but *indirect*, and the mechanism is "importance" rather than
"concealed weakness."

## Consequence for the project

1. **Do not use proof/scholium proportions to triage mechanization effort.**
   The metric was tested and failed; there is no cheap textual proxy for which
   propositions will price out badly.
2. The productive signal remains **the demonstratio's own citation chain** —
   which the register already tracks: a proposition prices badly when its
   *cited steps* are downstream, unstatable, or absent from the layer
   (GAP-34's idea/ideatum, GAP-18(b)'s attribute-indexed causation, GAP-30's
   essence-objects). That is what every gap entry in `docs/gaps.md` actually
   records, and it has predicted correctly every time.
3. **The stylistic observation survives independently of the failed
   prediction**: Spinoza's proofs are deadpan and his scholia are where the
   voice changes — where he mocks, shrugs, and argues. That is a fact about
   the text (the two longest Part I scholia are both attacks on
   anthropomorphism and libertarianism), and it is worth having on record
   separately from any claim about concealment.

## Honest note on method

I formed this hypothesis *while already knowing* which propositions had priced
out badly, then measured. That is textbook confirmation-bias exposure, and the
falsification test above is why it matters: the two hits looked like a finding
and were an artifact of salience. Recorded in full because the project's
standing rule is that kernel facts and interpretive readings get separate
sentences, and **tested hypotheses get their failures on the record too** —
the same discipline as the I1 correction (an overclaimed comparative, reworded
across four sites).
