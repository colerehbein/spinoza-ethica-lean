# DECISIONS — Project Decision Log — Spinoza's *Ethica*, Pars I in Lean 4

> **Append-only.** Rulings are never silently revised: when a
> decision is superseded, a *new* entry is added and the old entry is
> kept, marked `superseded by D-NNN` in its Ruling column. Every
> owner ruling and every major technical commitment lands here,
> once, with the date, who decided it, a one-line rationale, and a
> link to where the full analysis lives. Nothing here is committed
> into Lean without the pricing discipline of `docs/TRANSPARENCY.md`.

---

## Seed block 1 — the locked design decisions (project plan §1, D1–D7)

Adopted at project inception by the engine team; recorded here at
log creation (2026-12-10) so the log is complete from day one. The
original plan document lives outside the repository; these entries
are the in-repo record of origin.

| id | date | decided-by | decision | ruling | rationale (one line) | analysis |
|----|------|------------|----------|--------|----------------------|----------|
| PLAN-D1 | 2026-12-10 | engine-team | Fork, don't restart — build the formalisation on the existing machine-checked development | adopted | preserves prior kernel-verified results and their audit trail | project plan §1 |
| PLAN-D2 | 2026-12-10 | engine-team | No Mathlib — Lean 4.13.0 pinned in `lean-toolchain`, stdlib-only | adopted | keeps the dependency surface auditable and the kernel environment exactly reproducible | `lean-toolchain`, README (Build) |
| PLAN-D3 | 2026-12-10 | engine-team | Gap policy — no silent `sorry`: every `sorry` carries a `GAP-N` comment and an entry in `docs/gaps.md`; discharge is a dedicated commit | adopted | a suppressed premise must be visible at the point of use and priced in prose, never hidden | `docs/gaps.md` (Closure protocol) |
| PLAN-D4 | 2026-12-10 | engine-team | Axiom-audit whitelist — every theorem may depend only on `{propext, Classical.choice, Quot.sound}` plus explicit statement hypotheses; enforced by `scripts/axiom_audit.sh` as a CI gate | adopted | the three whitelisted axioms are features of any classical logic, not Spinozistic commitments; nothing else is kernel-trusted | `docs/axiom-audit.md` (header) |
| PLAN-D5 | 2026-12-10 | engine-team | Registry-driven docs — `docs/coverage.md` is generated from `texts/registry.json` by `scripts/gen_coverage.py` and never hand-edited | adopted | one source of truth for per-proposition status, with citation audit enforced by a CI gate | `scripts/gen_coverage.py` (docstring) |
| PLAN-D6 | 2026-12-10 | engine-team | PD-sources-only — public-domain Latin (cltk corpus) + Elwes 1883 (Project Gutenberg / Wikisource) as the only quoted sources; Curley 1985 and Bennett 1984 are consulted, never reproduced | adopted | copyright hygiene and citation verifiability against PD texts | README (Texts) |
| PLAN-D7 | 2026-12-10 | engine-team | Layering policy — base layer canonical, modal layer selective; the categorical layer is out of scope | adopted | the base layer carries the text's own vocabulary; modal re-derivation only where it earns its keep; categorical machinery would add cost with no Spinoza-textual payoff | README (Methodology summary) |

---

## Seed block 2 — the M1 gate rulings (D1–D8, project owner, 2026-12-10)

All eight recommendations of `docs/m1-gate-pending-decisions.md`
approved as written. Full analysis and per-row pricing live in that
file, which is kept unchanged as the decision record.

| id | date | decided-by | decision | ruling | rationale (one line) | analysis |
|----|------|------------|----------|--------|----------------------|----------|
| D1 | 2026-12-10 | owner | P11 Path A — causa-sui / a priori direct | **ADOPTED** — the conditional form (`prop_11_conditional`) is the M1 standing result; no new commitment | the conditional is fully mechanised; the path cannot deliver the existential, and A13 has already priced the ontological-argument cost | `docs/m1-gate-pending-decisions.md` (D1 row) |
| D2 | 2026-12-10 | owner | P11 Path B — reductio via PSR (plenitude route to the existential) | **DEFERRED to M2** — live philosophical question for M2 discussion, Bennett's objection on the table; NOT decided | A42 alone is benign, but A25 plenitude flips the interpretation profile from Bennett-line to Della-Rocca-line | `docs/m1-gate-pending-decisions.md` (D2 row) |
| D3 | 2026-12-10 | owner | P11 Path C — power-based ("more attributes → more power → necessarily exists") | **REJECTED** as a separate path | it collapses onto Path A (`PotentiaDei`'s causa-sui half *is* `involvesExistence`); its cardinality content routes to D5 | `docs/m1-gate-pending-decisions.md` (D3 row) |
| D4 | 2026-12-10 | owner | P11 Path D — a posteriori in the scholium ("God cannot be conceived as not existing") | **REJECTED for M1** | blocked on GAP-34 idea/ideatum machinery; 0% formal at any existing layer; Pars II question | `docs/m1-gate-pending-decisions.md` (D4 row) |
| D5 | 2026-12-10 | owner | GAP-8a counting framework (1p9, GAP-18, GAP-26 family) | **DEFERRED to M2** — the cardinality resolution path is deferred, not closed | Lean 4.13 core has no cardinality machinery (probe-verified); the real price is a fresh Section III axiom per proposition, exactly where Spinoza's text most exceeds his axioms | `docs/m1-gate-pending-decisions.md` (D5 row); `docs/gaps.md` (counting-framework family) |
| D6 | 2026-12-10 | owner | A31 promotion (GAP-24 `hcover`; trigger fired at row 1p29) | **ADOPTED** — execute the §6(a)–(d) promotion at M2 START, not now | the fired trigger is recorded as the first §6 execution of M2; executing now would churn the M1 gate diff for no disclosure gain | `docs/m1-gate-pending-decisions.md` (D6 row); `docs/gaps.md` (GAP-24) |
| D7 | 2026-12-10 | owner | A37 re-pricing (GAP-31 `hdetcover`) | **KEEP** — antecedent-priced form retained; post-P29 derivability recorded; no proof rewrites | the derivability is already recorded at GAP-31; re-pricing is churn with no mechanisation gain | `docs/m1-gate-pending-decisions.md` (D7 row); `docs/gaps.md` (GAP-31) |
| D8 | 2026-12-10 | owner | A33 / A34 / A38–A41 promotion status | **KEEP** — all stay §5 hypotheses | no unconditional-need trigger has fired for any of them (Task 16 sweep); promotion stays governed by the §6 protocol | `docs/m1-gate-pending-decisions.md` (D8 row) |

---

## Seed block 3 — the M2 opening execution (D9, 2026-12-10)

| id | date | decided-by | decision | ruling | rationale (one line) | analysis |
|----|------|------------|----------|--------|----------------------|----------|
| D9 | 2026-12-10 | engine-team (executing owner ruling D6) | A31 promotion **executed** per `docs/gaps.md` §6(a)–(d): the A31-candidate (GAP-24 `hcover`) is committed as the `CausalAxioms` field `ax_inGod_under_infinite_intellect`; every consuming theorem lost its `hcover` parameter; `auxiliary_axioms.md` §III.D gained the full entry (demote-path note per the A27 precedent); models migrated/flagged (`SingleSubstance` discharges the field, `TwoSubstance` needs none) | executed | D6 ruled the promotion at M2 start; this row records its execution, closing GAP-24 — registry rows updated, generated docs regenerated byte-identically | `docs/auxiliary_axioms.md` (A31); `docs/gaps.md` (GAP-24 status, GAP-31 M2 note); `Ethica/Pars1/Causation.lean` |

---

## Seed block 4 — the M2 composition decision (D10, 2026-12-10)

| id | date | decided-by | decision | ruling | rationale (one line) | analysis |
|----|------|------------|----------|--------|----------------------|----------|
| D10 | 2026-12-10 | engine-team | Pars II / Pars I composition routes through a single hub class `Pars2CausalWorld (Thing) extends CausalWorld Thing, Pars2World Thing` (multi-extends); the hub's one shared `EthicaWorld` makes the two parent projection paths defeq; the documented fallback (instance-quantified `Pars2Axioms` halves per the A31 precedent) was priced but **not needed** — Lean 4.13's structure flattening dedupes the shared ancestor | executed | theorems like 2p10/2p7 need both worlds; two ambient instances would give two non-defeq `EthicaWorld` paths (the `ModalForm`/A31 diamond class, which forced the modal layer to re-elaborate consumed theorems inside callers); the hub also lets Pars I machinery be consumed under Pars II vocabulary with the defeq checked at the call site, and a drift-guard pair (`Composition.lean`) turns any `InGod`/world reshape into a build failure | `Ethica/Pars2/Composition.lean`; `Ethica/Pars2/Models/HubUnit.lean`; `docs/gaps.md` (M2 composition note); `Ethica/Pars2/Propositions.lean` (2p5/2p6 consume the P29 machinery through the hub) |

---

## Seed block 5 — the M2 parallelism pricing (D11, 2026-12-10)

| id | date | decided-by | decision | ruling | rationale (one line) | analysis |
|----|------|------------|----------|--------|----------------------|----------|
| D11 | 2026-12-10 | engine-team | P2p7 order-bridge priced as TWO §5 hypotheses (`hideaord` forward + `hideaordConv` converse), NOT a Section III axiom and NOT a new vocabulary field | executed | the demonstratio cites A4 of Pars I only, so only the forward half is textually licensed; the "idem est" coincidence is priced visibly at the typing surface (GAP-39), kept separate per the `hpersist`/`hpersistMed` precedent; the trivial-idea-order and Section III options were priced and rejected (options (a)–(e) in the theorem doc and GAP-39) | `Ethica/Pars2/Propositions.lean` (`prop_27_parallelism`); `docs/gaps.md` (GAP-39); `Ethica/Pars2/Models/ParallelismBench.lean` (kernel-checked: pointwise idea-body identity is not derivable from order-parallelism — `pointwiseIdentityFails`) |

---

---

## Seed block 6 — the M2 human-mind arc and the physical postulates (D12–D13, 2026-12-11)

| id | date | decided-by | decision | ruling | rationale (one line) | analysis |
|----|------|------------|----------|--------|----------------------|----------|
| D12 | 2026-12-11 | engine-team | P2p11/P2p13's human-mind arc encoded on the **constitution/representation reading** — `pertinetEssentiae i m` (D2) at 2p11, object-uniqueness at 2p13 — NOT the identity reading; the identity reading is GAP-40's named open reading | executed | kernel fact: the identity is not derivable (pointwiseIdentityFails, kernel-witnessed); textual fact: the identity phrasing does not occur at the 2p8–2p13 markers (verified in `texts/ethica2_la.txt` — the brief's "mens humana idea corporis humani est" is absent); what the demonstratios themselves support is the constitution/object relation | `Ethica/Pars2/Propositions.lean` (2p11/2p13 theorem docs carry the three-part reading note); `docs/gaps.md` (GAP-40) |
| D13 | 2026-12-11 | engine-team | The six POSTULATA (stated after P2p13) registered as a separate class `Pars2Postulata` over `Pars2World` (fields `ax2post1_compositumExIndividuis`–`ax2post6_potestMovereEtDisponere` — the actual field names; a Task-5 cosmetic correction of the earlier shorthand `ax2post1`–`ax2post6`, the ruling itself unchanged), kind `axiom`, rows 2post1–2post6 — stated postulates, NOT Section III commitments, no `auxiliary_axioms.md` entry; every flattening priced at GAP-41 | executed | the postulates follow the 2p13 scholium's own promise (the text's pointer: "Postulata vide post 13 propositionem") and carry physical-basis vocabulary the axiom block lacks — a separate Prop class (the `Pars2Axioms` pattern) keeps the stated register honest while the motion/rest / individuation / ratios machinery is priced (GAP-41, the GAP-37 precedent); no model instantiates the class yet (disclosed at the ruling — superseded at M2 Task 5 by the satisfiability witness `Models/PostulateWitness.lean`, GAP-41's constructibility note) | `Ethica/Pars2/Postulata.lean`; `Ethica/Pars2/Ontology.lean` (the postulate vocabulary fields); `docs/gaps.md` (GAP-41) |
| D14 | 2026-12-11 | engine-team | **PROPOSED — pending owner ruling.** The Śūnyavāda variant (Variant S): comparative Madhyamaka–Spinoza program — anti-svabhāva axiom S1 (`∀ x, ¬ inItself x`), full coverage audit re-run on the variant, survivorship table over {Spinoza, Variant S}; S1 explicitly unprivileged per MMK 13.8; catuṣkoṭi edge documented as out-of-classical-logic scope. Owner options: (a) build after M2 core arc, (b) defer past M2 gate, (c) archive. Nothing committed in Lean. | proposed | machine already holds the Madhyamaka structural core (P28 regress = dependent origination; empty-shelf fact); removing the floor draws the ground-dependent vs relational border of the Ethics — new contribution at the Spinoza–Buddhism intersection, on the record as a priced model | `docs/proposals/d14-sunyata-variant.md` |
| D15 | 2026-12-12 | owner | **ACCEPTED** (owner delegated to engine-team judgement): build `objContinetur` (objective containment) + A6 as a Section III commitment (candidate A45), retiring GAP-34's Pars II mentions; attempted re-routes: 2p38 via 2p7c, 2p43 adequacy transfer | committed | largest ledger debt (28 mentions across GAP-34/38); prerequisite for the 2p43 loop's real derivation and Pars III adequacy work; A6 is a stated axiom — Section III matches its textual status | `docs/m2-gap-ledger.md` §2b/§3 |
| D16 | 2026-12-12 | owner | **ACCEPTED** (owner delegated): `ModalPars2World` hub and GAP-33 contingency vocabulary deferred to Pars V planning; 2p44c2 stays priced (`haeternitatisSpecies`) | committed | eternity-species is Pars V`s home territory per the scholium itself; building a modal hub speculatively now risks wrong structure | `docs/m2-gap-ledger.md` §3d |
| D17 | 2026-12-12 | engine-team (executing owner ruling D15) | A6 committed as the Section III axiom **A45**: base-layer vocabulary field `objContinetur` (row `ont-objContinetur`) + `Pars2Comprehension.ax6_ideaAgreesWithIdeatum` (`∀ i x, Idea i → (objContinetur i x ↔ ideaOf i x)`); `docs/auxiliary_axioms.md` §III.E carries the entry (statement, textual source, consequences, demote-path); row `1a6` blocked → partial; both re-route targets executed — 2p38 and 2p43 now DERIVE their existence/ideatum/containment halves from A6 + 2p3/2p7c machinery, with the adequacy steps narrowed to single §5 hypotheses | executed | the agreement half of A6 is mechanised and load-bearing; the adequacy steps are **not** A6-selectable — D4's EXPLICATIO excludes the idea–ideatum agreement from adequacy by definition (`ut illam secludam quæ extrinseca est nempe convenientiam ideæ cum suo ideato`), which is recorded at GAP-34's M3 note, GAP-43, GAP-44 and both theorem docs; P30's reality gloss is monism-absorbed (`InGod` is provable of every thing), recorded rather than faked | `docs/auxiliary_axioms.md` (A45); `docs/gaps.md` (GAP-34 M3 Task 1 note, GAP-43 2p38 bullet, GAP-44 2p43 bullet); `Ethica/Pars1/Definitions.lean`; `Ethica/Pars2/Ontology.lean`; `Ethica/Pars2/Propositions.lean` |

---

## Seed block 7 — the M3 Pars III opening (D18, 2026-12-12)

| id | date | decided-by | decision | ruling | rationale (one line) | analysis |
|----|------|------------|----------|--------|----------------------|----------|
| D18 | 2026-12-12 | engine-team | Pars III's affect vocabulary follows the **2p49 pattern**: `Pars3World (Thing) extends Pars2World Thing` with eleven unconstrained vocabulary fields (rows `ont3-*`), the opening Definitiones I–III plus the affect definitions I–IV encoded as defs over them (rows `3d1`–`3d3`, `3ad1`–`3ad4`), and every textual tie the register cannot derive carried as a **named §5 hypothesis on the consuming theorem** (P3p1–P3p3, GAP-45); no Section III axiom added; no model migration owed (all fields `False` on the seven-element witness, `Ethica/Pars3/Models/Witness.lean`) | executed | answers `docs/m2-gap-ledger.md` §4 readiness item 2 (the ledger's own question, "does affect vocabulary follow the 2p49 pattern before P3p1?"); the three alternatives (define *actio* as "what arises from an adequate idea"; constrain a vocabulary field; a fresh Section III axiom) each make P3p1/P3p3 true by abbreviation or commit an axiom in disguise, and the definitions must not contain the propositions they are used to prove | `docs/pars3-affect-note.md` (the design note, with the refused-options table and the per-theorem bridge table); `docs/gaps.md` (GAP-45); `Ethica/Pars3/Definitions.lean`; `Ethica/Pars3/Propositions.lean` |
| D19 | 2026-12-14 | owner | `juvat / coercet` ("furthers or checks", 16 propositions in Pars III) ruled a **synonym-pair restating `augetPotentiam` / `minuitPotentiam`**, not a distinct relation — no theorem changes | executed | P3p11's sentence uses both pairs of the same event on both sides (*"Quicquid corporis nostri agendi potentiam auget vel minuit, juvat vel coercet, ejusdem rei idea mentis nostræ cogitandi potentiam auget vel minuit, juvat vel coercet"*), reading as rhetorical variation — the D6 perfection/reality precedent. Recorded rather than left silent: the lemma appeared in 16 propositions and in no register at all | `docs/relation-inventory.md` Category A; `scripts/relation_inventory.py` |
| D20 | 2026-12-14 | engine-team | **`exprimit` added as a RELATION** — `exprimit : Thing → Thing → Prop` in `EthicaWorld` (row `ont-exprimit`), "x expresses y", argument order EXPRESSER · EXPRESSED read off the Latin's own grammar; **1p25c mechanised** as `prop_25c_modiExprimunt` (row `1p25c-exprimit`) with its expression step priced (GAP-48); **the two unary stand-ins reconciled, neither defined from the relation**: `expressesEternalEssence` KEPT SEPARATE (Def. VI's object is God's *essentia*, not God, and the object slot here is a thing — defining it would make `IsGod`'s fourth conjunct analytic), `exprimitPotentiam` KEPT as the named unary special case of the relation at y = God's power (no term for the divine power exists at that class chain's layer); **P3p6 steps 1–2 re-attempted**, `exprimitPotentiam x` now derived | executed | the largest relation hole in the project (19 propositions, I:12 / II:5 / III:2) and the only one blocking the conatus work: 1p25c's *"modi quibus Dei attributa … exprimuntur"* is P3p6's step 1 and was unstatable. Per GAP-46's standing rule a term with **no field** is a vocabulary row, not a §5 hypothesis — pricing it had hidden the modelling. No proposition is true by abbreviation: `exprimit` is unconstrained vocabulary, the `Mode`→expression step and the 1p34 substitution are §5 bridges on the consumers, and `exprimitPotentiam` is not a `def` over `exprimit` | `docs/gaps.md` GAP-48; `docs/relation-inventory.md`; `Ethica/Pars1/Definitions.lean`; `Ethica/Pars1/Propositions4.lean`; `Ethica/Pars3/Propositions.lean`; `Ethica/Pars3/Definitions.lean` |
| D21 | 2026-12-14 | engine-team | **Def. VI's essence leg (`expressesEternalEssence`) — NAMED AT THE CONSUMING BRIDGE, NOT DEFINED FROM `exprimit`** (wording corrected 2026-12-14 on the `fa6eb73` review: the clause is *named* at the bridge where it is already implied, not housed — no layer in the register houses it; superseded in wording only by D22, ruling unchanged) — neither predicate is defined from the other (D20 stands); the leg is neither given a new §5 hypothesis (`hessentiaExprimit`) nor left unposed: `prop_36`'s step-2 bridge `hpotentiaExprimit` now takes `expressesEternalEssence a` as an antecedent, since 1p34 substitutes the divine ESSENCE for the divine power, and `hg : IsGod g` supplies it. Resolution path recorded: housing the leg would need an **essence-as-Thing layer**, which the register cannot host (the object slot holds a thing, not God's essence as distinct from God) | executed | the review of `eafd37c` found the essence leg had no consumer and no named path: "deliberately separate" had become "nobody names it". Both largely-vacuous remedies were refused — defining `expressesEternalEssence a := exprimit a ·` would make Def. VI's fourth conjunct analytic, and adding a fresh `hessentiaExprimit` hypothesis would price a step whose term the register cannot even spell (`exprimit a ⟨essentia Dei⟩` has no right-hand term). Consuming the clause at 1p34's own substitution is the one place the text itself uses essence-for-power, so the leg becomes load-bearing without a new commitment. Related: the same commit adds the `exprimit` non-vacuity witness (`Ethica/Pars1/Models/ExpressionWitness.lean`, `Ethica/Pars3/Models/ExpressionWitness.lean`), constrains `prop_36`'s `g` to God (`hg : IsGod g`), and adds GAP-46's standing rule that every new relation ships with an inhabited witness | `docs/gaps.md` GAP-48; `Ethica/Pars3/Propositions.lean`; `Ethica/Pars1/Definitions.lean`; `texts/registry.json` rows cm1p25c_* / cm3p6_* |

---

## Seed block 8 — the attribute-collapse finding (D22, 2026-12-14)

| id | date | decided-by | decision | ruling | rationale (one line) | analysis |
|----|------|------------|----------|--------|----------------------|----------|
| D22 | 2026-12-14 | engine-team | **Attribute collapse kernel-tested and RECORDED; no axiom changed.** Under `Pars1Axioms` + the standing 1p11 hypothesis `hexists : ∃ g, IsGod g`, `Attribute a s → a = s` is proved (`attribute_eq_substance`, `Ethica/Pars1/AttributeCollapse.lean`), with `no_two_attributes` (no two distinct attributes of one substance), `sameNature_eq` and `no_finitumInSuoGenere` as corollaries. The unconditioned form the `fa6eb73` review asserted is **refuted at kernel level** (`Ethica/Pars1/Models/AttributeCycle.lean`, `attributeCollapse_fails`): the chain breaks at its last link, where A12 needs `Attribute b s` and A14 has only supplied `Attribute b a`. Load-bearing axioms: **A15 + A12** (A14 supplies `b`; A10 + A8 only make `a` a substance). Options recorded, NONE adopted: (a) attributes a separate sort; (b) A12 restricted to substances-not-attributes; (c) accept the collapse and read Def. VI's *infinitis attributis* as GAP-8's unencodable clause | recorded | kernel facts about the encoding, deliberately not decided as Spinoza exegesis (1p11s is the passage at stake); recorded so the structural consequence is visible instead of implicit — "infinitely many attributes" is unreachable at this layer, and 1p8's hypothesis names nothing | `docs/gaps.md` (GAP-49); `Ethica/Pars1/AttributeCollapse.lean`; `Ethica/Pars1/Models/AttributeCycle.lean` |

---

## How to add an entry

1. Take the next free `D-NNN` id (owner rulings and technical
   commitments share one id space; the PLAN-* seed block is fixed).
2. One row, one date, one decider (`owner` or `engine-team`), one
   ruling, one-line rationale, one link.
3. If superseding: add the new row and put `superseded by <id>` in
   the old row's Ruling cell. Never edit or delete an old row.
