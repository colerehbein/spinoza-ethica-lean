# M1 Gate — Pending Decisions

> **M1 GATE — DECIDED 2026-12-10 by the project owner. All eight
> recommendations approved as written.** Each row below now carries
> its ruling in the **Ruling** column; the analysis is kept unchanged
> — this file remains the decision record. The rulings are logged in
> the append-only project decision log `docs/DECISIONS.md`, and the
> standing protocol for all future milestones is
> `docs/TRANSPARENCY.md`.

**Status of this file**: it is the human decision gate for the
project owner at the M1 gate (now decided — see the ruling block
above). Nothing recorded here was committed as an axiom. The P11
reading paths (Bennett 1984 §18) are *documented, not formalised*;
any adoption is a separate, explicitly approved promotion executed
under the §6 promotion protocol (`docs/gaps.md`).

**What is already mechanised without any fresh commitment**
(informational, not a decision item):

- `prop_11_conditional` (row 1p11, `Propositions2.lean`): given that
  a God exists (`hexists`), his essence involves existence (A13 on
  `IsGod.1`) and he is eternal (A32) — the causa-sui direct path's
  *conditional* conclusion;
- `Modal.prop_19_god_necExists` (row mprop_19_god_necExists): every
  God exists at every world (A13 + A18);
- `Modal.prop_20_existenceEssenceUnity` (row
  mprop_20_existenceEssenceUnity): the identity of essential and
  necessary existence, instantiated on God.

**Formal collapse finding (shapes the whole table)**: every path's
"necessary existence of a given God" half collapses onto A13 + A18 +
A32 — already mechanised. The paths differ *only* in how they
license the **unconditional existential** `∃ g, IsGod g`, and in
what a critic would say about that licensing. So each decision below
reduces to: which existential-licensing commitment (if any) to adopt,
and when.

---

## Decision table

| # | Decision | Options | Recommendation | Cost | Ruling (owner, 2026-12-10) |
|---|----------|---------|----------------|------|----------------------------|
| D1 | P11 Path A — causa-sui / a priori direct (Def. I + P7 reading) | (a) adopt as final for M1 (conditional form only); (b) attempt a base-layer extension via A35 (`∀ x, causaSui x → inItself x`, GAP-29's existing candidate) | **(a) adopt.** The conditional form is fully mechanised (see above); the path cannot deliver the existential (a pure existential is not derivable from the register's universal commitments — that is Path B's territory) | Philosophical: Bennett 1984 §18 — the ontological-argument cost is already priced inside A13 ("essence involves existence" as an axiom is P11's conclusion restated as a definition); no additional cost. Mechanical: none | **ADOPTED** — Path A adopted as written: the conditional form (`prop_11_conditional`) is the M1 standing result; no new commitment |
| D2 | P11 Path B — reductio via PSR (the plenitude route to the existential) | (a) promote A25 (plenitude) + A26 (god uniqueness) + NEW **A42-candidate** `ax_some_substance : ∃ s : Thing, Substance s` to `Pars1Axioms`, yielding the unconditional `∃ g, IsGod g` ∧ ∀ w existsAt g w (chain: A42 → A14 → A25, then mprop_19; P14's exclusivity via A26); (b) same three as §5 hypotheses; (c) defer to M2 | **(c) defer to M2.** A42 alone is cheap and benign (non-vacuity — an empty-substance model satisfies the whole register today), but A25 is the strong plenitude principle Bennett 1984 rejects; adopting it flips the project's interpretation profile from Bennett-line to Della-Rocca-line on modal plenitude. Keep the chain recorded here so M2 can execute the §6 protocol in one pass | Mechanical: §6(a)–(d) promotion churn (field + docstrings + auxiliary_axioms.md + model migration/flagging). Philosophical: A25 = "every realised substance attribute is instantiated in some god" — over-generous per Bennett; the reductio's PSR reading relocates rather than reduces | **DEFERRED to M2** — the plenitude/existential promotion (A25+A26+A42) is a live philosophical question for M2 discussion, with Bennett's objection on the table; NOT decided |
| D3 | P11 Path C — power-based (the scholium's "more attributes → more power → necessarily exists") | (a) commit GAP-8a cardinality first, then an A43-candidate "infinite attributes → necessary existence"; (b) reject as a separate path | **(b) reject.** Formally the path collapses onto Path A: `PotentiaDei`'s causa-sui half *is* `involvesExistence` (A11), and "infinite attributes → involvesExistence" is A13 on the `IsGod` instance — trivial. The path's distinctive content is exactly the cardinality clause, which is D5's decision, not a new one | Mechanical: none (avoided). Philosophical (of the path itself): Bennett treats "the most powerful being must exist" as the weakest scholium move — rejecting it costs nothing the formalisation needs | **REJECTED** as a separate path — it collapses onto Path A; its cardinality content routes to D5 |
| D4 | P11 Path D — a posteriori in the scholium ("God cannot be conceived as not existing") | (a) commit **A44-candidate** `ax_necExist_notConceivableAbsent : ∀ x : Thing, involvesExistence x → ¬ conceivableWithout x` + the epistemic premise as a §5 hypothesis, once Pars II idea/ideatum machinery (GAP-34) defines `conceivableWithout`; (b) reject for M1 | **(b) reject for M1.** Blocked on GAP-34 machinery (no conceivability vocabulary exists at any layer); revisit with Pars II. Not 90% there — 0% formal: the path needs two fresh commitments (the conceivability vocabulary's bridge + the inference "not conceivable as absent → exists", itself a contested PSR-flavoured step Bennett 1984 §18 would resist) | Mechanical: Pars II idea/ideatum machinery + two A-candidates. Philosophical: conceivability claims do not entail existence claims without a further bridge — the relocation cost is high and the epistemic premise ("respectu defectus nostræ cognitionis") is Spinoza's own flagged weak point | **REJECTED for M1** — blocked on GAP-34 idea/ideatum machinery; a Pars II question |
| D5 | GAP-8a counting framework (1p9, GAP-18, GAP-26 family) | (a) add a Mathlib-free counting module now; (b) defer to M2 (vocabulary-only module, then per-proposition cardinality axioms); (c) wait for Mathlib | **(b) defer to M2.** Probe-verified: Lean 4.13 core has NO `Finite` / `Fintype` / `Set` / `Cardinal` (Mathlib-free); the vocabulary must be hand-rolled (`Injective` + `CountablyInfiniteWithin` over `Nat → Thing`). Vocabulary cost is low, but zero M1 rows are load-bearing on it, and each family member needs a fresh Section III cardinality axiom on top — the per-proposition philosophical commitment is the real price (Bennett 1984 §19 on P16) | Mechanical: low (~60–100 lines + registry rows). Philosophical: per-proposition cardinality axioms — committing them would over-claim exactly where Spinoza's text most exceeds his stated axioms | **DEFERRED to M2** — the cardinality resolution path is deferred, not closed (Lean core has no cardinality machinery, probe-verified; a hand-rolled module plus a fresh Section III axiom per proposition would be needed on top) |
| D6 | A31 promotion (GAP-24 `hcover`; promotion trigger FIRED at row 1p29) | (a) promote to a `CausalAxioms` field now per §6(a)–(d); (b) keep the §5 hypothesis form; (c) promote at M2 start | **(c) promote at M2 start.** The trigger has fired (P29 / 1p29b / 1p32b / 1p32c2 / 1p34 / 1p36 and the three god-instantiated modal witnesses all consume it), but executing §6 now would churn the M1 gate diff; the §5 form is mechanically sound, machine-checked, and fully disclosed. Record the fired trigger as the first §6 execution of M2 | Mechanical: §6(a)–(d) — field + explicit-hypothesis removal in ~6 theorems + model discharge/flagging. Philosophical: none new (the commitment is already priced and disclosed) | **ADOPTED (as written)** — execute the §6(a)–(d) promotion of the A31-candidate at M2 START, not now |
| D7 | A37 re-pricing (GAP-31 `hdetcover`) | (a) re-price rows 1p26 / 1p26b / 1p27 unconditionally (drop `hdetcover` — it is now derivable: P15 + the unconditional `hcover` + A27 + the GAP-21 `hbridge` deliver `Cause (god hexists) x` for every x, subsuming `hdetcover`'s conditional content); (b) keep the antecedent-priced form | **(b) keep.** The derivability is recorded (GAP-31's post-P29 note); re-pricing is churn with no mechanisation gain. Revisit only if a downstream theorem blocks on the antecedent-priced form | Mechanical: moderate (3 rows + proof edits). Philosophical: none — the coverage is already paid unconditionally at row 1p29 | **KEEP** — antecedent-priced form retained; post-P29 derivability recorded; no proof rewrites |
| D8 | A33 / A34 / A38–A41 promotion status (persistence, extensional coverage, finite-mode triple, productivity) | promote any now vs keep §5 | **Keep §5.** No unconditional-need trigger has fired for any of them (checked in the Task 16 sweep); A31's fired trigger is the only one. Promotion stays governed by the §6 protocol | none | **KEEP** — A33/A34/A38–A41 stay §5 hypotheses; no triggers fired |

---

## P11 reading-path details (Bennett 1984 §18)

For each path: (i) the exact Section III commitment needed, with
signature; (ii) how far the existing machinery already carries it;
(iii) the philosophical cost.

### Path A — causa-sui direct

- (i) Commitment: **none** for the conditional form (A13 + A11 +
  A18 + A32 carry it). For the existential: none possible on this
  path — see Path B.
- (ii) 100% mechanised conditionally (`prop_11_conditional`,
  `mprop_19_god_necExists`, `mprop_20_existenceEssenceUnity`).
- (iii) Critic (Bennett): Def. VI's "essentiality" clause +
  "essence involves existence" is the ontological argument restated;
  adopting A13 already paid this cost once — the path adds nothing.

### Path B — reductio via PSR

- (i) Commitments: **A42-candidate**
  `ax_some_substance : ∃ s : Thing, Substance s` (new);
  **A25** `ax_plenitude_attribute : ∀ a s : Thing, Substance s →
  Attribute a s → ∃ g : Thing, IsGod g ∧ Attribute a g`
  (registered, modal layer, `PSRPlenitude`); **A26**
  `ax_god_unique : ∀ g₁ g₂ : Thing, IsGod g₁ → IsGod g₂ → g₁ = g₂`
  (registered). With A14 (committed): A42 → A14 → A25 gives
  `∃ g, IsGod g`; `mprop_19_god_necExists` then gives necessary
  existence at every world; P14's exclusivity via A26.
- (ii) ~90% there: all of the chain is committed or registered
  except A42. The formalisation cost of the existential is one
  field.
- (iii) Critic (Bennett): plenitude is a bold modal principle
  ("everything possible exists") — the single most
  interpretation-shaping commitment the project could adopt; the
  PSR reading of the reductio relocates rather than reduces the
  commitment. A42 itself is benign (non-vacuity), but note the
  honest oddity: the register today is satisfied by an empty
  universe of substances. **Future work (not built at M1)**: a
  kernel-checked empty-universe countermodel in `Models/` — an
  empty-substance model satisfying the whole register — would
  carry this claim with the same standard as
  `A15CounterModel` (a built model proving a non-derivation);
  today it remains a paper-level observation until that model
  exists.

### Path C — power-based

- (i) Commitment: beyond GAP-8a's own cardinality candidate, none
  that is non-trivial: "infinite power → necessary existence" is
  either definitional (via `PotentiaDei`'s causa-sui half and A11)
  or a restatement of A13 on God.
- (ii) Formally collapsed onto Path A; the distinctive content is
  the cardinality clause (D5).
- (iii) Critic (Bennett §18): the scholium's power argument begs the
  question on "infinite power" — it presupposes the being whose
  power is being measured.

### Path D — a posteriori in the scholium

- (i) Commitments: the conceivability vocabulary
  (`conceivableWithout : Thing → Prop`, GAP-19's modal resolution
  path / GAP-34's idea-ideatum machinery — Pars II), plus
  **A44-candidate**
  `ax_necExist_notConceivableAbsent : ∀ x : Thing,
  involvesExistence x → ¬ conceivableWithout x`, plus the epistemic
  premise ("we do conceive God, and only as existing") as a §5
  hypothesis.
- (ii) 0% formal — blocked on Pars II machinery; the base and modal
  layers cannot state the argument's premises.
- (iii) Critic (Bennett §18): "not conceivable as absent" does not
  entail "exists" without a further PSR-flavoured bridge; and the
  scholium's own epistemic framing ("respectu defectus nostræ
  cognitionis") makes the premise about our limitations, not about
  God — a categorical slide Bennett rejects.

---

## Cross-references

- Gap register: `docs/gaps.md` (GAP-6, GAP-22, GAP-33 updated in
  Task 16; the counting-framework family's consolidated assessment
  is there).
- Demote taxonomy and Section III catalogue:
  `docs/auxiliary_axioms.md` (A25 / A26 registered; A42 / A44 are
  new candidates proposed here, NOT registered).
- Coverage: `docs/coverage.md` (regenerated from
  `texts/registry.json`).
