# Coverage Map — Pars I

> **GENERATED** by `scripts/gen_coverage.py` from `texts/registry.json`
> — do not edit by hand. Regenerate with `python3 scripts/gen_coverage.py`.
> Citation-audited with `python3 scripts/gen_coverage.py --check`.

Status of every Pars I proposition, definition, and structural
component in the Lean formalisation. Updated alongside any change
that adds, removes, or shifts the status of an item.

Status legend:
- ✅ **mechanised** — proved in Lean with no `sorry`.
- 🟡 **partial** — proved in a restricted form (e.g. substance-only),
  with the gap explicitly tracked.
- ⏳ **deferred** — not yet attempted; blocking dependency is named.
- 🚫 **blocked** — cannot proceed without a structural prerequisite
  (e.g. a counting framework, a modal layer).
- ⚠️ **gapped** — mechanised but resting on an explicit GAP tracked in
  `docs/gaps.md`.

---

## Definitions (I–VIII, plus derived `sameNature`)

| id | kind | lean ref | status | gaps | notes |
|----|------|----------|--------|------|-------|
| 1d1 | definition | `Ethica.Pars1.causaSui` | ✅ mechanised |  | `causaSui` (single-clause); A11 bridges to Spinoza's *sive*-form. |
| 1d2 | definition | `Ethica.Pars1.finitumInSuoGenere` | 🟡 partial | GAP-2 | `finitumInSuoGenere` defined with `x ≠ y` clause (Spinoza's "ab **alia**"); under the GAP-2 closure, only meaningful for substances. The `limitedBy` primitive itself is currently **inert** — declared but no axiom constrains it and no theorem consumes it; load-bearing use awaits Pars II body-mode discussion. Mode-restricted reading awaits modal layer's `hasAttribute`. |
| 1d3 | definition | `Ethica.Pars1.Substance` | ✅ mechanised |  | `Substance`. |
| 1d3b | definition | `Ethica.Pars1.sameNature` | ✅ mechanised | GAP-2 | `sameNature` is a derived Lean definition, not a Spinoza definition: `sameNature x y := ∃ a, Attribute a x ∧ Attribute a y` (Della Rocca reading; closes GAP-2). Latin/elwes null: no direct source anchor — Def. II's "ejusdem naturæ" is where Spinoza uses the concept tacitly. |
| 1d4 | definition | `Ethica.Pars1.Attribute` | ✅ mechanised |  | `Attribute`. |
| 1d5 | definition | `Ethica.Pars1.Mode` | ✅ mechanised |  | `Mode`. |
| 1d6 | definition | `Ethica.Pars1.IsGod` | 🟡 partial | GAP-8a, GAP-8b | `IsGod` requires ≥1 attribute (third conjunct, **now redundant under A14** but retained for textual fidelity to Spinoza); (a) full *infinitis attributis* cardinality — GAP-8a; (b) universality over substance attributes — GAP-8b ✅ (closed by A15 promotion). |
| 1d7 | definition | `Ethica.Pars1.Free` | 🟡 partial | GAP-9 | `Free`/`Constrained` thin aliases; second clause ("ad agendum determinatur") needs Pars II — GAP-9. |
| 1d7b | definition | `Ethica.Pars1.Constrained` | 🟡 partial | GAP-9 | Contrast term of Def. VII; `Constrained` thin alias. See row 1d7 (GAP-9). |
| 1d8 | definition | `Ethica.Pars1.Eternal` | ✅ mechanised |  | `Eternal` (primitive at this layer; modal reconstruction planned). |

---

## Axioms (I–VII)

| id | kind | lean ref | status | gaps | notes |
|----|------|----------|--------|------|-------|
| 1a1 | axiom | `Ethica.Pars1.ax1_inItselfOrInAnother` | ✅ mechanised |  | `ax1_inItselfOrInAnother`. |
| 1a2 | axiom | `Ethica.Pars1.ax2_perSeOrThroughAnother` | ✅ mechanised |  | `ax2_perSeOrThroughAnother` (disjunctive form). |
| 1a3 | axiom | `Ethica.Pars1.ax3_causationDeterminate` | 🚫 blocked | GAP-7 | `True : Prop` placeholder; ontological-necessitation form needs modal layer — GAP-7. Substantive two-clause form (`ax3_causeNecessitatesEffect`, `ax3_noCauseNoEffect`) lives in `ModalForm.lean` `ModalCausalAxioms`. |
| 1a4 | axiom | `Ethica.Pars1.ax4_effectKnowledgeFromCause` | 🟡 partial |  | `True : Prop` in `Pars1Axioms`; substantive form `ax4_effectIntelligibleThroughCause` in `CausalAxioms`. |
| 1a5 | axiom | `Ethica.Pars1.ax5_nothingInCommonNoUnderstanding` | 🟡 partial |  | `True : Prop` in `Pars1Axioms`; substance-restricted substantive form in `CausalAxioms` (review §3.1 fix). General form awaits modal layer. |
| 1a6 | axiom | `Ethica.Pars1.ax6_trueIdeaAgreesWithIdeatum` | 🚫 blocked |  | `True : Prop` placeholder; needs Pars II idea/ideatum machinery. |
| 1a7 | axiom | `Ethica.Pars1.ax7_conceivableAsNonExistent` | ✅ mechanised |  | `ax7_conceivableAsNonExistent`. |

---

## Auxiliary axioms (A1ₑ, A4ₛ, A5ₛ, A8–A15)

| id | kind | lean ref | status | gaps | notes |
|----|------|----------|--------|------|-------|
| aux1e | auxiliary | `Ethica.Pars1.ax1_exclusive` | ✅ mechanised | GAP-1 | `ax1_exclusive` (auxiliary, GAP-1). Latin/elwes null: no direct source anchor — Spinoza's A1 states *vel… vel* without qualifying its mood; A1ₑ is the exclusive reading the Pars I demonstrations (P1, P4, P5) silently require (auxiliary_axioms.md §I). |
| aux4s | auxiliary | `Ethica.Pars1.ax4_effectIntelligibleThroughCause` | ✅ mechanised |  | A4ₛ — substantive form of A4 in `CausalAxioms` (auxiliary_axioms.md §II). Used by `prop_3_noCommonNoCause`. A separate `ax3_causeGroundsIntelligibility` field would carry literally the same Lean signature, so it is omitted; A3's distinct ontological-necessitation content awaits the modal layer (GAP-7). |
| aux5s | auxiliary | `Ethica.Pars1.ax5_noCommonNoIntelligibility` | ✅ mechanised |  | A5ₛ — substantive, substance-restricted form of A5 in `CausalAxioms` (auxiliary_axioms.md §II; review §3.1 soundness fix — without the restriction, finite-mode causation in Pars II–V would collapse). Used by `prop_3_noCommonNoCause`. The fully general A5 will be reinstated at the modal layer, where `hasAttribute` gives `sameNature` proper coverage over modes. |
| aux8 | auxiliary | `Ethica.Pars1.ax_inItself_iff_perSeConceived` | ✅ mechanised | GAP-4 | `ax_inItself_iff_perSeConceived` (auxiliary, GAP-4). PSR-flavoured. Latin/elwes null: no direct source anchor — Def. III pairs "in se" with "per se concipitur" but never asserts the coextension (auxiliary_axioms.md §I; Della Rocca/Curley adopt it, Bennett 1984 §16 declines). |
| aux9 | auxiliary | `Ethica.Pars1.ax_inAnother_iff_conceivedThroughAnother` | ✅ mechanised | GAP-4 | `ax_inAnother_iff_conceivedThroughAnother` (auxiliary, GAP-4). Mode-side counterpart of A8; same PSR caveat. Latin/elwes null: no direct source anchor — Def. V pairs the clauses without asserting coextension. |
| aux10 | auxiliary | `Ethica.Pars1.ax_attribute_perSe` | ✅ mechanised | GAP-5 | `ax_attribute_perSe` (auxiliary, GAP-5; strengthened post-review §3.2). Latin/elwes null: no direct source anchor — the axiom makes explicit the leap Spinoza's Prop. X demonstration presupposes (conceiving substance under `a` is conceiving `a` itself; auxiliary_axioms.md §I). |
| aux11 | auxiliary | `Ethica.Pars1.ax_causaSui_iff` | ✅ mechanised |  | `ax_causaSui_iff` (auxiliary, review §2.4). Bridges the two *sive*-clauses of Def. I (*sive* read as *id est*, Curley 1985 p. 408). Latin/elwes null: no direct source anchor — Def. I already anchors rows 1d1/1p7c1/1p7c2; the iff is our explicit commitment that the two clauses are coextensive (auxiliary_axioms.md §I). |
| aux12 | auxiliary | `Ethica.Pars1.ax_substanceIdByAttribute` | ✅ mechanised | GAP-11 | `ax_substanceIdByAttribute` (auxiliary, **substantive metaphysical commitment** — see auxiliary_axioms.md Section III; GAP-11 tracks possible modal-layer demotion). Latin/elwes null: no direct source anchor — in essence Prop. V's content adopted as an axiom because Spinoza's *demonstratio* is widely judged to require extra commitment (Bennett 1984 §17; Garrett 1990; Della Rocca 2008 ch. 2). |
| aux13 | auxiliary | `Ethica.Pars1.ax_substance_involves_existence` | ✅ mechanised | GAP-12 | `ax_substance_involves_existence` (auxiliary, **substantive metaphysical commitment** — Section III; GAP-12 tracks possible modal-layer demotion). Latin/elwes null: no direct source anchor — in essence Prop. VII's content adopted as an axiom; the *demonstratio* chains an unstated PSR-flavoured commitment (auxiliary_axioms.md §III). |
| aux14 | auxiliary | `Ethica.Pars1.ax_substance_has_attribute` | ✅ mechanised | GAP-13 | `ax_substance_has_attribute` (auxiliary, **substantive metaphysical commitment** — Section III; closes GAP-13). Latin/elwes null: no direct source anchor — Defs. III + IV suggest, but do not entail, that every substance has an attribute (auxiliary_axioms.md §III; A14 bench note: TwoSubstance satisfies A14). |
| aux15 | auxiliary | `Ethica.Pars1.ax_IsGod_has_attribute_of` | ✅ mechanised | GAP-8b | `ax_IsGod_has_attribute_of` (auxiliary, **substantive metaphysical commitment** — Section III; closes GAP-8b. Counter-witnessed by `Models/TwoSubstance.lean` — Bennett-line bench). Latin/elwes null: no direct source anchor — captures only the *universality over substance attributes* reading of Def. VI's *infinitis attributis* clause; cardinality (GAP-8a) remains separately tracked. |
| aux27 | auxiliary | `Ethica.Pars1.ax_exNecessitateDivinae` | ✅ mechanised | GAP-17, GAP-18 | A27 (auxiliary, **substantive metaphysical commitment** — Section III, auxiliary_axioms.md §III.D): `∀ x, caditIntellectumInfinitum x → sequiturAbsolutaNatura x` — Prop. XVI's content claim adopted at the axiom layer (same pattern as A12/A13). `CausalAxioms` field on the GAP-17 follows-from vocabulary. Latin/elwes null: no direct source anchor — the statement itself is anchored at row 1p16. The cardinality clause 'infinita infinitis modis' is deliberately NOT part of A27 — GAP-18. |
| aux32 | auxiliary | `Ethica.Pars1.ax_eternal_iff_involvesExistence` | ✅ mechanised |  | `ax_eternal_iff_involvesExistence` (auxiliary, Section I definitional bridge — auxiliary_axioms.md §I). Def. VIII's eternity is Def. I's involves-existence clause: Spinoza's P19 *demonstratio* identifies them explicitly ('existence appertains to its nature, or (what is the same thing) follows from its definition ; therefore, God is eternal (by Def. viii)'). Committed in **both** registers (`Pars1Axioms` + `StatedAxioms`, A8–A11 parity); counter-models carry it without effect (both sides constant there). Latin/elwes null: Def. VIII already anchors row 1d8; the iff is our explicit commitment. Modal counterpart: A18. Used by P19 (rows 1p19/1p19a/1p19b), 1p20c1, mprop_19_god_eternal_iff_necExists. |

---

## Propositions (I–XXXVI)

| id | kind | lean ref | status | gaps | notes |
|----|------|----------|--------|------|-------|
| 1p1 | proposition | `Ethica.Pars1.prop_1_substanceDisjointFromModes` | 🟡 partial | GAP-6 | `prop_1_substanceDisjointFromModes` (disjointness only; priority — GAP-6). |
| 1p2 | proposition | `Ethica.Pars1.prop_2_distinctSubstancesShareNothing` | ✅ mechanised |  | Two readings, both mechanised: `prop_2_distinctSubstancesShareNothing` (Della-Rocca form, in `Propositions.lean`) and `prop_2_via_def3` (Spinoza-textual form via A5ₛ, in `Causation.lean`). `prop_2_forms_equivalent` records the bridge. Closes GAP-10. |
| 1p3 | proposition | `Ethica.Pars1.prop_3_noCommonNoCause` | 🟡 partial | GAP-3 | `prop_3_noCommonNoCause` in `Causation.lean` (substance-restricted — review §3.1). |
| 1p4 | proposition | `Ethica.Pars1.prop_4_partition` | ✅ mechanised |  | Two theorems: `prop_4_partition` and `prop_4_distinguishedByAttributesOrCategory`. The latter is **information-asymmetric**: the both-substances case carries no-shared-attribute (A12 contrapositive), but the both-modes case is *structurally captured* (`Mode x ∧ Mode y`) without internal mode-individuation content — Spinoza's "ex diversitate earundem affectionum" awaits Pars II. The two mixed-category cases (`Substance ∧ Mode`, `Mode ∧ Substance`) **exceed Spinoza's textual scope** but are required by Lean's exhaustiveness; this is a cost of mechanisation, not a textual divergence. |
| 1p5 | proposition | `Ethica.Pars1.prop_5_uniqueSubstancePerAttribute` | ✅ mechanised |  | `prop_5_uniqueSubstancePerAttribute` — direct application of A12 (substantive metaphysical commitment, auxiliary_axioms.md §III). |
| 1p6 | proposition | `Ethica.Pars1.prop_6_substanceNotProducedByAnother` | ✅ mechanised |  | `prop_6_substanceNotProducedByAnother` (in `Causation.lean`-section of `Propositions.lean`) via Prop. III contrapositive + A12. |
| 1p7 | proposition | `Ethica.Pars1.prop_7_existenceBelongsToSubstance` | ✅ mechanised |  | `prop_7_existenceBelongsToSubstance` — direct application of A13. Corollaries: `prop_7_natureRequiresExistence` (via A11, **first load-bearing use of A11**), `prop_7_substanceIsCausaSui`. |
| 1p8 | proposition | `Ethica.Pars1.prop_8_substanceIsNotFinite` | 🟡 partial | GAP-8a | `prop_8_substanceIsNotFinite` — proves the contrapositive content (no substance is finite-after-its-kind) via A12 + Def. II. The "absolutely infinite" reading (Def. VI) requires GAP-8a (cardinality). |
| 1p9 | proposition | `—` | 🚫 blocked |  | Needs reality-measure / counting framework. |
| 1p10 | proposition | `Ethica.Pars1.prop_10_attributePerSe` | ✅ mechanised |  | `prop_10_attributePerSe`. |
| 1p11 | proposition | `—` | ⏳ deferred |  | The big payoff. **Critical path is longer than initially estimated.** Bennett 1984 §18 catalogues four reading paths through Spinoza's *demonstrationes* (causa-sui direct; reductio via PSR; power-based; *a posteriori* in the scholium); each requires at least one substantive Section III commitment **beyond** A12 + A13 + GAP-8a. Candidates: a "consistent essence ⇒ instantiation" axiom (Della Rocca / modal ontological-argument flavour), or its PSR-flavoured equivalent. Bennett line holds these commitments are not derivable within Spinoza's stated axioms. Closing **GAP-8a (cardinality)** alone is **not sufficient**; additional Section III commitment(s) are required for at least one of the four reading paths. |
| 1p12 | proposition | `—` | ⏳ deferred |  | Depends on Prop. X. |
| 1p13 | proposition | `—` | ⏳ deferred |  | Depends on Prop. XII. |
| 1p14 | proposition | `Ethica.Pars1.prop_14_onlyGodIsSubstance` | ✅ mechanised |  | `prop_14_onlyGodIsSubstance` mechanised in short form via A12 + A14 + A15 (Section III commitments) — **closing GAP-8b + GAP-13** in the process. 3-line proof, `sorry`-free. The 📜 marker is retained because the proof rests on three Section III axioms (V, VI, X are still the only theorems mechanised in the substantive sense). `Models/TwoSubstance.lean` **falsifies A15** and is therefore a Bennett-line non-Spinoza bench — it cannot carry a `Pars1Axioms` instance, which is the correct migration outcome. |
| 1p15 | proposition | `Ethica.Pars1.prop_15_omneInDeo` | 🟡 partial | GAP-19 | `prop_15_omneInDeo` (`Propositions2.lean`), reviewer-verified route: A1 partition — `inAnother` case definitional (first disjunct of `InGod`), `inItself` case = substance case via A8 + `prop_14_onlyGodIsSubstance` (routed through `inGod_of_substance`). Runs under `[Pars1Axioms Thing]` (reviewer's edge: `inAnother ⇒ in God` is licensed only under `Pars1Axioms`; a model with an `IsGod` witness AND a genuine second-substance `inAnother` would over-include). Second conjunct mechanised as row 1p15b; the strong modal conceivability reading exceeds the base layer — GAP-19. |
| 1p16 | proposition | `Ethica.Pars1.prop_16_exNecessitateDivinae` | 🟡 partial | GAP-18 | Content claim mechanised: `prop_16_exNecessitateDivinae` (`Propositions2.lean`) = direct invocation of A27 (`CausalAxioms.ax_exNecessitateDivinae`: `∀ x, caditIntellectumInfinitum x → sequiturAbsolutaNatura x`; auxiliary_axioms.md §III.D). Vocabulary: `sequiturAbsolutaNatura` + `caditIntellectumInfinitum` introduced as `CausalWorld` fields per GAP-17's resolution path (rows ont-sequiturAbsolutaNatura / ont-CaditIntellectumInfinitum). The cardinality clause 'infinita infinitis modis' (infinitely many things in infinitely many ways) exceeds the counting machinery (cf. GAP-8a / 1p9) and is deliberately NOT part of A27 — GAP-18. |
| 1p17 | proposition | `Ethica.Pars1.prop_17_deusAgit` | 🟡 partial | GAP-21 | `prop_17_deusAgit` (`Propositions2.lean`): conjunction — (i) the acting half: whatever falls within the infinite intellect's sphere, God acts as its cause (A27 composed with the GAP-21 explicit `hbridge`, reusing `prop_16c1_efficientCause`'s machinery); (ii) the constraint half 'a nemine coactus': hypothesis-free — `not ∃ c, ¬ InGod hexists c ∧ Cause c (god hexists)` (row 1p17b), P15 making the external class empty — exactly the demonstratio's route ('nihil extra ipsum esse potest a quo ad agendum determinetur vel cogatur'). 'Acts' has no primitive at this layer (agency machinery is Pars II — GAP-9); the acting half is quantified through the P16 machinery as the faithful base-layer content. |
| 1p18 | proposition | `Ethica.Pars1.prop_18_causaImmanens` | 🟡 partial | GAP-21, GAP-24 | `prop_18_causaImmanens` (`Propositions2.lean`): for every x in God, God acts as its cause and x is in God — the demonstratio's route (P15 + P16c1: 'adeoque (per corollarium I propositionis 16 hujus) Deus rerum quæ in ipso sunt, est causa'). Encoding: immanent vs transient is carried by `InGod` — where the effect lies; under P15 the transient reading is empty, so the faithful content is 'all divine causation is immanent'. Two explicit §5 hypotheses price the composition: `hbridge` (GAP-21) and `hcover` — the InGod → caditIntellectumInfinitum coverage bridge linking 'omnium rerum' to P16c1's quantifier — GAP-24. Hypothesis-free 'non vero transiens' half: row 1p18b. |
| 1p19 | proposition | `Ethica.Pars1.prop_19_godAndAttributesEternal` | ✅ mechanised |  | `prop_19_godAndAttributesEternal` (`Propositions2.lean`) — full statement `Eternal (god hexists) ∧ ∀ a, Attribute a (god hexists) → Eternal a`. Demonstration route (mirroring Spinoza's): God is a substance (Def. VI via `IsGod.1`), A13 gives `involvesExistence` (P7), A32 (`ax_eternal_iff_involvesExistence` — the Def. VIII bridge, auxiliary_axioms.md §I) makes him eternal. Attribute half (`prop_19_attributesEternal`, row 1p19b) rides the attribute-as-essence reading: A10 (P10) + A8 lift the attribute to a full `Substance`, A13 + A32 make it eternal — exactly the *demonstratio*'s Def. IV → P10 → P7 → D8 chain; no uncommitted machinery. God's existence remains the explicit `hexists` hypothesis (row 1p11). P19 has a Scholium in the source (row 1p19n), not corollaries. |
| 1p20 | proposition | `Ethica.Pars1.prop_20_existenceEssence` | ✅ mechanised |  | `prop_20_existenceEssence` (`Propositions2.lean`) — the existence–essence identity encoded in Def. I's causation vocabulary: A11 (`ax_causaSui_iff`) instantiated on the named God, `involvesExistence (god hexists) ↔ natureRequiresExistence (god hexists)` — nothing over and above the essence explains God's existence, and conversely. *Causa sui* full form: `prop_20_godIsCausaSui` (row 1p20b). Modal reading of the identity (necessarily, in every world): `Modal.prop_20_existenceEssenceUnity` (A18; row mprop_20_existenceEssenceUnity). Corollary I proved (row 1p20c1); Corollary II (immutabilia) GAP'd — GAP-25 (row 1p20c2). |
| 1p21 | proposition | `Ethica.Pars1.prop_21_immediateShell` | 🟡 partial | GAP-26, GAP-27 | `prop_21_immediateShell` + `prop_21_eternal` (`Propositions3.lean`). Shell packaging: with the GAP-17 refinement `ImmediateInfiniteMode := Mode ∧ sequiturAbsolutaNatura`, a mode following from an attribute's absolute nature is definitionally an immediate infinite mode — the demonstratio's 'Nota hoc idem esse affirmandum de quacunque re quæ in aliquo Dei attributo ex Dei absoluta natura necessario sequitur' at vocabulary level. Eternal half: `prop_21_eternal` — the §5 persistence hypothesis `hpersist` (sequiturAbsolutaNatura → involvesExistence; the demonstratio's reductio 'ultra limites durationis ideæ Dei cogitatio sine idea Dei existere debebit … contra hypothesin' presupposes that a necessary consequence of an eternally-existing nature cannot lapse) composed with A32 (Def. VIII bridge, `.mpr` direction) — GAP-27, A33-candidate; delivers essential-existence-eternity (the A32 flattening caveat applies). Infinite half ('infinita'): no encoding — no cardinality machinery for modes (`finitumInSuoGenere` is substance-relativised via GAP-2's `sameNature`, so its negation is vacuously true of modes; `absolutelyInfinite` is Def. VI's, God's predicate) — GAP-26 (GAP-8a/18 family). |
| 1p22 | proposition | `Ethica.Pars1.prop_22_mediateShell` | 🟡 partial | GAP-26, GAP-27 | `prop_22_mediateShell` + `prop_22_eternal` (`Propositions3.lean`). Demonstratio: 'Hujus propositionis demonstratio procedit eodem modo ac demonstratio præcedentis' — the mediate companion, same shape as P21. Shell: `MediateInfiniteMode := Mode ∧ sequiturModificato` (GAP-17 refinement; `sequiturModificato` = P22's 'quatenus modificatum est', new `CausalWorld` field, row ont-sequiturModificato). Modification-condition caveat: 'tali modificatione quæ et necessario et infinita per idem existit' constrains the *modifying* modification — folded into `sequiturModificato`'s intended reading (field doc, Causation.lean; the primitive must also serve P28's finite side, where the condition differs). Eternal half: `prop_22_eternal` under its own §5 hypothesis `hpersistMed` (kept separate from `hpersist` — independent bridges) composed with A32 — GAP-27, A33-candidate sibling. Infinite half — GAP-26. |
| 1p23 | proposition | `Ethica.Pars1.prop_23_extensional` | 🟡 partial | GAP-26, GAP-28 | `prop_23_extensional` (`Propositions3.lean`) — the extensional converse that justifies the infinite-mode shells' extensional reading (the Ontology2.lean GAP-17 note): every mode whose existence is eternal lands in `ImmediateInfiniteMode x ∨ MediateInfiniteMode x`. Antecedent reading: 'necessarily exists and infinite' qua the demonstratio's own Def. VIII identification ('in infinitatem et necessitatem existentiæ sive (quod per definitionem 8 idem est) æternitatem exprimere') mechanises as `Mode x ∧ Eternal x`; the 'infinitus' conjunct itself is unencoded — GAP-26. The demonstratio's leap from conceived-through-God (P15, mechanised) to follows-from-an-attribute, immediately or mediately (P21/P22), is the explicit §5 hypothesis `hextcover` — GAP-28, A34-candidate; the theorem is the definitional shell packaging of its disjunction. |
| 1p24 | proposition | `—` | ⏳ deferred |  | Depends on Def. I + Prop. XV. |
| 1p25 | proposition | `—` | ⏳ deferred |  | Depends on Prop. XV + XXIV. |
| 1p26 | proposition | `—` | ⏳ deferred |  | Depends on Prop. XXV. |
| 1p27 | proposition | `—` | ⏳ deferred |  | Depends on Prop. XXVI. |
| 1p28 | proposition | `—` | ⏳ deferred |  | **Crucial for finite mode causation; this is what review §3.1 protects.** |
| 1p29 | proposition | `—` | ⏳ deferred |  | Depends on Prop. XXV–XXVIII. |
| 1p30 | proposition | `—` | ⏳ deferred |  | Depends on A6 + Pars II prerequisites. |
| 1p31 | proposition | `—` | ⏳ deferred |  | Pars II territory. |
| 1p32 | proposition | `—` | ⏳ deferred |  | Pars II territory. |
| 1p33 | proposition | `—` | ⏳ deferred |  | Depends on Prop. XVI + XXVI–XXIX. |
| 1p34 | proposition | `—` | ⏳ deferred |  | Depends on Prop. XI + XX. |
| 1p35 | proposition | `—` | ⏳ deferred |  | Depends on Prop. XXXIV. |
| 1p36 | proposition | `—` | ⏳ deferred |  | Depends on Prop. XXIX + XXV. |

---

**Tally** (the "fully mechanised" count excludes theorems that are
direct invocations of a Section III commitment axiom; it reflects
the post-GAP-10 closure and the Prop. IV expansion):

- ✅ **4 mechanised in the substantive sense** (with one qualifier
  on Prop. IV — see row note: both-modes case is structurally
  captured but information-free internally; mixed-category cases
  exceed Spinoza's textual scope) —
  - **II** (`prop_2_distinctSubstancesShareNothing` Della-Rocca
    form + `prop_2_via_def3` Spinoza-textual form, both 1–3 lines);
  - **IV** (`prop_4_partition` + `prop_4_distinguishedByAttributesOrCategory`,
    proves both the substance/mode partition and the four-case
    distinguishability dichotomy — qualifier above);
  - **VI** (`prop_6_substanceNotProducedByAnother`, 5-line proof
    chaining Prop. III contrapositive + sameNature unfolding +
    A12); and
  - **X** (`prop_10_attributePerSe`, one-line invocation of A10, a
    Section I *definitional bridge*).
- 📜 **2 mechanised by direct invocation of a Section III
  commitment axiom** —
  - **V** (`prop_5_uniqueSubstancePerAttribute` = direct A12); and
  - **VII** (`prop_7_existenceBelongsToSubstance` = direct A13).
  Honest record: A12 *is* essentially Prop. V's content adopted as
  an axiom, and A13 *is* essentially Prop. VII's content adopted
  as an axiom (see `auxiliary_axioms.md` §III). The "proofs" are
  one-liners by design.
- 📜 **+ 1 mechanised by chaining three Section III commitment
  axioms** — **XIV** (`prop_14_onlyGodIsSubstance` consumes
  A12 + A14 + A15; structurally the most Section-III-heavy theorem
  in Pars I, with three commitments threaded through a single
  proof body). Sorry-free; A14 / A15 are now `Pars1Axioms` fields
  (post-§F.α promotion) but remain Section III metaphysical
  commitments per `auxiliary_axioms.md`.
- 📜 **+ 1 mechanised as direct invocation of a causal-layer
  Section III commitment** — **XVI** (`prop_16_exNecessitateDivinae`
  = direct A27, `CausalAxioms.ax_exNecessitateDivinae`; content claim
  only — the *infinita infinitis modis* cardinality clause is
  GAP-18).
- 📜 **+ 1 mechanised under an explicit §5 hypothesis composed with
  A27** — **XVI Corollary I** (`prop_16c1_efficientCause`; the
  sequitur → efficient-`Cause` bridge is uncommitted — GAP-21).
- 📜 **+ 1 mechanised as a short chain of committed commitments —
  the eternity pair** — **XIX** (`prop_19_godAndAttributesEternal`:
  A13 (Section III) + A10/A8 (Section I) + A32 (`ax_eternal_iff_involvesExistence`,
  the new Section I Def. VIII bridge; the attribute half rides the
  attribute-as-essence route A10 + A8 + A13 + A32 — exactly the
  *demonstratio*'s Def. IV → P10 → P7 → D8 chain) and **XX**
  (`prop_20_existenceEssence` = A11 instantiated on the named God;
  the existence–essence identity in Def. I's clause vocabulary; the
  *causa sui* full form `prop_20_godIsCausaSui` is a direct A13).
  Corollary I of XX (`prop_20c1_existenceEternal`) is proved; P19
  has a Scholium, not corollaries (row 1p19n); XX Corollary II
  (immutabilia) is GAP'd — GAP-25, row 1p20c2.
- 📜 **+ 3 mechanised in the P21–P23 infinite-mode cluster (eternal halves under §5 hypotheses + definitional shell packaging)** — **XXI** (`prop_21_immediateShell` + `prop_21_eternal`: GAP-17 shell refinement, then the §5 persistence hypothesis (GAP-27, A33-candidate) + A32), **XXII** (`prop_22_mediateShell` + `prop_22_eternal`: 'eodem modo', mediate side, own `hpersistMed` + A32), and **XXIII** (`prop_23_extensional`: shell packaging of the §5 extensional-coverage hypothesis — GAP-28, A34-candidate). The 'infinita' halves have **no encoding** — GAP-26 (the GAP-8a/18 cardinality family). New vocabulary: `sequiturModificato` (GAP-17's mediate-side primitive; both infinite-mode shells refined per the resolution path).
- 🟡 **7 partial** — I (disjointness only — GAP-6 / Prop. I
  priority requires `conceptualDep` at modal layer), III
  (substance-restricted — general form awaits modal layer's
  `hasAttribute`), VIII (not-finite form only; absolutely-infinite
  reading awaits GAP-8a / cardinality), XV (both conjuncts proved in
  the demonstrated base-layer reading; the strong modal conceivability
  reading — GAP-19), XVI (content claim via A27; cardinality
  clause — GAP-18), XVII (the 'a nemine coactus' half proved
  hypothesis-free, row 1p17b; the acting half rides A27 + the GAP-21
  bridge), and XVIII (the immanent half via P15 + P16c1 machinery
  under the GAP-21 bridge + the GAP-24 coverage bridge; the 'non vero
  transiens' half proved hypothesis-free, row 1p18b) — plus, from the P21–P23 cluster: XXI (eternal half under `hpersist` — GAP-27; 'infinita' — GAP-26), XXII (eternal half under `hpersistMed` — GAP-27; 'infinitum' — GAP-26), and XXIII (shell packaging under `hextcover` — GAP-28; 'infinitus' — GAP-26).
- ⏳/🚫 **17 deferred or blocked** (P19, P20 and P21–P23 leave the deferred pool; P20 Corollary II enters it as GAP-25).

Prop. XI (announced first big payoff) needs more than GAP-8a
closure: see Prop. XI row note above.

### Section III axiom utilization

How load-bearing is each Section III commitment across the project?

| Axiom | Used in (theorems / corollaries)                              | Cost-per-axiom note |
|-------|---------------------------------------------------------------|---------------------|
| A12   | `prop_4_distinguishedByAttributesOrCategory` (direct), `prop_5` (direct), `prop_6` (direct, combined with Prop. III contrapositive `cause_implies_sameNature`), `prop_8` (direct), `prop_14` (direct, combined with A14 + A15) | **Most load-bearing** — used directly in 5 propositions. |
| A13   | `prop_7` + corollaries `prop_7_natureRequiresExistence`, `prop_7_substanceIsCausaSui`; the eternity pair — `prop_19_godEternal` / `prop_19_attributesEternal` (via the attribute-as-substance lift), `prop_20_godIsCausaSui`, `prop_20c1_existenceEternal`, and the modal re-derivation `Modal.prop_19_god_necExists` | Single proposition + 2 corollaries + the P19/P20 eternity pair + 1 modal re-derivation. |
| A14   | `prop_14` only                                                | **Point-purpose** — committed for one theorem. |
| A15   | `prop_14` only                                                | **Point-purpose** — committed for one theorem. |
| A27   | `prop_16` (direct), `prop_16c2` (direct), `prop_16c1` (transitive, combined with the GAP-21 explicit hypothesis), `prop_17_deusAgit` (transitive, via the prop_16c1 machinery), `prop_18_causaImmanens` (transitive, via the prop_16c1 machinery + the GAP-24 coverage bridge) | Single proposition + 2 corollaries + 2 downstream propositions; carries only the content claim — cardinality is GAP-18. |

Bennett-line reading note: A12 earns its keep across the project,
but A14 and A15 are committed for a single proposition each.
Bennett-leaning readers can drop A14 + A15 to recover the partial
state at the cost of losing Prop. XIV; A12 cannot be dropped
without losing four propositions including Prop. V's
mechanisation altogether.

P21–P23 (rows 1p21–1p23) add **no new Section III commitments**: the P21/P22 persistence premises and the P23 coverage premise are §5 explicit hypotheses (`hpersist` / `hpersistMed` / `hextcover`; GAP-27 / GAP-28, A33- and A34-candidates), not typeclass fields — promoted only if downstream needs them unconditionally. The cluster consumes no existing Section III axiom either; its eternal halves ride A32 (Section I) over the §5 hypotheses.

---

## Corollaries (proved + planned)

| id | kind | lean ref | status | gaps | notes |
|----|------|----------|--------|------|-------|
| 1p15b | corollary | `Ethica.Pars1.prop_15_nihilSineDeo` | 🟡 partial | GAP-19 | Second conjunct of Prop. XV, mechanised as the contrapositive of `prop_15_omneInDeo` (`¬ ∃ x, ¬ InGod hexists x`) — exactly what the *demonstratio* derives from the A1 partition; registered separately for the coverage audit, not a Spinozistic corollary. The strong modal reading (conceivability of the non-existent without God) exceeds the base vocabulary — GAP-19; no fake encoding attempted. |
| 1p15c1 | corollary | `—` | ⏳ deferred | GAP-20 | Omnipresence corollary read off P15's scholium ('Deus est omnipraesens'). Textual note: the phrase occurs in neither source file — the scholium states 'materia ubique eadem est' and 'Omnia inquam in Deo sunt'. The cheap monist reading (omnipresent = everything is in God) is exactly `prop_15_omneInDeo` (restatement, not corollary); the locative reading needs place/location vocabulary `EthicaWorld` lacks — GAP-20. |
| 1p17b | corollary | `Ethica.Pars1.prop_17_noExternalConstraint` | ✅ mechanised |  | Audit row (the 1p15b pattern): the 'a nemine coactus' half of Prop. XVII, proved hypothesis-free — no cause external to God can determine or constrain his acting. Encoding: 'c determines God to act' as `Cause c (god hexists)` (the determination relation of Def. VII's 'ab alio determinetur'), 'external to God' as `¬ InGod hexists c`. Registered separately for the coverage audit, not a Spinozistic corollary. |
| 1p17c1 | corollary | `Ethica.Pars1.prop_17c1_noIncitingCause` | 🟡 partial | GAP-22 | `prop_17c1_noIncitingCause` (`Propositions2.lean`): every cause of God's acting is God himself — `∀ c, Cause c (god hexists) → c = god hexists`. Encoding: a cause inciting God to act, extrinsically or intrinsically, other than the perfection of his own nature = `Cause c (god hexists)` with `c ≠ god hexists`. The extrinsic half is free (P15); the intrinsic half — no mode of God causes God — is supplied as the explicit `hnoModeCause` hypothesis (an A29-candidate in §5 form; GAP-22's resolution path prices exactly this missing commitment: mode→substance causation unconstrained by design, `Cause` not assumed acyclic). |
| 1p17c2 | corollary | `Ethica.Pars1.prop_17c2_godIsFree` | 🟡 partial | GAP-9, GAP-23 | `prop_17c2_godIsFree` (`Propositions2.lean`) — positive half: `Free (god hexists)` under the explicit `hD7bridge` hypothesis (`∀ s, Substance s → freelyExistent s`, an A30-candidate reading A13 / P7's substance-involves-existence in Def. VII's vocabulary). `Free` is a thin alias over the unconstrained `freelyExistent` primitive (GAP-9), so even 'God is free' is not derivable from the committed register — GAP-23. The *cause* half of 'causa libera' is additionally blocked by GAP-21 (nothing forces `caditIntellectumInfinitum` to be inhabited). |
| 1p17c2b | corollary | `Ethica.Pars1.prop_17c2_soleFreeCause` | 🟡 partial | GAP-23 | Uniqueness half (the *solum*): `∀ x, Free x → x = god hexists` under the explicit `hD7only` hypothesis (`∀ x, freelyExistent x → Substance x` — freedom is substance-exclusive, excluding freely-existent modes); P14 then routes every free thing to the named god (the Elwes demonstratio's 'per Prop. xi. and Prop. xiv., Coroll. i.'). Unconditioned uniqueness GAP'd — GAP-23. |
| 1p17s | corollary | `—` | ⏳ deferred |  | P17 scholium — not formalised (row registered for visibility, the 1p15c1 pattern): the 'God could have refrained' triangle argument, the omnipotence claim ('Dei omnipotentia actu ab æterno fuit et in æternum in eadem actualitate manebit'), and the intellect/will *canis* passage ('canis, signum cæleste et canis, animal latrans') are carried as a structured doc comment in `Propositions2.lean` with exact quotes. The intellect/will fragment is GAP-16-adjacent (thin-alias `Intellect` / `Will`); the promised argument lands below P29. |
| 1p18b | corollary | `Ethica.Pars1.prop_18_noTransientEffect` | ✅ mechanised |  | Audit row (the 1p15b / 1p17b pattern): the 'non vero transiens' half of Prop. XVIII, proved hypothesis-free — `∀ x, Cause (god hexists) x → InGod hexists x`; P15 makes the outside-of-God class empty, so no transient divine causation exists. The monism alone closes this half, which is why the P18 statement collapses to 'all divine causation is immanent'. Registered separately for the coverage audit, not a Spinozistic corollary. |
| 1p19a | corollary | `Ethica.Pars1.prop_19_godEternal` | ✅ mechanised |  | Audit half (the 1p17b pattern): the first conjunct of Prop. XIX — God is eternal. `prop_19_godEternal`: A13 (P7, substance involves existence) + A32 (D8 bridge, auxiliary_axioms.md §I) on the named God. Registered separately for the coverage audit. |
| 1p19b | corollary | `Ethica.Pars1.prop_19_attributesEternal` | ✅ mechanised |  | Second conjunct of Prop. XIX — every attribute of God is eternal. `prop_19_attributesEternal`: the attribute-as-essence reading is fully committed — A10 (P10: attribute per se conceived) + A8 lift the attribute to a full `Substance` (Def. III), A13 (P7) gives `involvesExistence`, A32 (D8) gives `Eternal`. This is exactly the *demonstratio*'s Def. IV → P10 → P7 → D8 chain; stronger than the text (holds of every attribute of every substance), noted in the docstring. |
| 1p19n | corollary | `—` | ⏳ deferred |  | Scholium of Prop. XIX — quoted structurally (`Propositions2.lean`), not formalised. Content: God's existence, like his essence, is an eternal truth (formalised as P20 Corollary I, row 1p20c1); the cross-reference to the *Principles of Cartesian Philosophy* xix proof is quotation, not mechanisation. Latin/elwes: scholium anchor, no corollary idiom in the source (P19 has a scholium, not corollaries). |
| 1p20b | corollary | `Ethica.Pars1.prop_20_godIsCausaSui` | ✅ mechanised |  | Audit half: the *causa sui* full form of the existence–essence identity — `causaSui (god hexists)` (A13 on the named God). The half that feeds P21+ (the attributes express an existence-explaining essence). |
| 1p20c1 | corollary | `Ethica.Pars1.prop_20c1_existenceEternal` | ✅ mechanised |  | Corollary I of Prop. XX — `prop_20c1_existenceEternal`: `involvesExistence (god hexists) ∧ Eternal (god hexists)` (A13 + A32). 'Eternal truth' as a truth-predicate needs Pars II (A6 idea/ideatum); the mechanised content is the eternity claim about God's existence itself, which is the corollary's load-bearing content. |
| 1p20c2 | corollary | `—` | ⏳ deferred | GAP-25 | Corollary II of Prop. XX — GAP'd, not mechanised. 'Immutabilia' needs change/duration machinery: a mutation-in-respect-to relation (`changesInRespectTo`, or modal world-relative mutation) connected to `Eternal`/`involvesExistence`; no committed axiom does this. The cheap modal route (`∀ w, Eternal (god)`) would restate P19/P20's world-invariance, not unchangeability — GAP-25. P20 itself is mechanised, so the corollary is one primitive short of provable. |
| 1p21a | corollary | `Ethica.Pars1.prop_21_eternal` | 🟡 partial | GAP-26, GAP-27 | Audit half (the 1p19a pattern): the *eternal* half of Prop. XXI — `prop_21_eternal`: the §5 persistence hypothesis `hpersist` (`∀ x, sequiturAbsolutaNatura x → involvesExistence x`; the demonstratio's reductio presupposes that a necessary consequence of an eternally-existing nature cannot lapse) composed with A32 (Def. VIII bridge) — GAP-27, A33-candidate; delivers essential-existence-eternity (the A32 flattening caveat applies). The 'infinita' half has no encoding — GAP-26 (row 1p21). |
| 1p22a | corollary | `Ethica.Pars1.prop_22_eternal` | 🟡 partial | GAP-26, GAP-27 | Audit half (the 1p19a pattern): the *eternal/necessarily-exists* half of Prop. XXII — `prop_22_eternal`: 'eodem modo ac demonstratio præcedentis' — the §5 persistence hypothesis `hpersistMed` (mediate side; kept separate from `hpersist` — independent bridges) composed with A32 — GAP-27, A33-candidate sibling. The 'infinitum' half has no encoding — GAP-26 (row 1p22). |
| 1p2c1 | corollary | `Ethica.Pars1.prop_2_via_def3` | ✅ mechanised |  | Alternative mechanisation of Prop. II (Spinoza-textual form via A5ₛ, in `Causation.lean`); anchored to Prop. II's statement. Registered under Prop. II for the coverage audit — not a separate Spinozistic corollary. |
| 1p2c2 | corollary | `Ethica.Pars1.prop_2_forms_equivalent` | ✅ mechanised |  | Documentation alias recording the bridge between Prop. II's two readings (`¬ sameNature` ↔ `¬ intelligibleThrough`); infrastructure, not a Spinozistic corollary. |
| 1p2c3 | corollary | `Ethica.Pars1.sameNature_symm` | ✅ mechanised |  | Helper lemma: symmetry of `sameNature` (Causation.lean); infrastructure for Prop. III, not a Spinozistic corollary. Latin/elwes null: no direct source anchor. |
| 1p3c1 | corollary | `Ethica.Pars1.prop_3_noCommonNoCause_symm` | ✅ mechanised |  | Symmetric corollary of Prop. III (Causation.lean); Spinoza states Prop. III without privileging a direction. |
| 1p3c2 | corollary | `Ethica.Pars1.cause_implies_sameNature` | ✅ mechanised |  | Contrapositive of Prop. III (both substances, `Cause x y` ⇒ `sameNature x y`); infrastructure lemma consumed by Prop. VI. |
| 1p4c1 | corollary | `Ethica.Pars1.prop_4_distinguishedByAttributesOrCategory` | ✅ mechanised |  | Full distinguishability form of Prop. IV (four-case dichotomy); see row 1p4's note for the information-asymmetry and mixed-category qualifiers. |
| 1p6c1 | corollary | `—` | ⏳ deferred |  | Corollary of Prop. VI (source text only; not yet formalised — content partly present in Prop. VII's demonstration chain). |
| 1p7c1 | corollary | `Ethica.Pars1.prop_7_natureRequiresExistence` | ✅ mechanised |  | Prop. VII corollary: the *natureRequiresExistence* form, recovered via A11 (**first load-bearing use of A11**). Anchored to Def. I, whose second clause is the corollary's content. |
| 1p7c2 | corollary | `Ethica.Pars1.prop_7_substanceIsCausaSui` | ✅ mechanised |  | Prop. VII corollary: every substance is *causa sui* (full Def. I form). Anchored to Def. I. |
| 1p8c1 | corollary | `—` | ⏳ deferred |  | Corollary of Prop. VIII (source text only; not yet formalised). |
| 1p14c1 | corollary | `—` | ⏳ deferred |  | Corollary I of Prop. XIV (source text only; not yet formalised — God's uniqueness). |
| 1p14c2 | corollary | `—` | ⏳ deferred |  | Corollary II of Prop. XIV (source text only; not yet formalised). |
| 1p16c1 | corollary | `Ethica.Pars1.prop_16c1_efficientCause` | 🟡 partial | GAP-21 | `prop_16c1_efficientCause` (`Propositions2.lean`) — proved under an explicit `hbridge` hypothesis (`∀ x, sequiturAbsolutaNatura x → Cause (god hexists) x`) composed with A27, per the hypothesis-premise discipline (gaps.md §5): no committed axiom links the follows-from relation to `Cause` (the order-of-reasons/order-of-causes identification — Curley/Della Rocca central, Bennett 1984 §19 flags the step). Committing the bridge would be A28-candidate — GAP-21. |
| 1p16c2 | corollary | `Ethica.Pars1.prop_16c2_causePerSe` | 🟡 partial | GAP-17 | `prop_16c2_causePerSe` (`Propositions2.lean`): `∃ g, IsGod g ∧ ∀ x, caditIntellectumInfinitum x → sequiturAbsolutaNatura x` (via `god` + A27). The *per se* half is carried by `sequiturAbsolutaNatura` itself — following from the absolute nature (essence), not a modification. The *non vero per accidens* half needs the contrast relation (`sequiturModificato`, the mediate-mode side of GAP-17) to say what per-accidens causation would be — interpretive, not mechanised; GAP-17. The causation claim itself rides on the sequitur↔Cause identification priced at GAP-21 (row 1p16c1). |
| 1p16c3 | corollary | `—` | ⏳ deferred | GAP-22 | Corollary III of Prop. XVI — GAP'd, not mechanised. 'Absolutely first cause' needs causal-order machinery the encoding lacks: the candidate encoding `¬ ∃ c, Cause c (god hexists)` is NOT derivable (A4ₛ/A5ₛ are substance-restricted so mode→substance causation is left unconstrained by design — review §3.1 / row 1p28 — and `Cause` is not assumed acyclic). Resolution path: acyclic/modal-layer causal priority, or an A29-candidate ('nothing causes a `causaSui` thing') — GAP-22. |

---

## Ontology extensions (P15–P36 arc)

| id | kind | lean ref | status | gaps | notes |
|----|------|----------|--------|------|-------|
| ont-god | vocabulary | `Ethica.Pars1.god` | ✅ mechanised |  | `god hexists` — the unique substance of Pars I, named. Witness extracted from an explicit existence hypothesis `∃ g, IsGod g` via `Classical.choice` (Prop. XI's existence content is deferred — row 1p11; hypothesis-premise discipline per gaps.md §5, so **no new axiom**). Uniqueness is exactly `prop_14_onlyGodIsSubstance`'s content (anchor 1p14 / 1p14c1). |
| ont-god_isGod | vocabulary | `Ethica.Pars1.god_isGod` | ✅ mechanised |  | Helper of [ont-god]: `IsGod (god hexists)` via `Classical.choose_spec`. Latin/elwes null: no direct source anchor. Anchor: ont-god. |
| ont-god_unique | vocabulary | `Ethica.Pars1.god_unique` | ✅ mechanised |  | Helper of [ont-god]: any `IsGod` coincides with the named witness — `prop_14_onlyGodIsSubstance` routed through `god`. Latin/elwes null: uniqueness content of Prop. XIV. Anchor: 1p14. |
| ont-InGod | vocabulary | `Ethica.Pars1.InGod` | ✅ mechanised |  | `InGod hexists x := inAnother x ∨ x = god hexists` — 'x is in God' (P15 statement). Self-inherence handled definitionally: the base `EthicaWorld` has no binary "in" (only unary `inItself`/`inAnother`), post-P14 monism reads `inAnother x` as "x is in God", and the identity disjunct carries God's own case (P15's demonstration includes God himself; Def. III: God is in se). Costs no axiom — nothing registered in auxiliary_axioms.md. |
| ont-god_isInGod | vocabulary | `Ethica.Pars1.god_isInGod` | ✅ mechanised |  | Self-inherence witness: God is in God, via the identity disjunct of `InGod`. Latin/elwes null: helper of [ont-InGod]. Anchor: 1p15. |
| ont-inGod_of_substance | vocabulary | `Ethica.Pars1.inGod_of_substance` | ✅ mechanised |  | Bridge: every substance is in God (substance case of P15) — `prop_14_onlyGodIsSubstance` routed through the named witness into `InGod`'s identity disjunct. Latin/elwes null: bridge lemma, no direct source anchor. Anchor: 1p14 / 1p15. |
| ont-NaturaNaturans | vocabulary | `Ethica.Pars1.NaturaNaturans` | ✅ mechanised |  | Natura naturans (P29 scholium): substance and the attributes of substance expressing eternal and infinite essence; Elwes glosses "in other words God … as a free cause" (per 1p14c1 + 1p17c2), so read post-P14 as `Substance x ∨ ∃ s, Substance s ∧ Attribute x s ∧ expressesEternalEssence x`. |
| ont-NaturaNaturata | vocabulary | `Ethica.Pars1.NaturaNaturata` | ✅ mechanised |  | Natura naturata (P29 scholium): the modes of God's attributes "in so far as they are considered as things which are in God, and which without God cannot exist or be conceived" — `NaturaNaturata hexists x := Mode x ∧ InGod hexists x`. God himself excluded (substance, not mode). The scholium's dropped follows-from clause is GAP-17-adjacent (see Ontology2.lean note): the primitive `sequiturAbsolutaNatura` now exists (`CausalWorld`, first step of GAP-17's resolution) and a future refinement could add the disjunctive follows-from reading once `sequiturModificato` lands. |
| ont-Intellect | vocabulary | `Ethica.Pars1.Intellect` | 🟡 partial | GAP-16 | 'x is intellect-in-act' (P31): Spinoza analyses intellect as "certum tantum modus cogitandi"; the thought-attribute decomposition awaits Pars II idea/ideatum machinery — GAP-16. Thin alias over `NaturaNaturata` (same shape as `Free`/`Constrained` under GAP-9). |
| ont-Will | vocabulary | `Ethica.Pars1.Will` | 🟡 partial | GAP-16 | 'x is will' (P31): co-listed with intellect in P31's statement ("ut et voluntas, cupiditas, amor etc."). Same GAP-16 caveat as [ont-Intellect]: thin alias over `NaturaNaturata` until the thought-attribute machinery distinguishes the modes of thought. |
| ont-ImmediateInfiniteMode | vocabulary | `Ethica.Pars1.ImmediateInfiniteMode` | 🟡 partial | GAP-17 | Immediate infinite mode (P21; P28 scholium): what follows directly from the absolute nature of an attribute of God. P23 gives the extensional side (every necessarily-and-infinitely existing mode is an infinite mode). **Refined per GAP-17's resolution path** (landed with P21–P23, once `sequiturModificato` made a two-sided refinement possible): shell is now `Mode x ∧ sequiturAbsolutaNatura x` — definitional, classification only (what an immediate infinite mode is), not that any exist or that they are infinite/eternal. Anchor theorem: `prop_21_immediateShell` (row 1p21); eternity: `prop_21_eternal` under GAP-27; infinitude: GAP-26. Still partial: the follows-from primitives are unconstrained beyond A27; `NaturaNaturata`'s dropped follows-from clause is deferred (GAP-17). |
| ont-MediateInfiniteMode | vocabulary | `Ethica.Pars1.MediateInfiniteMode` | 🟡 partial | GAP-17 | Mediate infinite mode (P22; P28 scholium's 'mediantibus his primis'): what follows from an attribute of God *as modified*. **Refined per GAP-17's resolution path** (landed with P21–P23): shell is now `Mode x ∧ sequiturModificato x` — definitional, classification only; existence/eternity is `prop_22_eternal` under GAP-27, infinitude GAP-26. P22's modification-condition flattening caveat lives on the `sequiturModificato` field doc (row ont-sequiturModificato). Still partial: primitives unconstrained beyond A27; `NaturaNaturata` refinement deferred (GAP-17). |
| ont-sequiturAbsolutaNatura | vocabulary | `Ethica.Pars1.sequiturAbsolutaNatura` | 🟡 partial | GAP-17 | `sequiturAbsolutaNatura x` — 'x follows from the absolute nature of God / of an attribute' (P16, P21, P28 scholium). Introduced per GAP-17's resolution path as a `CausalWorld` field (`Causation.lean`): **vocabulary, not an axiom**; the single substantive constraint is A27 (`ax_exNecessitateDivinae`, row aux27). Partial: unconstrained except via A27. GAP-17's shell refinement landed with P21–P23 (`ImmediateInfiniteMode := Mode ∧ sequiturAbsolutaNatura`; the mediate counterpart `sequiturModificato`, row ont-sequiturModificato, makes the pair two-sided); what remains open in GAP-17 is constraint coverage on both primitives and the deferred `NaturaNaturata` refinement. |
| ont-CaditIntellectumInfinitum | vocabulary | `Ethica.Pars1.caditIntellectumInfinitum` | 🟡 partial | GAP-18 | `caditIntellectumInfinitum x` — 'x can fall within the sphere of an infinite intellect' (P16's own gloss of 'infinita infinitis modis'). Introduced as a `CausalWorld` field (`Causation.lean`) deliberately *separate* from `sequiturAbsolutaNatura`: Spinoza asserts an implication between the two (A27 = Prop. XVI's content), not an identity — collapsing them would make Prop. XVI empty. Partial: primitive is unconstrained except via A27; the 'infinite ways' dimension (diversity of modes of following) is unexpressed — GAP-18. |
| ont-sequiturModificato | vocabulary | `Ethica.Pars1.sequiturModificato` | 🟡 partial | GAP-17 | `sequiturModificato x` — 'x follows from an attribute of God as modified' (P22's 'quatenus modificatum est'; P28 scholium's 'alia mediantibus his primis'). Mediate-side counterpart of `sequiturAbsolutaNatura`; second step of GAP-17's resolution path, introduced alongside P21–P23 so both infinite-mode shells could refine (`MediateInfiniteMode := Mode ∧ sequiturModificato`; the pair refinement was withheld until both primitives existed — one-sided refinement would be extensionally wrong). **Vocabulary, not an axiom** — no substantive constraint is committed on it (P22's content is §5-hypothesised: GAP-27/28). Flattening caveats (field doc, Causation.lean): unary over things — the modified attribute is an implicit existential; the modification's necessary-and-infinite existence is intended reading, not type-enforced (must also serve P28's finite side). |

---

## Modal layer (`Ethica/Pars1/ModalForm.lean`)

| id | kind | lean ref | status | gaps | notes |
|----|------|----------|--------|------|-------|
| mprop_1_priority | modal | `Ethica.Pars1.Modal.prop_1_priority` | ✅ mechanised | GAP-6 | Modal-layer Prop. I priority form: under A16/A17-candidate `ConceptualDepAxioms` (`ModalForm.lean`). Latin/elwes null: no direct source anchor — statement is the modal-layer reading (*prior natura* as asymmetric `conceptualDep`) of Prop. I. Anchor: 1p1. |
| msubstance_exists_at_every_world | modal | `Ethica.Pars1.Modal.substance_exists_at_every_world` | ✅ mechanised |  | Modal A13: every substance exists at every world — A13 + A18 (`ax_involvesExistence_iff_necExists`). Latin/elwes null: no direct source anchor — modal-layer counterpart of A13. Anchor: 1p7. |
| mprop_5_demote_via_PSR_all_attributes | modal | `Ethica.Pars1.Modal.prop_5_demote_via_PSR_all_attributes` | ✅ mechanised |  | Partial demote of A12 via A22 (`PSRSubstance`): substances sharing **all** attributes are identical; full A12 is NOT derivable (kernel-level witness `A12CounterModel`). Latin/elwes null: demote-attempt experiment, no direct source anchor. Anchor: 1p5. |
| mprop_7_demote_via_PSR | modal | `Ethica.Pars1.Modal.prop_7_demote_via_PSR` | ✅ mechanised |  | Full demote of A13 via A23 (`PSRSelfCause`) + A18 + A3-first-clause — modal translation at equal strength, not a reduction. Latin/elwes null: demote-attempt experiment, no direct source anchor. Anchor: 1p7. |
| mprop_A14_demote_via_PSR | modal | `Ethica.Pars1.Modal.prop_A14_demote_via_PSR` | ✅ mechanised |  | Full demote of A14 via A24 (`PSREssencePerception`) — trivial redescription at equal strength. Latin/elwes null: demote-attempt experiment, no direct source anchor. Anchor: aux14. |
| mprop_A15_demote_via_decomposition | modal | `Ethica.Pars1.Modal.prop_A15_demote_via_decomposition` | ✅ mechanised |  | A15 demote via A25 (plenitude) + A26 (god uniqueness) jointly — decomposition, not reduction; plenitude alone fails (`A15CounterModel`). Latin/elwes null: demote-attempt experiment, no direct source anchor. Anchor: aux15. |
| mprop_19_god_necExists | modal | `Ethica.Pars1.Modal.prop_19_god_necExists` | ✅ mechanised |  | Modal P19 (necessary existence): every God exists at every world — `IsGod g` → `Substance g` (A13) → A18 → `∀ w, existsAt g w`; mirrors `substance_exists_at_every_world`. Latin/elwes null: no direct source anchor — the S5 reading of P19's *demonstratio* ('Deus … est substantia quæ necessario existit'). Anchor: 1p19. |
| mprop_19_god_eternal_iff_necExists | modal | `Ethica.Pars1.Modal.prop_19_god_eternal_iff_necExists` | ✅ mechanised |  | Modal P19 (eternity form): `eternal g ↔ ∀ w, existsAt g w` — the composition of A32 (base D8 bridge) with A18 (S5 bridge). No new modal commitment; the composed Section I bridges carry the whole content. Latin/elwes null: no direct source anchor. Anchor: 1p19. |
| mprop_20_existenceEssenceUnity | modal | `Ethica.Pars1.Modal.prop_20_existenceEssenceUnity` | ✅ mechanised |  | Modal P20 (existence–essence unity): for God, `involvesExistence g ↔ ∀ w, existsAt g w` — the A18 biconditional instantiated on God; the 'necessarily, in every world' reading of the identity that the base layer encodes via A11 (`prop_20_existenceEssence`). `Pars1Axioms`-free (A18 needs only the modal-existence layer). Latin/elwes null: no direct source anchor. Anchor: 1p20. |

---

## Models (`Ethica/Pars1/Models/`)

| id | kind | lean ref | status | gaps | notes |
|----|------|----------|--------|------|-------|
| model-singleSubstance | model | `—` | ✅ mechanised |  | Consistency witness; S5 modal collapse (`Ethica/Pars1/Models/SingleSubstance.lean`, `Unit` × `Unit`). Full `Pars1Axioms` + `CausalAxioms` + all six modal-layer instances. Bridges A18/A19/A20/A21 discharge trivially; A16/A17 hold vacuously. Prop. XIV applies. Latin/elwes null: model, no source anchor. |
| cmtwosubst_falsifies_A15 | model | `Ethica.Pars1.Models.TwoSubstance.twosubst_falsifies_A15` | ✅ mechanised |  | Two-substance Bennett-line bench (`Ethica/Pars1/Models/TwoSubstance.lean`, `EthicaWorld` only): A15 falsifier (post-promotion) via `twosubst_falsifies_A15`. Cannot carry a `Pars1Axioms` instance — the correct migration outcome. Latin/elwes null: model, no source anchor. |
| model-multiWorld | model | `—` | ✅ mechanised |  | Multi-world A18 bridge-bite witness (`Ethica/Pars1/Models/MultiWorld.lean`; `Thing := necessary \| contingent`, `World := w0 \| w1`). A18 fires non-vacuously on the `False ↔ False` branch. Does **not** exercise A19/A20/A21. Latin/elwes null: model, no source anchor. |
| cmA12_falsified | model | `Ethica.Pars1.Models.Counterexamples.A12CounterModel.A12_falsified` | ✅ mechanised |  | A12 counter-model (Bennett-line evidence #1, `Models/Counterexamples.lean` `A12CounterModel`): 4-element all-substance world; `StatedAxioms` + `PSRSubstance` satisfied, A12 falsified. Kernel-level hard fact that full A12 is not derivable from the stated register + PSR. Latin/elwes null: model, no source anchor. |
| cmg1_IsGod | model | `Ethica.Pars1.Models.Counterexamples.A15CounterModel.g₁_IsGod` | ✅ mechanised |  | Helper theorem of `A15CounterModel` (`Models/Counterexamples.lean`): `T.g₁` is a god. Latin/elwes null: model-internal lemma, no source anchor. |
| cmg2_IsGod | model | `Ethica.Pars1.Models.Counterexamples.A15CounterModel.g₂_IsGod` | ✅ mechanised |  | Helper theorem of `A15CounterModel` (`Models/Counterexamples.lean`): `T.g₂` is a god. Latin/elwes null: model-internal lemma, no source anchor. |
| cmplenitude_holds | model | `Ethica.Pars1.Models.Counterexamples.A15CounterModel.plenitude_holds` | ✅ mechanised |  | `A15CounterModel` satisfies plenitude (each god is its own attribute-bearer) while A15 fails — plenitude alone cannot deliver A15. Latin/elwes null: model-internal lemma, no source anchor. |
| cmA15_falsified | model | `Ethica.Pars1.Models.Counterexamples.A15CounterModel.A15_falsified` | ✅ mechanised |  | A15 counter-model (Bennett-line evidence #2, `Models/Counterexamples.lean` `A15CounterModel`): 3-element all-substance world; `StatedAxioms` + plenitude satisfied, A15 falsified. Kernel-level hard fact. Latin/elwes null: model, no source anchor. |
| model-multiAttribute | model | `—` | ⏳ deferred |  | Planned future bench `Models/MultiAttribute.lean` (not started). Latin/elwes null: model, no source anchor. |
| model-prop3BiteTest | model | `—` | ⏳ deferred |  | Prop. III bite-test bench (not started): non-identity `Cause` exercising A4ₛ + A5ₛ contrapositively; current TwoSubstance uses identity-restricted `Cause` so doesn't exercise A4ₛ+A5ₛ. Latin/elwes null: model, no source anchor. |

---

## Cross-layer formalisations

The methodological note in `Definitions.lean` advertises three
formalisations of Pars I — base FOL, modal S5, categorical / topos.

| Layer       | Status | File (planned)              |
|-------------|--------|------------------------------|
| Base FOL    | 🟡     | `Ethica/Pars1/*` (this work) |
| Modal S5    | 🟡     | `Ethica/Pars1/ModalForm.lean` — fully connected scaffold with all four demote attempts executed. Bridges A18/A19/A20/A21, candidates A16/A17 (Prop. I priority), Section III commitments A22 (PSR-substance), A23 (PSR-self-cause), A24 (PSR-essence-perception), A25/A26 (PSR-plenitude + god-uniqueness). **A18 load-bearing**: `substance_exists_at_every_world` proves `Substance s → ∀ w, existsAt s w` via A13 + A18. **A12 demote (Della Rocca route)**: `prop_5_demote_via_PSR_all_attributes` proves *partial* A12 (all-shared-attributes → identity) from A22; the full any-shared-attribute reading is **NOT** derivable — witnessed at kernel level by `A12CounterModel` and the `A12_falsified` theorem in `Models/Counterexamples.lean`. **A13 demote (modal translation)**: `prop_7_demote_via_PSR` delivers full A13 via A23 + A18 + A3-first-clause; equal-strength translation, not reduction. **A14 demote (essence-perception)**: `prop_A14_demote_via_PSR` delivers full A14 via A24 — trivial redescription modulo `Attribute` unfolding. The genuine universality clause that resists PSR demote is A15, not A14. **A15 demote (decomposition)**: `prop_A15_demote_via_decomposition` delivers A15 via A25 + A26 jointly; plenitude alone fails — witnessed by `A15CounterModel` and the `A15_falsified` theorem. **Demote taxonomy**: A12 (partial-only, irreducible), A13 (modal translation, equal strength), A14 (trivial redescription, equal strength), A15 (decomposition required, irreducible). **P19–P20 modal re-derivation**: `prop_19_god_necExists` (God exists at every world), `prop_19_god_eternal_iff_necExists` (A32 + A18 composition: eternal ↔ exists at every world), `prop_20_existenceEssenceUnity` (A18 on God: essential existence ↔ necessary existence) — no new modal commitment; the base A32 bridge plus A18 carry all three. The engineering separation forced by Lean's diamond inheritance — a typeclass-mechanism layering that treats attribute as a "basic and irreducible way of being" (Bennett 1984 §16, p. 61) — contrasts with the unified PSR-driven structure Della Rocca's reading would require. |
| Categorical | ⏳     | `Ethica/Pars1/CategoryForm.lean` (not started) |

