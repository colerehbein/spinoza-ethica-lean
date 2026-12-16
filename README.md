# Spinoza's *Ethica* in Lean 4

[![arXiv](https://img.shields.io/badge/arXiv-2605.02331-b31b1b.svg)](https://arxiv.org/abs/2605.02331)
[![DOI](https://zenodo.org/badge/1227587615.svg)](https://doi.org/10.5281/zenodo.20111520)

> **Status — complete: all 259 propositions of the *Ethica* are encoded and
> machine-checked across the five Parts** (Pars I 36/36 · Pars II 49/49 ·
> Pars III 59/59 · Pars IV 73/73 · Pars V 42/42). 621 theorems, zero `sorry`,
> zero `axiom` declarations: every theorem rests only on Lean's three standard
> logical axioms plus explicit, priced commitments. Of the 259 propositions
> (see `docs/coverage.md`): 8 propositions proved outright, 248
> encoded as labelled **PACKAGING** theorems whose demonstratio steps travel
> as named §5 hypotheses, 2 deferred (1p12, 1p13), 1 blocked on the counting
> framework (1p9). Counts are **generated, never hand-typed** — the live
> figures live in `docs/coverage.md` (registry rows, verified incipits,
> theorems covered), `docs/axiom-audit.md` (per-theorem axiom footprint) and
> `scripts/relation_inventory.py` (declared fields). Where a *demonstratio*
> leaps, the leap is a named, priced gap — see the honest-gaps ledger in
> `docs/gaps.md` and the working protocol in `docs/TRANSPARENCY.md`; the
> append-only decision log is `docs/DECISIONS.md`.
>
> Project lead: Yuki Nakamura.

## Coverage at a glance

| Pars | Propositions | Status |
|---|---|---|
| I (*De Deo*) | 36 / 36 | complete (8 proved outright, 1 blocked on counting, 2 deferred) |
| II (*De natura et origine mentis*) | 49 / 49 | complete |
| III (*De origine et natura affectuum*) | 59 / 59 | complete (incl. affect definitions I–XLVIII + general definition) |
| IV (*De servitute humana*) | 73 / 73 | complete (incl. the Appendix, rowed deferred as `4app`) |
| V (*De potentia intellectus*) | 42 / 42 | complete (closing scholium rowed deferred as `5p42n`) |

Live counts (generated): **621 theorems · 1339 registry rows · 1984 verified
Latin incipits · 20 definitions · 44 axiom fields · 428 declared fields · 0
relation-inventory holes**. The corpus is at `main`; CI runs `lake build`, the
sorry-grep gate, `scripts/axiom_audit.sh --check` and
`python3 scripts/gen_coverage.py --check`.

## What this is

A formal-verification port of Baruch Spinoza's *Ethica Ordine
Geometrico Demonstrata* (1677) into the Lean 4 theorem prover.

Spinoza wrote the *Ethica* "more geometrico" — in the form of
Euclid's *Elements*, with definitions, axioms, propositions, and
demonstrations. He intended his metaphysics to be checked the way
a geometer checks a construction. This repository executes that
intention against a modern dependent-type-theory kernel.

## M1 status (gate)

**The M1 gate PASSED 2026-12-10.** The project owner reviewed the
gate package and ruled on all eight pending decisions (D1–D8) —
approved as written:

- **D1 — ADOPTED**: P11 Path A (causa-sui direct); the conditional
  form is the M1 standing result.
- **D2 — DEFERRED to M2**: P11 Path B (plenitude/existential
  promotion), a live philosophical question with Bennett's
  objection on the table.
- **D3 — REJECTED**: P11 Path C (power-based; collapses onto
  Path A).
- **D4 — REJECTED for M1**: P11 Path D (a posteriori; blocked on
  GAP-34, Pars II).
- **D5 — DEFERRED to M2**: the GAP-8a counting framework — the
  cardinality resolution path is deferred, not closed.
- **D6 — ADOPTED**: execute the A31 promotion (`hcover`, §6(a)–(d))
  at M2 start.
- **D7 — KEEP**: the A37 antecedent-priced form; no proof rewrites.
- **D8 — KEEP**: A33/A34/A38–A41 stay §5 hypotheses; no triggers
  fired.

The full record: the append-only decision log **`docs/DECISIONS.md`**
(eight rulings + the locked design decisions) and the standing
protocol **`docs/TRANSPARENCY.md`** (how every future milestone
works: priced commitments, no silent promotions, generated docs,
honest labelling). The ruling annotations and unchanged analysis:
`docs/m1-gate-pending-decisions.md`.

Standing facts from the gate review (counts superseded — see `docs/coverage.md`):

- **36 / 36 Pars I propositions encoded** (9 proved outright, 24
  partial with priced gaps, 2 deferred to Pars II vocabulary,
  1 blocked on a counting framework). The M1-era tallies below are
  historical; the live figures are in `docs/coverage.md`.
- All four CI gates green: `lake build`; the sorry-grep gate;
  `bash scripts/axiom_audit.sh --check`;
  `python3 scripts/gen_coverage.py --check`.
- The one great open door is unconditional Proposition XI
  (*Deus necessario existit*): the conditional is proved (D1, the
  standing result), the existential is D2's open question for M2.
- The human-readable gate package for the project owner:
  **`docs/m1-review-package.md`** (executive summary, the
  numbers, the gap ledger in plain language, the P11 story,
  a walkthrough of Prop. XV's proof, M2 options).

## Texts

Public-domain sources only:

- *Latin*: Spinoza, *Ethica*, from the cltk public-domain corpus.
- *English*: R. H. M. Elwes 1883 translation, via Project
  Gutenberg / en.wikisource.

The Curley 1985 Princeton translation is consulted as
interpretive cross-check; no Curley text is reproduced in source
or comments.

## Organisation

```
Ethica.lean                                -- Top-level umbrella (imports every module)
Ethica/
├── Pars1/  Definitions · Axioms · Causation · Propositions{,2..7} · AttributeCollapse · Ontology2 · ModalForm
│           Models/: SingleSubstance · TwoSubstance · MultiWorld · Counterexamples · ExpressionWitness · AttributeCycle
├── Pars2/  Definitions-in-Ontology · Postulata · Composition · Individuation · Propositions
│           Models/: HubUnit · PostulateWitness · ReferturWitness · ParallelismBench · IndividuationWitness · GapFillWitness · CloseWitness
├── Pars3/  Definitions · Propositions
│           Models/: Witness · AffectusWitness · AversioWitness · ExpressionWitness · ImitatioWitness · UltimaWitness
├── Pars4/  Definitions · Propositions
│           Models/: Witness
└── Pars5/  Definitions (Pars5World + Pars5Axioms) · Propositions
            Models/: Witness
texts/
├── ethica1_la.txt … ethica5_la.txt       -- Latin per Pars
└── en_part1_elwes.txt … en_part5_elwes.txt   -- Elwes EN per Pars
docs/
├── gaps.md                               -- GAP-N catalogue (the honest-gaps ledger)
├── coverage.md                           -- Per-row status (generated)
├── axiom-audit.md                        -- Per-theorem axiom footprint (generated)
├── relation-inventory.md                 -- Field vocabulary inventory (generated)
├── auxiliary_axioms.md                   -- Section I/II/III register
├── DECISIONS.md                          -- Append-only project decision log
└── TRANSPARENCY.md                       -- Standing "how we work" protocol
papers/
└── cluster_a_irreducibility/             -- Bennett–Della Rocca paper
```

## Build

Lean 4.13.0 is pinned in `lean-toolchain`. No Mathlib dependency.

```bash
brew install elan-init
cd spinoza-ethica-lean
lake build
```

## Methodology summary

### Three layers

The base layer is classical first-order with primitive predicates
over a `Thing` universe. The modal layer adds S5 with `□` for
"necessary by virtue of essence" and re-derives the same
propositions through Kripke-frame machinery. A categorical layer
(topos / monoidal-closed-category formulation) is planned.

### Section sub-categorisation of auxiliary axioms

Beyond Spinoza's stated A1–A7, the Pars I formalisation requires
auxiliary axioms grouped into three sections:

- **Section I** — definitional bridges making explicit the
  ontological/conceptual co-extensions Spinoza uses without
  comment.
- **Section II** — substantive promotions of stated content into
  forms the kernel can use (e.g. excluded middle on `inItself`,
  bridges between `Cause` and `intelligibleThrough`).
- **Section III** — metaphysical commitments needed to fill gaps
  in Spinoza's *demonstrationes*, partitioned further into base
  axioms (§III.A), demote candidates (§III.B), and modal-layer
  promotions (§III.C).

The sub-categorisation makes commitment cost visible to readers
and supports the demote-experiment methodology described next.

### Demote experiments

For each Section III axiom A, the formalisation can be queried:
*does some weaker commitment Σ derive A from the base layer?*
The procedure declares Σ as a typeclass extending `EthicaWorld`,
attempts a direct proof of A from Σ-augmented base, and on
failure constructs a counter-model in `Models/Counterexamples.lean`
falsifying A while satisfying all of `EthicaWorld + Σ`. The
non-derivation argument runs at kernel level: any Lean derivation
of A from Σ would specialise to the model, contradicting the
constructed falsification.

Outcome patterns observed across Pars I's four demotable Section
III axioms (A12, A13, A14, A15):

| Axiom | Demote Σ | Outcome |
|-------|----------|---------|
| A12 | `PSRSubstance` | Partial reduction; full irreducible |
| A13 | `PSRSelfCause` modulo bridge A18 | Equal-strength translation |
| A14 | `PSREssencePerception` | Trivial redescription |
| A15 | `PSRPlenitude` (plenitude + uniqueness) | Decomposition only |

Universality clauses (A12, A15) resist Della-Rocca-flavoured
PSR-driven reduction; existence clauses (A13, A14) translate at
equal strength. The structural distinction is not made explicit
by the prose commentary on Spinoza and is the subject of the
companion paper.

### Gap policy

Each `sorry` carries a `-- GAP-N` comment and an entry in
[`docs/gaps.md`](docs/gaps.md) recording the philosophical reason
and resolution path. Discharge happens in a dedicated commit that
updates `gaps.md` in the same change. Silent `sorry` is forbidden.

## Companion paper

The `papers/cluster_a_irreducibility/` directory contains a
research paper situating the formalisation in the
Bennett–Della-Rocca debate over Spinoza's Proposition V. The
paper provides the first machine-checked evidence in the debate,
encoding Bennett's reading of Spinoza's stated axioms as a
typeclass and Della-Rocca's substantive PSR as an extension class,
and establishing kernel-level non-derivability through
counter-models for A12 and A15.

## License

Code: MIT. Public-domain texts retain their PD status.

## Citation

**Paper** (arXiv:2605.02331):

```
Nakamura, Y. (2026). Bennett's Conjecture in Lean 4:
Counter-Models for the PSR-Reducibility of Spinoza's
Propositions V and XIV. arXiv:2605.02331.
https://arxiv.org/abs/2605.02331
```

**Software** (Zenodo, this repository):

```
Nakamura, Y. (2026). spinoza-ethica-lean (v1.0.0) [Software].
Zenodo. https://doi.org/10.5281/zenodo.20111521
```

**ORCID**: [0009-0001-7174-6737](https://orcid.org/0009-0001-7174-6737)
