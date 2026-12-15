# Auxiliary Axioms Register — Spinoza's *Ethica* in Lean 4

This document catalogues every auxiliary axiom we have added to the
`Pars1Axioms`, `CausalAxioms` and `Pars2Comprehension` typeclasses
*beyond* Spinoza's seven (A1–A7) and beyond Pars II's stated A1'–A5'. Each auxiliary axiom is a commitment we make on
Spinoza's behalf where the source text leaves a step implicit; the
register's purpose is to put those commitments under a spotlight,
not hide them behind a `class`.

The closure protocol in `gaps.md` step 3 requires a corresponding
entry here for any auxiliary axiom introduced to discharge a `GAP`.
This file is the system of record for those entries.

The auxiliary axioms split into three qualitatively distinct
sections. Mixing them in one flat list hides the philosophical
weight differences:

- **Section I — Definitional bridges**. Make explicit the
  definitional or conceptual coextensions Spinoza uses tacitly. The
  commentary literature broadly accepts these are operative in the
  text; we make them machine-checkable. Light commitments.
- **Section II — Substantive promotions of `Pars1Axioms`
  placeholders (A4, A5)**. Promote Spinoza's own A1–A7 from `True`
  placeholders to substantive content within an extended typeclass.
  Currently A4 and A5 are promoted (A1, A2, A7 are already
  substantive in `Pars1Axioms`; A3 awaits the modal layer). A6 is
  promoted at Pars II strength — not as a `Pars1Axioms` field (Pars I
  has no idea vocabulary) but as the `Pars2Comprehension` field A45,
  §III.E below. Medium commitments.
- **Section III — Substantive metaphysical commitments**. Fill
  demonstrably-incomplete steps in Spinoza's *demonstrationes*.
  Commentary literature widely acknowledges these gaps; the axioms
  here are our considered reconstructions. **Heavy** commitments —
  swap a Section III axiom and you change the Spinoza system, not
  just its presentation.

---

# Section I — Definitional bridges

---

## A1ₑ — Exclusivity of *in se* and *in alio*

**Lean signature**:
```lean
ax1_exclusive : ∀ x : Thing, ¬ (inItself x ∧ inAnother x)
```

**Why we add it**: Spinoza's A1 (*Omnia, quae sunt, vel in se, vel
in alio sunt*) uses *vel… vel*, which in classical Latin can be
inclusive or exclusive. The Demonstrationes throughout Pars I
*assume* exclusivity (e.g. Prop. I's disjointness fragment uses it),
but Spinoza never asserts it as a separate axiom.

**Commentary**: We adopt the exclusive reading because the chain
of demonstrations in Pars I (P1, P4, P5) silently requires it.
Bennett 1984 §16 treats this exclusivity as a substantive
metaphysical commitment about ontological categories (substance
vs. mode), not a logical property of *vel*. We make the choice
visible at the axiom layer and document the alternative.

**Used by**: `prop_1_substanceDisjointFromModes`.

**Closes**: GAP-1.

---

## A8 — Ontological–conceptual parallelism (*in se* / *per se*), **restricted to non-attributes** (D23)

**Lean signature**:
```lean
ax_inItself_iff_perSeConceived :
  ∀ x : Thing, (¬ ∃ s : Thing, Attribute x s) → (inItself x ↔ perSeConceived x)
```

**Why we add it**: Def. III ("substance = in se est et per se
concipitur") pairs the ontological clause "in itself" with the
conceptual clause "per se conceived". Spinoza never asserts they
are coextensive; A1 + A2 alone do not force the iff. To prove the
substance/mode partition (Prop. IV), we need the bridge.

**Commentary**: This is a *PSR-flavoured* commitment. Della Rocca
2008 ch. 1–2 makes it constitutive (the Principle of Sufficient
Reason forces ontological dependence to track conceptual
dependence). Curley 1988 ch. 1 treats it as a tacit Spinozistic
principle. **Bennett 1984 §16 explicitly rejects the coextension** —
he argues self-existent items conceived through another are
logically possible and Spinoza simply assumes their absence.
Adopting A8 commits us to the Della Rocca / Curley reading.

**The restriction (D23, owner-approved).** A8 was unconditional
(`∀ x, inItself x ↔ perSeConceived x`) until D23. In that form the
`perSeConceived → inItself` half, combined with A10 (every attribute
is per se conceived), made every attribute a substance by inference:
`Attribute a s → perSeConceived a` (A10) `→ inItself a` (A8)
`→ Substance a` (Def. III) `→ ∃ b, Attribute b a` (A14)
`→ a = s` given A15 + A12. The 1p10 Scholium forbids precisely that
inference, verbatim: *"quamvis duo attributa realiter distincta
concipiantur hoc est unum sine ope alterius, non possumus tamen inde
concludere ipsa duo entia sive duas diversas substantias
constituere"* — "although two attributes may be conceived as really
distinct, i.e. one without the help of the other, we still cannot
infer from that that they constitute two beings or two different
substances." The biconditional is therefore withdrawn **for
attributes only**; every other thing keeps it. The restriction sits
at A8 rather than at `Substance` because Axiom 1 has everything
*in itself or in another* and Def. IV has an attribute *in* God, so
"conceived through itself" does not put an attribute in itself. The
hypothesis `¬ ∃ s, Attribute x s` is the weakest sufficient form,
chosen so that the interpretive question (are attributes also
substances?) stays open.

**Rejected alternative**: adding `Attribute x s → ¬ inItself x`
("attributes are not in themselves"). That picks the other side of a
contested reading: 1p4 and 1p19 identify God with his attributes via
*sive*, so if God is in himself his attributes are too, and the
literature has no consensus (SEP, "Spinoza's Theory of Attributes";
Shein 2009, §1.3–1.4, §1.8 — "astonishingly little agreement among
scholars"). D23 records both the change and the refusal.

**Used by**: `prop_4_partition`, `prop_15_omneInDeo` (both through a
`¬ ∃ s, Attribute x s` case split, since A10 supplies the per-se half
on the attribute side); no longer derivable through A8:
`prop_19_attributesEternal` (threads `inItself a` explicitly) and
`prop_31_modeNaturata` (threads `¬ ∃ s, Attribute x s` for the mode).

**Closes**: GAP-4 (in-half) for non-attributes. **GAP-49** is the
residual: plurality is permitted again, but whether any model
realizes two distinct attributes is still open.

---

## A9 — Ontological–conceptual parallelism (*in alio* / *per alio*)

**Lean signature**:
```lean
ax_inAnother_iff_conceivedThroughAnother :
  ∀ x : Thing, inAnother x ↔ conceivedThroughAnother x
```

**Why we add it**: The mode-side counterpart of A8.

**Commentary**: Same PSR caveat as A8.

**Used by**: `prop_4_partition`.

**Closes**: GAP-4 (alio-half).

### Quiet payoff of A8 + A9

A consequence not separately axiomatised but worth recording:
`perSeConceived` and `conceivedThroughAnother` are mutually exclusive
without a fresh axiom. The argument is one line —
A1ₑ gives `¬ (inItself x ∧ inAnother x)`; transferring through A8
and A9 gives `¬ (perSeConceived x ∧ conceivedThroughAnother x)`. So
introducing A8/A9 spares us a hypothetical "A2ₑ" exclusivity
counterpart for the conceptual side. Documented here so we do not
accidentally re-axiomatise it later.

---

## A10 — Attribute–substance identity-of-conception

**Lean signature**:
```lean
ax_attribute_perSe :
  ∀ a s : Thing, Attribute a s → perSeConceived a
```

**Why we add it**: Spinoza's Prop. X demonstration is one sentence:
"Attributum enim est id quod intellectus de substantia percipit
tanquam ejus essentiam constituens (per def. 4) adeoque (per def. 3)
per se concipi debet." The leap from "substance is per se
conceived" (Def. III) to "the *attribute* is per se conceived"
presupposes that conceiving substance under attribute `a` is
conceiving `a` itself.

**Commentary**: Della Rocca 2008 ch. 2 reads attributes as the
modes of conception under which substance is grasped, making this
identity definitional. Garrett *Spinoza on the Essence of the Human
Mind* treats it similarly. The hypothesis of A10 is the full
`Attribute a s` (which carries `Substance s`) rather than an
arbitrary `intellectPerceivesAsEssence s a`: the latter would be
over-strong, licensing the conclusion on spurious
essence-attributions.

**Used by**: `prop_10_attributePerSe`.

**Closes**: GAP-5.

---

## A11 — *Causa sui* clause-equivalence

**Lean signature**:
```lean
ax_causaSui_iff :
  ∀ x : Thing, involvesExistence x ↔ natureRequiresExistence x
```

**Why we add it**: Def. I — *Per causam sui intelligo id cujus
essentia involvit existentiam, sive id cujus natura non potest
concipi nisi existens* — joins two clauses with *sive*. Curley
1985 p. 408 reads *sive* here as *id est*: the second clause
re-expresses the first. We define `causaSui` as the first clause
only; A11 lets us recover the second on demand.

**Commentary**: Encoding `causaSui` as the *conjunction* of both
clauses would be a stronger commitment than *sive = id est* warrants.
The single-clause definition + bridging axiom A11 keeps the
definition aligned with the biconditional reading.

**Used by**: `prop_7_natureRequiresExistence` (corollary of Prop. VII;
the first load-bearing use of A11). Will also be used in Prop. XI's
aggregation.

---

## A32 — Eternity is essential existence (Def. VIII ↔ Def. I)

**Lean signature**:
```lean
ax_eternal_iff_involvesExistence :
  ∀ x : Thing, eternal x ↔ involvesExistence x
```

**Why we add it**: Def. VIII — *Per aeternitatem intelligo ipsam
existentiam, quatenus ex sola rei aeternae definitione necessario
sequi concipitur* — defines eternity as existence conceived to follow
necessarily from the eternal thing's definition (essence) alone. That
is Def. I's first clause (*essentia involvit existentiam*) read for
the case at hand, and Spinoza's own Prop. XIX *demonstratio* makes
the identification explicit: "existence appertains to its nature, or
(what is the same thing) follows from its definition ; therefore, God
is eternal (by Def. viii)". Without the bridge, `eternal` is a
primitive floating free of the register and Def. VIII proves nothing.

**Commentary**: This is a *definitional* bridge, the same family as
A11 (the two Def. I clauses are one) — Spinoza's "or (what is the
same thing)" does the identifying work, and the Elwes D8 explanation
("existence of this kind is conceived as an eternal truth, like the
essence of a thing") says the same. The modal-layer counterpart is
A18, which adds the S5 half (essential existence ↔ existence at every
world); A32 + A18 compose into "eternal ↔ exists at every world",
which is `Modal.prop_19_god_eternal_iff_necExists`.

**Caveat — GAP-4-family flattening**: like A8/A9 (which flatten
Def. III's paired clauses into a biconditional), A32 flattens Def.
VIII's full reading. D8 defines *aeternitas* as "ipsam existentiam,
quatenus ex sola rei aeternae definitione **necessario sequi**
concipitur" — existence *conceived to follow necessarily* from the
definition. The base layer's `involvesExistence` carries no
necessity-of-conception machinery, so `eternal x ↔ involvesExistence
x` is strictly weaker than the full Def. VIII reading: the necessity
half is delegated to the modal layer's A18
(`involvesExistence ↔ ∀ w, existsAt`), and only A32 + A18 together
give the faithful "eternal ↔ exists at every world". The P21–P23
eternity route (`prop_21_eternal` / `prop_22_eternal`,
`Propositions3.lean`) consumes exactly this flattened half — the
eternity it delivers is essential-existence-eternity, not the full
necessarily-follows reading.

**Rationale for the unrestricted `∀ x` form**: Def. VIII defines
eternity *simpliciter* — "ex sola rei aeternae definitione" ranges
over any eternal thing, not over a category (substance, attribute,
mode) — and D8's EXPLICATIO hardens the contrast: this existence
"per durationem aut tempus explicari non potest", where *duratio*
and *aeternitas* are expressly different notions. Spinoza's own P19
*demonstratio* performs the identification thing-by-thing, not
category-by-category: "ad cujus naturam pertinet existere sive
(quod idem est) ex cujus definitione sequitur ipsum existere
adeoque (per definitionem 8) est æternus" — the "quod idem est" is
asserted of the thing under discussion before Def. VIII is applied.
The bridge therefore ranges unrestrictedly over `Thing`.

**Direction accounting**: the eternal → involvesExistence (`.mp`)
direction is used by **no theorem yet** — after P21–P23, still
none; every current consumer (`prop_19_godEternal`,
`prop_19_attributesEternal`, `prop_20c1_existenceEternal`, and the
new P21/P22 eternity route via the §5 persistence hypotheses)
consumes the involvesExistence → eternal (`.mpr`) direction. The
bridge is deliberately a biconditional (not a bare implication)
because the Def. VIII ↔ Def. I identification Spinoza performs is
direction-neutral; but the register should not mistake an unused
direction for a discharged one.

**Pars V scoping flag**: eternity-of-mind (Pars V, P23's "ejus
aliquid remanet quod æternum est" and the *sub specie aeternitatis*
notion of P29) may involve a *different* notion of eternity —
existence-under-the-form-of-eternity, not the Def. VIII essential
existence of an eternal thing. When Pars V is mechanised, revisit
whether A32 covers the mental case or a distinct notion (and a
distinct bridge) is required. Recorded here so the assumption is
not silently carried into Pars V.

**Committed at both registers**: like A8–A11, A32 is a Section I
bridge and is therefore also a `StatedAxioms` field — the
counter-model register (§δ / §δ-4 instances in
`Models/Counterexamples.lean`) carries it without affecting their
falsifying content (both `eternal` and `involvesExistence` are
constant there).

**Used by**: `prop_19_godEternal`, `prop_19_attributesEternal`,
`prop_19_godAndAttributesEternal` (Prop. XIX),
`prop_20c1_existenceEternal` (P20 Corollary I),
`prop_21_eternal` / `prop_22_eternal` (P21/P22 eternal halves, via
the §5 persistence hypotheses — GAP-27),
`Modal.prop_19_god_eternal_iff_necExists`.

**Closes**: the Def. VIII inertness (the `Eternal` primitive had no
committed connection to any other predicate; no GAP was separately
tracked — the bridge was introduced alongside P19's mechanisation).

---

# Section II — Substantive promotions of `Pars1Axioms` placeholders (A4, A5)

---

## A4ₛ — Effect intelligible through cause (*substantive form of A4*)

**Lean signature** (in `CausalAxioms`):
```lean
ax4_effectIntelligibleThroughCause :
  ∀ c e : Thing, Cause c e → intelligibleThrough e c
```

**Why we add it**: A4 in `Pars1Axioms` is a `True : Prop`
placeholder; the real epistemic content needs the `Cause` and
`intelligibleThrough` primitives introduced in `CausalWorld`.

**Commentary**: A separate `ax3_causeGroundsIntelligibility` field
would carry literally the same Lean signature, so it is omitted;
A3's distinct *ontological-necessitation* content awaits the modal
layer (tracked as GAP-7).

**Used by**: `prop_3_noCommonNoCause`.

---

## A5ₛ — No common nature, no intelligibility (*substance-restricted*)

**Lean signature** (in `CausalAxioms`):
```lean
ax5_noCommonNoIntelligibility :
  ∀ x y : Thing, Substance x → Substance y →
    ¬ sameNature x y → ¬ intelligibleThrough x y
```

**Why we add it**: Spinoza's A5 ("things sharing nothing in common
cannot be understood through one another") in its general form,
combined with the GAP-2 closure that derives `sameNature` from
`Attribute` (hence implicitly substance-only), would force
`¬ Cause m₁ m₂` for every pair of modes — collapsing the
finite-mode causation Pars II–V depend on. The substance-restricted
form preserves Prop. III's substance-side use while leaving
mode-causation expressible.

**Commentary**: The substance-restriction is a soundness fix. The
fully general A5 will be reinstated at the modal layer, where a
separate `hasAttribute : Thing → Thing → Prop` relation will give
`sameNature` proper coverage over modes as well.

**Used by**: `prop_3_noCommonNoCause`.

**Closes**: the GAP-2 soundness regression (restricting A5ₛ to
substances so that finite-mode causation survives).

---

# Section III — Substantive metaphysical commitments

The Section III register has grown across the project's lifetime
to ~12 commitments. Sub-categorisation by role:

- **§III.A** — Base `Pars1Axioms` Section III commitments (A12,
  A13, A14, A15). The four substantive metaphysical claims that
  fill demonstratio gaps in Spinoza's text.
- **§III.B** — Modal-layer conceptual asymmetry candidates (A16,
  A17). The Prop. I priority asymmetry between substance and
  mode dependence.
- **§III.C** — Modal-layer PSR demote axioms (A22-A26). PSR-
  flavoured commitments introduced for the demote-attempt
  experiments. These have a **recursive role**: they are
  Section III axioms introduced *to derive* §III.A axioms — and
  the demote outcome documents whether the derivation is a
  reduction (Della Rocca line) or a relocation / partial-fail
  (Bennett line).
- **§III.F** — Pars III commitments (candidate: the P3p6 conatus
  extension). Added in M3 Task 2 part 3; see the entry at the end of
  this file.
- **§III.D** — Causal-layer commitments (A27, A31). Prop. XVI's
  content claim and the P18 'omnium rerum' coverage bridge as
  `CausalAxioms` fields, on the follows-from / in-God vocabulary
  introduced per GAP-17's and GAP-24's resolution paths.

A note on the structural adjacency of A14 and A15:

A14 (`∀ s, Substance s → ∃ a, Attribute a s`) and A15
(`∀ g s a, IsGod g → Substance s → Attribute a s → Attribute a g`)
are structurally adjacent — both are claims about substances and
attributes — and easy to conflate in prose discussion. The
mechanical separation:

- A14 is **existence over attributes** (`∃ a`): each substance
  has *at least one* attribute. PSR-flavoured existence axioms
  demote it cleanly (see A24).
- A15 is **universality over attributes**: every god has *every*
  realised attribute. PSR-flavoured axioms cannot reach this on
  their own — see A25/A26 and the counter-model in
  `Ethica/Pars1/Models/Counterexamples.lean`.

Whenever Spinoza commentary discusses "Spinoza's commitment to
substance having attributes", clarify which of A14 or A15 is
meant.

---

## §III.A — Base `Pars1Axioms` commitments

---

## A12 — Indiscernibility of substance by attribute

**Lean signature**:
```lean
ax_substanceIdByAttribute :
  ∀ s₁ s₂ a : Thing, Attribute a s₁ → Attribute a s₂ → s₁ = s₂
```

**Why we add it**: This is, in essence, the content of Prop. V
("In nature there cannot be two substances of the same attribute")
adopted as an axiom rather than derived. We do this **because
Spinoza's *demonstratio* of Prop. V is widely held in the commentary
literature to be invalid or incomplete as it stands**, and the
additional commitment required to make it work cannot be hidden
inside a "derivation" without dishonesty.

The hypothesis is the full `Attribute a s` in both arguments
(which carries `Substance s`); the redundant `Substance s₁`,
`Substance s₂` hypotheses are dropped — same hygiene as A10.

**Commentary**:
- *Bennett 1984 §17* identifies "one dubious move and one invalid
  one" in Prop. V's demonstration (p. 67) and shows it can deliver
  at most the all-shared-attribute case (p. 69), not the
  any-shared-attribute case Spinoza announces.
- *Garrett 1990 ("Ethics IP5: Shared Attributes and the Basis of
  Spinoza's Monism")* argues that Prop. V holds under a strong
  reading of Definition III together with ID5 / IA1 / IA2; this
  combination is not entailed by the literal text of Spinoza's
  stated definitions and axioms.
- *Della Rocca 2008 ch. 2* rescues Prop. V via the Principle of
  Sufficient Reason (PSR), but PSR itself must be committed as an
  axiom; the rescue is a **relocation, not an elimination**, of
  the commitment.

We choose to commit visibly at the axiom layer rather than via
PSR-flavoured axioms strewn through a modal-layer derivation. The
Bennett–Della Rocca debate is preserved in the commentary record;
A12 represents Spinoza-as-Della-Rocca-reads-him.

**Caveat — downstream consequences**: A12 dramatically shortens the
proofs of Props. VI and XIV. Specifically:
- Prop. VI ("substance cannot be produced by another") follows in
  a few lines via Prop. III contrapositive + A12.
- Prop. XIV ("besides God, no substance") needs A12 *together with*
  a substantive form of Def. VI's "infinitis attributis" clause
  (currently weakened — GAP-8). Without GAP-8 closed, Prop. XIV
  cannot be proved from A12 alone.

This is not a bug — it reflects Della Rocca's PSR-driven reading
that Pars I propositions V–XIV are consequences of a single deep
commitment (indiscernibility-by-attribute) plus the cardinality
content of Def. VI. Readers preferring Bennett's reading (in which
Prop. V should not hold without further argument) can drop A12 to
recover that alternative.

**Used by**: `prop_5_uniqueSubstancePerAttribute`,
`prop_6_substanceNotProducedByAnother` (transitively),
`prop_8_substanceIsNotFinite`,
`prop_14_onlyGodIsSubstance` (via `private axiom` skeleton premises;
see Propositions.lean and GAP-8 / GAP-13 in `gaps.md`).

**Closes**: Prop. V mechanisation gap.

**Related GAP**: GAP-11 — modal-layer derivation of A12. Tracked
but **not guaranteed to succeed**: the Bennett line of commentary
holds that no such derivation is available within Spinoza's stated
axioms; closing GAP-11 may itself require a further axiom
(PSR or substance plenitude), in which case A12 stays in the
register permanently.

**Counter-model bench**: see
`Ethica/Pars1/Models/TwoSubstance.lean` for a model that exercises
A12 non-trivially (single-substance Unit model satisfies A12
vacuously and so cannot witness the axiom's bite).

---

## A13 — Substance involves existence

**Lean signature**:
```lean
ax_substance_involves_existence :
  ∀ s : Thing, Substance s → involvesExistence s
```

**Why we add it**: This is the content of Prop. VII
("Ad naturam substantiae pertinet existere") committed at the axiom
layer. Spinoza's *demonstratio* of Prop. VII chains Prop. VI
corollary with an unstated PSR-flavoured commitment, and both
links carry gaps:

- Prop. VI corollary's mode-extension. The corollary asserts that
  substance cannot be produced by anything (substances + modes
  exhaust the ontology, by A1 + Defs III/V, hence both cases must
  be ruled out). Spinoza rules out the substance case via Prop. VI
  proper. The mode case is asserted but not actually demonstrated
  in the *corollarium*. The *aliter* (alternative argument) appeals
  to A4 + Def. III, but requires a conceptual-uniqueness bridge
  ("if `x` is intelligible through `y ≠ x`, then `x` is not per se
  conceived") that we have not axiomatised — and adding such a
  bridge is itself a substantive commitment, not a definitional
  one.
- The "no external cause ⇒ self-caused" step. Even granted the
  corollary, deriving `causaSui` requires that *some* explanation
  for substance's existence is mandatory; this is the Principle of
  Sufficient Reason move (Della Rocca 2008 ch. 2).

**Commentary**:
- *Bennett 1984 §18* finds Prop. VII's *demonstratio* relying on
  the same kind of unstated commitments that flaw Prop. V's, with
  the gap closed only by reading Prop. VI corollary in its
  strongest form.
- *Della Rocca 2008 ch. 2* uses PSR to derive Prop. VII; PSR itself
  must then be axiomatised (mirroring the A12 situation).

We adopt A13 as the visible Section-III commitment that
encapsulates these tacit moves. Combined with A11 (causa-sui clause
equivalence), the *natureRequiresExistence* form of Def. I is
recovered on demand, and `causaSui s` follows directly for any
substance.

**Caveat — downstream consequences**: A13 makes Prop. VIII (every
substance is not finite-after-its-kind) provable via A12 + Def. II
+ A13; Prop. XI ("God necessarily exists") will require A13
together with the cardinality content of Def. VI (GAP-8) — Prop. XI
is what *aggregates* A13 into the unique necessarily-existent
absolutely-infinite substance.

**Used by**: `prop_7_existenceBelongsToSubstance`,
`prop_7_natureRequiresExistence` (via A11),
`prop_7_substanceIsCausaSui`, `prop_8_substanceIsNotFinite`
(transitively through A12).

**Closes**: Prop. VII mechanisation gap. First load-bearing use of
A11 (which previously had `Used by: not yet used`).

**Related GAP**: GAP-12 — modal-layer derivation of A13 from a
substantive PSR + the substantive A3/A4 of `Causation.lean`. Same
Bennett-honest scoping as GAP-11: derivation is not guaranteed; if
PSR itself must be axiomatised, A13 stays in Section III
permanently.

---

## A14 — Substance has at least one attribute

**Status**: ✅ **promoted**. Now a `Pars1Axioms` field
(`ax_substance_has_attribute`).

**Lean signature**:
```lean
ax_substance_has_attribute :
  ∀ s : Thing, Substance s → ∃ a, Attribute a s
```

**Why we add it**: Spinoza's Defs. III + IV do not entail that
every substance has an attribute (without A14, an attribute-free
substance was a model of `Pars1Axioms`). But Spinoza's *usage*
throughout Pars I treats the existence of attributes as
constitutive of substance. `prop_14`'s demonstration cannot start
without `∃ a, Attribute a s` for the substance `s`.

**Commentary**: Della Rocca 2008 takes this for granted under PSR;
Bennett 1984 §17 treats it as an independent commitment.

**Used by**: `prop_14_onlyGodIsSubstance`.

**Closes**: GAP-13.

**Bench note**: `Ethica/Pars1/Models/TwoSubstance.lean` *satisfies*
A14 — each element is its own attribute, so `∃ a, Attribute a s`
holds for both substances. **A14 is therefore not the cause of
TwoSubstance's loss of `Pars1Axioms` instance**; that loss is
incurred entirely on A15 (next entry). This matters for the
Bennett-line reading: Bennett rejects the *universality* clause
(A15) but does not necessarily reject the *existence* clause
(A14), so the philosophical geography of the two axioms — and
their migration costs — is distinct.

**Redundancy note**: A14 makes `IsGod`'s third conjunct
(`∃ a, Attribute a g`) **logically redundant** under any
`[Pars1Axioms Thing]` context — `Substance g` (first conjunct of
`IsGod`) plus A14 derive the third conjunct directly. The clause
is retained at the `Definitions.lean` layer for textual fidelity
to Spinoza's *substantia constantem … attributis* and to keep
`IsGod` self-contained at the `[EthicaWorld Thing]` level (no
hidden dependency on `Pars1Axioms`). See `coverage.md` Def. VI
row.

**Related GAP (Bennett-honest scoping)**: As with A12 and A13, the
modal-layer route to demote A14 from axiom to theorem is **not
guaranteed to succeed**. Della Rocca's PSR-driven derivation
(see GAP-13's Resolution path) requires (i) committing PSR and
(ii) bridging `intelligibleVia` to `Attribute` constitutively;
both are themselves substantive commitments. If the Bennett line
is correct, A14 stays in Section III permanently — the commitment
relocates rather than dissolves. We track the attempt; we do not
promise it closes.

---

## A15 — God has every substance's attribute (substantive Def. VI)

**Status**: ✅ **promoted**. Now a `Pars1Axioms` field
(`ax_IsGod_has_attribute_of`). Closes GAP-8b. Cardinality (GAP-8a)
remains separately tracked.

**Lean signature**:
```lean
ax_IsGod_has_attribute_of :
  ∀ g s a : Thing, IsGod g → Substance s → Attribute a s →
    Attribute a g
```

**Why we add it**: Def. VI defines God as a substance *constantem
infinitis attributis* — consisting of *infinitely many*
attributes. The full universal-attribute clause ("God has *every*
attribute") is what Prop. XIV requires, and is not captured by
`IsGod g`'s `∃ a, Attribute a g` clause (that only ensures
non-vacuity).

The cardinality form — "infinitely many" — is a separate concern
(GAP-8a, separately tracked); this axiom captures only the
*universality over substance attributes* (GAP-8b), which is what
`prop_14` actually consumes.

**Commentary**: Standard reading in Curley 1985, Della Rocca 2008.
Bennett 1984 §18 flags the universality clause as a substantive
metaphysical commitment in its own right.

**Used by**: `prop_14_onlyGodIsSubstance`. **Whether
`prop_11_GodNecessarilyExists` will also need A15 depends on
which of Bennett 1984 §18's four reading paths is mechanised** —
the *reductio-via-PSR* path uses A15, while the *causa-sui-direct*
and *power-based* paths do not (they require different additional
commitments; A16-candidate territory). Tracked in `coverage.md`'s
Prop. XI critical-path note.

**Closes**: GAP-8b (universality clause). GAP-8a (cardinality)
remains separately tracked — see `gaps.md`'s split treatment of
GAP-8.

**Related GAP (Bennett-honest scoping)**: The modal-layer route
to demote A15 is **not guaranteed**. Della Rocca's reading derives
universality from PSR + Spinoza's plenitude principle; both are
substantive metaphysical commitments. Bennett 1984 §18 holds that
universality cannot be derived from Spinoza's stated axioms. If
Bennett is correct, A15 stays in Section III permanently. We track
the attempt without promising it closes.

**Counter-bench**: `Ethica/Pars1/Models/TwoSubstance.lean`
provides a Bennett-style multi-substance world where A15 is
**falsified**. Because A15 is a `Pars1Axioms` field, that model
cannot carry a `Pars1Axioms` instance — the failure lives at the
type level. The falsification theorem `twosubst_falsifies_A15`
documents the concrete content of A15's commitment.

---

## §III.D — Causal-layer commitments (`CausalAxioms`)

---

## A27 — Everything fathomable by the infinite intellect follows from the divine nature

**Status**: ✅ committed. A `CausalAxioms` field
(`ax_exNecessitateDivinae`, `Ethica/Pars1/Causation.lean`). Section
III because it is a substantive metaphysical commitment, not a
definitional bridge or a placeholder promotion — it is the content
of Prop. XVI adopted at the axiom layer, the same pattern as A12
(Prop. V) and A13 (Prop. VII).

**Lean signature** (in `CausalAxioms`):
```lean
ax_exNecessitateDivinae :
  ∀ x : Thing, caditIntellectumInfinitum x → sequiturAbsolutaNatura x
```

**Why we add it**: Prop. XVI's *demonstratio* rests on a general
definitional-consequence principle — "ex data cujuscunque rei
definitione plures proprietates intellectus concludit, quæ revera ex
eadem (hoc est ipsa rei essentia) necessario sequuntur" — which the
stated register (A1–A7 + Section I bridges) does not derive. The
follows-from vocabulary (`sequiturAbsolutaNatura`, the infinite
intellect's sphere `caditIntellectumInfinitum`) was introduced as
`CausalWorld` fields (vocabulary, not axioms) per GAP-17's
resolution path; the one substantive constraint on them is A27.
Without it, both primitives float free and Prop. XVI proves
nothing.

**What is deliberately NOT committed**: the cardinality clause
"infinita infinitis modis" (infinitely many things in infinitely
many ways) exceeds the project's counting machinery (cf. GAP-8a /
1p9) and would additionally need a parameterised consequence
relation for the "ways" dimension. Tracked as GAP-18; not part of
A27.

**Commentary**: Bennett 1984 §19 finds P16's *demonstratio* a
gestured appeal to Def. VI; committing the content claim while
honestly GAP-ing the cardinality is the project's standard
split (cf. A12/A13's pattern: commit what the demonstration
consumes, track what exceeds it).

**Used by**: `prop_16_exNecessitateDivinae` (direct),
`prop_16c2_causePerSe` (direct), `prop_16c1_efficientCause`
(transitively, combined with the GAP-21 explicit hypothesis).

**Related GAPs**: GAP-17 (the follows-from vocabulary; refinement of
the infinite-mode shells awaits `sequiturModificato`), GAP-18
(cardinality clause), GAP-21 (the sequitur → efficient-Cause bridge
for Corollary I).

**Demote-path note (parity with A12/A13)**: no modal-translation
route exists on causal-layer vocabulary — the modal layer translates
`Cause` (`causeAt`, A21) but has no counterpart for
`sequiturAbsolutaNatura`, so A27 has nothing to translate into; at
most a PSR-flavoured candidate could be formulated, and that would
relocate the commitment, not reduce it. Not attempted; recorded for
parity with the A12/A13 demote entries.

---

## A31 — Everything in God falls within the sphere of the infinite intellect

**Status**: ✅ committed (M2, 2026-12-10). A `CausalAxioms` field
(`ax_inGod_under_infinite_intellect`,
`Ethica/Pars1/Causation.lean`), promoted from the explicit §5
hypothesis `hcover` per the `gaps.md` §6(a)–(d) protocol — owner
ruling D6 (`docs/DECISIONS.md`, executed as D9). Section III because
it is a substantive quantifier-routing commitment, not a definitional
bridge: it is the unstated premise P18's *demonstratio* routes
through (*"omnium rerum"* → P16c1's quantifier) and the unconditional
premise P29's determinism content consumed (the fired promotion
trigger).

**Lean signature** (in `CausalAxioms`):
```lean
ax_inGod_under_infinite_intellect :
  ∀ [inst : EthicaWorld Thing]
    (hex : ∃ g : Thing, @IsGod Thing inst g) (x : Thing),
    (@inAnother Thing inst x ∨
      x = @Classical.choose Thing (@IsGod Thing inst) hex) →
    caditIntellectumInfinitum x
```

**Why we add it**: P18's *demonstratio* infers from P16 Corollary I
that God is the cause of the things that are in him, but P16c1's
quantifier runs over `caditIntellectumInfinitum` while "omnium rerum"
(via P15) quantifies over everything in God. Connecting the two
domains needs exactly this coverage bridge — a substantive commitment
absent from the stated register (it is NOT a restatement of A27,
which runs the other way: cadit → sequitur). It first travelled as
the §5 hypothesis `hcover` (GAP-24); the Task 13/14 reviews found
P29's determinism content needs it unconditionally, which fired the
promotion trigger; the owner scheduled the §6 promotion for M2 start
(D6) and it executed there.

**Two encoding disclosures** (both priced in the field doc comment):
- *Import layering*: the field lives in `Causation.lean`, below
  `Ontology2.lean`, so the antecedent is stated over the spelled-out
  `InGod` reading (`inAnother x ∨ x = Classical.choose hex`) rather
  than the `InGod` name; `god hexists` is by definition
  `Classical.choose hexists` ([ont-god]), so the field is literally
  the bridge. Consumers pass `InGod`-typed hypotheses directly.
- *Instance generality*: the antecedent's `EthicaWorld` reading-
  instance is quantified *inside* the field rather than pinned to the
  class's `CausalWorld` parent path, because the modal layer's
  god-instantiated witnesses carry their own instance path
  (`ModalCausalWorld → ModalEthicaWorld`) and the two paths are not
  defeq at the class-generic level (the same diamond
  `ModalForm.lean`'s `modal_god_witnesses` note documents). At
  single-world call sites the quantifier is discharged by the
  ambient instance and the field reduces to the plain bridge.

**What is NOT committed**: no cardinality content; no converse (the
cadit → in-God direction stays unconstrained).

**Commentary**: Bennett 1984 §19 would resist reading "omnium rerum"
as routing through the infinite-intellect quantifier at all; the
bridge is the visible price of the Della-Rocca-line composition the
P29–P36 arc runs on. Same split standard as A12/A13/A27: commit what
the demonstrations consume, keep the excess priced.

**Used by**: `prop_16c3_selfCause` (transitively, via A27),
`prop_18_causaImmanens`, `prop_29_allDeterminedByDivineNature`,
`prop_29_naturataSequitur` (via A27),
`prop_32_willNecessary`, `prop_32c2_intellectWillLikeAllNature`,
`prop_34_potentiaEssentia`, `prop_36_effectFollows` (all transitively
via the P29 machinery), `Modal.prop_33_modal`, `Modal.prop_35_modal`,
`Modal.prop_29_noContingent` (transitively).

**Closes**: GAP-24.

**Related GAPs**: GAP-21 (the sequitur → efficient-`Cause` bridge
that still travels as a §5 hypothesis — NOT promoted by this
protocol run), GAP-31 (A37-candidate, antecedent-priced per D7; the
`hcover`-pattern sibling stays §5).

**Demote-path note (parity with A27)**: no modal-translation route
exists — the modal layer has no counterpart for the `InGod` /
in-God reading (its causation vocabulary is `causeAt`; its existence
vocabulary is `existsAt`), so A31 has nothing to translate into; a
PSR-flavoured candidate ("everything in God is intelligible to the
infinite intellect because everything must be intelligible") would
relocate the commitment, not reduce it. Not attempted; recorded for
parity with the A27 demote entry.

---

## §III.E — Comprehension-layer commitments (`Pars2Comprehension`)

## A45 — A6, the agreement of idea and ideatum (objective containment)

**Status**: ✅ committed (M3 Task 1, 2026-12-12; owner ruling D15,
executed as D17). A `Pars2Comprehension` field
(`ax6_ideaAgreesWithIdeatum`, `Ethica/Pars2/Ontology.lean`), with the
base-layer vocabulary `objContinetur` (`EthicaWorld`,
`Ethica/Pars1/Definitions.lean`; registry row `ont-objContinetur`).
Section III because *which reading of* **convenire** the development
takes is a commitment made on Spinoza's behalf — not a definitional
bridge, and not a stated-axiom row of `Pars2Axioms` (that class is the
registry's *stated* register: Spinoza's own A1'–A5' at the Pars II
AXIOMATA marker).

**Text** (exact, at the AXIOMATA marker of `texts/ethica1_la.txt`):
*VI. Idea vera debet cum suo ideato convenire.*
Elwes 1883 (`texts/en_part1_elwes.txt`, `ax 6`): "A true idea must
correspond with its ideate or object."

**Lean signature** (in `Pars2Comprehension`):
```lean
ax6_ideaAgreesWithIdeatum :
  ∀ i x : Thing, Idea i → (objContinetur i x ↔ ideaOf i x)
```
with the vocabulary field (`EthicaWorld`):
```lean
objContinetur : Thing → Thing → Prop
```

**Why we add it**: row `1a6` has carried a `True` placeholder since
M1 — the register had no comprehension predicate to state A6 with, and
A6 is the premise Pars I's P30 *demonstratio* opens from
(*"Idea vera debet convenire cum suo ideato (per axioma 6) hoc est (ut
per se notum) id quod in intellectu objective continetur, debet
necessario in natura dari"*). Two of Pars II's priced bridges name it
directly as their missing machinery (GAP-34's family; m2-gap-ledger
§2b: the largest structural debt in the ledger). With `Idea` /
`ideaOf` (Pars II) and `objContinetur` (base layer) in place the axiom
can now be stated, and it is stated where it can be *used*: at Pars II
strength, on the shared `Thing` universe.

**Encoding disclosures** (all three priced in the field doc comment):
- *Direction*: `convenire` is encoded as **mutual coverage** of
  content (`↔`), not as one-way inclusion. The ⟸ half is the axiom's
  literal force (the idea of `x` has `x` as objective content); the ⟹
  half says an idea cannot objectively contain what it is not the idea
  of — the stronger, "agreement"-flavoured reading, disclosed as such.
- *The `vera` qualifier is not encoded*: the register has no truth
  predicate at this layer (D4's `intrinsecasVeraeIdeae` is a primitive
  for *intrinsic denominations*, not truth — see the next bullet), so
  the field is stated of every idea. This is the flattening the
  `Pars1Axioms` A6 placeholder note already anticipated.
- *P30's reality-clause is absorbed, not omitted*: *"id quod in
  intellectu objective continetur, debet necessario in natura dari"* —
  the nature-side predicate available here is `InGod`, and `InGod` is
  **provable of every thing** (`prop_15_omneInDeo`: A1 + A1ₑ + P14c1's
  uniqueness). A field carrying that clause could be discharged by
  `prop_15` alone, i.e. it would be fake content. The consequence is
  the register's honest finding: under monism, A6's *reality* direction
  collapses into a theorem; its *agreement* direction is what carries
  content.

**Consequences** (what the commitment delivers, as built):
- `prop_238_commonNotionsAdequate` gains the derived conjunct
  `objContinetur i A` and loses the assumption of the idea's
  existence/ideatum from its §5 bridge (see the theorem doc for the
  exact residual pricing).
- `prop_243_trueIdeaKnowsItself` gains `objContinetur j i` and **no
  longer assumes** the idea-of-idea's existence, idea-hood or in-God
  reference — those now derive from the 2p3/`hideaform` route.
- **What A6 cannot deliver** (the M3 Task 1 finding, recorded at both
  rows): *adequacy*. D4's EXPLICATIO stipulates adequacy as the
  idea's **intrinsic** denominations *"ut illam secludam quæ extrinseca
  est nempe convenientiam ideæ cum suo ideato"* — the idea–ideatum
  agreement is excluded from adequacy **by definition**. So neither
  2p38's nor 2p43's adequacy step can be an A6 theorem; both remain
  narrow §5 hypotheses, priced at their theorem docs and in
  `docs/gaps.md` (GAP-43, GAP-44).

**What is NOT committed**: no truth predicate at Pars I (the Pars II `Vera`, D24, is Pars II-only and is not adequacy); no adequacy rule; no
individuation of ideas by their ideata *by A6* (A6's `convenire` is not identity, and the A6 field says nothing about two ideas of one object coinciding — individuation is now committed separately as the Section III principle A46, `Pars2Individuation.ax46_ideaIndividuatur`, §III.G below, which replaced 2p4's `hideaObj` §5 hypothesis); no converse of `ideaOf` beyond the content-agreement stated.

**Used by**: `prop_238_commonNotionsAdequate`,
`prop_243_trueIdeaKnowsItself` (both now), and (as the vocabulary
anchor) every Pars II theorem that mentions `objContinetur`.

**Closes**: GAP-34's *agreement* half (row `1a6`: blocked → partial).

**Related GAPs**: GAP-34 (the residual: *vera*-qualifier, idea
individuation, and — via D4 — adequacy transfer); GAP-43 (2p38's
intrinsic-denomination bridge); GAP-44 (2p43's `htransfer`); GAP-38
(`hideaform`, the idea-forming bridge the two re-routes now consume
for existence).

**Demote-path note (parity with A27/A31)**: the candidate demotion is
to *drop the ⟹ half* of the biconditional (keep only
`ideaOf i x → objContinetur i x`), which is the literal A6 and would
still carry both re-routes' derived conjuncts — the ⟹ half was chosen
for textual fidelity to *convenire*, and dropping it is a one-line
change with **no theorem lost**, so the stronger half is cheap but not
load-bearing. A modal translation is not available (the modal layer
has no idea vocabulary at all — `ModalEthicaWorld` carries Pars I's
ontology only), so no modal demotion route exists; recorded for parity
with A31.

---

# Modal-layer auxiliary axioms

The following auxiliary axioms live in
`Ethica/Pars1/ModalForm.lean` and are committed at the modal
layer (not in the base `Pars1Axioms`). Section labelling follows
the same I / II / III geometry as the base layer.

---

## A18 — Essential existence is necessary existence (Section I, modal)

**Lean signature** (in `ModalEthicaAxioms`):
```lean
ax_involvesExistence_iff_necExists :
  ∀ s : Thing, involvesExistence s ↔ ∀ w : World, existsAt s w
```

**Why we add it**: Without this bridge, the modal layer's
`existsAt` primitive floats free of the base layer's
`involvesExistence`. A model could have `involvesExistence s`
true and `existsAt s w` false at every `w`, which contradicts
Spinoza's identification of essential existence with necessary
existence (Della Rocca 2008 ch. 4).

**Commentary**: PSR-flavoured (Della Rocca line). Bennett-line
readers might allow `involvesExistence` to express *modal
de-re* essence without committing to actual existence at every
world; the present design takes the Della-Rocca reading.

**Used by**: prerequisite for any A12 / A13 demote attempt at
the modal layer.

---

## A19 — `perSeConceived` is no external conceptual dependence (Section I, modal)

**Lean signature** (in `ConceptualBridges`):
```lean
ax_perSe_iff_no_external_dep :
  ∀ x : Thing, perSeConceived x ↔
    (∀ y : Thing, conceptualDep x y → y = x)
```

**Why we add it**: Bridges the base layer's `perSeConceived`
predicate to the modal layer's `conceptualDep` relation. Without
this, A16-candidate / A17-candidate (asymmetry) sit beside
`perSeConceived` without telling us they have anything to do with
"per se conceiving".

**Commentary**: Della Rocca 2008 ch. 2 reads `per se concipi`
as exactly "no conceptual dependence on anything else". Bennett
1984 §16 might allow self-referential conceptual loops (`x`
depends on `x`); the present axiom permits self-loops too
(`y = x` is a valid case) so this much is Bennett-compatible.
Strict readings rejecting all loops would tighten further.

**Used by**: prerequisite for using `prop_1_priority` in
combination with base-layer `perSeConceived`-flavoured
arguments.

---

## A20 — `conceivedThroughAnother` is external conceptual dependence (Section I, modal)

**Lean signature** (in `ConceptualBridges`):
```lean
ax_throughAnother_iff_external_dep :
  ∀ x : Thing, conceivedThroughAnother x ↔
    (∃ y : Thing, y ≠ x ∧ conceptualDep x y)
```

**Why we add it**: Mode-side counterpart of A19. Connects
`conceivedThroughAnother` to the existence of an `≠ x` thing on
which `x` conceptually depends.

**Commentary**: Same PSR-flavoured caveat as A19.

**Used by**: same as A19.

---

## A21 — `Cause` is necessary causation (Section I, modal)

**Lean signature** (in `ModalCausalAxioms`):
```lean
ax_cause_iff_necCauseAt :
  ∀ c e : Thing, Cause c e ↔ ∀ w : World, causeAt c e w
```

**Why we add it**: Without this, the world-uniform `Cause`
relation in `Causation.lean` and the world-relative `causeAt` in
the modal layer are unrelated primitives. Spinoza's deterministic
metaphysics treats causation as essential, hence world-invariant.

**Commentary**: Della Rocca 2008 ch. 2's reading. Bennett-line
readers who hold causation can be world-relative would weaken
this to `→` only (giving up the `∀ w` direction). The
biconditional commits the Della Rocca line.

**Used by**: prerequisite for the A4ₛ-from-A3-substantive demote
attempt (deferred).

---

## §III.B — Modal-layer conceptual asymmetry candidates

---

## A16-candidate — Modes depend on substances (Section III, modal)

**Status**: ⏳ **not yet promoted**. Currently a
`ConceptualDepAxioms` field in `Ethica/Pars1/ModalForm.lean`.

**Lean signature**:
```lean
ax_mode_depends_on_substance :
  ∀ m : Thing, Mode m →
    ∃ s : Thing, Substance s ∧ conceptualDep m s
```

**Why we add it**: Spinoza Prop. I priority requires that every
mode depend conceptually on some substance. Defs III/V plus the
parallelism axioms (A8, A9) do not entail this on their own —
nothing in the base layer requires modes to *have* a substance
they depend on.

**Commentary**: Della Rocca 2008 ch. 2 derives this from PSR;
Bennett 1984 §16 treats it as an independent commitment. Same
geography as A14: Della Rocca says "follows from PSR", Bennett
says "independent commitment", we record it visibly.

**Used by**: `prop_1_priority` in `ModalForm.lean`.

**Closes**: GAP-6 (substance side of priority).

**Related GAP (Bennett-honest scoping)**: derivation from PSR
+ base axioms (Della Rocca demote attempt) is **not guaranteed**
to succeed. If Bennett is correct, A16 stays in modal-layer
Section III permanently.

---

## §III.C — Modal-layer PSR demote axioms

These axioms are introduced for the demote-attempt experiments
(§δ through §δ-4 in `ModalForm.lean`). They have a recursive
role: they are Section III commitments introduced *in order to
derive* §III.A axioms (A12-A15). The demote outcomes document
the structural status of the §III.A axioms:

| Target | Demote axioms | Outcome | Pattern |
|--------|--------------|---------|---------|
| A12 | A22 (`PSRSubstance`) | Partial only | Irreducible (Bennett-line evidence #1) |
| A13 | A23 (`PSRSelfCause`) + A18 bridge | Full success | Modal translation, equal strength |
| A14 | A24 (`PSREssencePerception`) | Full success | Trivial redescription, equal strength |
| A15 | A25 + A26 (`PSRPlenitude`) | Decomposition only | Irreducible (Bennett-line evidence #2) |
| A27 | — | Not attempted | No modal-translation route (see A27 demote-path note) |
| A31 | — | Not attempted | No modal-translation route (see A31 demote-path note) |

**Counter-models** (`Ethica/Pars1/Models/Counterexamples.lean`)
provide the kernel-level hard facts for the two irreducibility
results:
- `A12CounterModel`: a `StatedAxioms` + `PSRSubstance` instance
  where two distinct substances share an attribute → A12 not
  derivable from the stated register + PSR.
- `A15CounterModel`: a `StatedAxioms` instance with two
  attribute-distinct gods, plenitude holding, A15 falsified →
  A15 not derivable from the stated register + plenitude.

---

## A22 — PSR for substance distinguishability (Section III, modal)

**Status**: ✅ committed as a `PSRSubstance` field in
`Ethica/Pars1/ModalForm.lean`. The class is independently
optional — proofs that need PSR-flavoured demote attempts
require `[PSRSubstance Thing]`; theorems that don't, don't.

**Lean signature**:
```lean
ax_PSR_substance_distinguishability :
  ∀ s₁ s₂ : Thing, Substance s₁ → Substance s₂ → s₁ ≠ s₂ →
    ∃ a, (Attribute a s₁ ∧ ¬ Attribute a s₂) ∨
         (Attribute a s₂ ∧ ¬ Attribute a s₁)
```

**Why we add it**: Della Rocca 2008 ch. 2's reading of Spinoza's
PSR for substances. Distinct substances must have a sufficient
reason for being distinct; per Prop. IV the only available reason
is an attribute difference (modes are posterior — Prop. I
priority). Hence: distinct → some attribute distinguishes them.

**Used by**: `prop_5_demote_via_PSR_all_attributes` —
demonstrating that the *partial* form of A12 (substances sharing
**all** attributes are identical) demotes via PSR.

**Crucial mechanical finding**: full A12 (substances sharing
**any** attribute are identical — Spinoza's actual Prop. V
content) is **NOT** derivable from `[PSRSubstance Thing]` +
base axioms alone. The kernel-level evidence is **a
counter-model**: see `Ethica/Pars1/Models/Counterexamples.lean`
`A12CounterModel`, a 4-element `StatedAxioms` + `PSRSubstance`
instance (all four elements substances) where two distinct
substances share an attribute, falsifying A12. If A12 were derivable
from the stated register + PSR, the derivation would yield `False`
on this model.

A marker theorem `A12_full_NOT_demotable_from_PSR_alone : True :=
trivial` would be a Lean-as-rhetoric trick (`True` proves nothing
about provability); the counter-model replaces any such marker with
a kernel-level hard fact.
This is the **first mechanical evidence in the project for
Bennett 1984 §17's reading** that Spinoza's Prop. V exceeds what
PSR-alone can deliver.

**Bennett-honest scoping**: this axiom and its consequences are
PSR-flavoured (Della Rocca line). Bennett-line readers might
weaken or drop it; in either case, the demote-attempt result
above stands as evidence for Bennett's Prop. V irreducibility
claim.

---

## A23 — PSR for substance self-causation (Section III, modal)

**Status**: ✅ committed as a `PSRSelfCause` field in
`Ethica/Pars1/ModalForm.lean`. The class is independently
optional — like A22 (PSRSubstance), proofs that need this
flavour of PSR-derivation require `[PSRSelfCause Thing World]`.

**Lean signature**:
```lean
ax_substance_self_caused_at_every_world :
  ∀ s : Thing, ∀ w : World, Substance s →
    ModalCausalWorld.causeAt s s w
```

**Why we add it**: Della Rocca 2008 ch. 2's reading of Spinoza's
Prop. VII via PSR. Every substance has a sufficient reason for
its own existence; per Prop. VI corollary the reason cannot be
external; hence it must be internal — substance is *causa sui*,
which on the modal layer reads as "self-caused at every world".

**Used by**: `prop_7_demote_via_PSR` —
demonstrating that A13 (`Pars1Axioms.ax_substance_involves_existence`)
**fully demotes** via the modal-translation route. Combined with
A18 (existence bridge) and A3-first-clause (cause necessitates
effect), A23 delivers
`∀ s, Substance s → involvesExistence s`, which is A13's content.

**Crucial mechanical finding (asymmetry with A12)**:
- A12 demote attempt was **partial only**: PSR-distinguishability
  delivers the all-shared-attribute case, full A12 is strictly
  stronger (Bennett-line evidence).
- A13 demote attempt **fully succeeds via modal translation**:
  A23 + bridges deliver A13's full content. **But** A23 is not
  weaker than A13 — it is a redescription of "substance has
  necessary existence" in modal-causation vocabulary.

The asymmetry reflects philosophical content: A12's universality
clause has no modal equivalent in our vocabulary, while A13's
existence clause does (via modal causation). A12 is **irreducibly
substantive**; A13 is **modally translatable**. Bennett's
irreducibility survives intact for A12; for A13 both readings
can claim partial victory — Della Rocca that A13 *just is* A23,
Bennett that the commitment hasn't decreased in strength.

**Bennett-honest scoping**: A23 is PSR-flavoured (Della Rocca
line). Bennett-line readers who reject A23 retain A13 in its
original Section III form. Either way, the demote-attempt
documents the *structure* of Spinoza's commitment system as
seen through modal vocabulary.

**Translation cost — A18 dependency**: the equivalence between
A23 and A13 holds **modulo A18** (the bridge
`involvesExistence ↔ ∀ w, existsAt`). The A13 demote thus
replaces one `Pars1Axioms` commitment (A13) with one modal-layer
commitment (A23) **plus reliance on the A18 bridge**. The total
commitment count is unchanged; only the locus shifts. Without
A18, A23 alone does not deliver A13's content.

---

## A24 — PSR for substance-essence perception (Section III, modal)

**Status**: ✅ committed as a `PSREssencePerception` field in
`Ethica/Pars1/ModalForm.lean`. Independently optional like A22,
A23.

**Lean signature**:
```lean
ax_substance_has_essence_perception :
  ∀ s : Thing, Substance s →
    ∃ a, intellectPerceivesAsEssence s a
```

**Why we add it**: Della Rocca 2008 ch. 2's reading: every
substance is intelligible (PSR), and intelligibility is mediated
by attributes (Def. IV); hence every substance has an essence the
intellect perceives.

**Used by**: `prop_A14_demote_via_PSR` —
demonstrating that A14 (`Pars1Axioms.ax_substance_has_attribute`)
**fully demotes** via essence-perception. The proof unwraps
`Attribute a s := Substance s ∧ intellectPerceivesAsEssence s a`
and attaches the substance hypothesis to the perception A24
provides.

**Mechanical finding**: A14 is the **trivially redescribable**
case in the demote taxonomy. A24 has the exact same shape as
A14 (`∀ s, Substance s → ∃ a, …`) with `Attribute a s` replaced
by its only non-trivial component `intellectPerceivesAsEssence s
a`. Logically equivalent modulo unfolding. Equal commitment-
strength.

**Why A14 demotes but A15 does not**: A14
(`∀ s, Substance s → ∃ a, Attribute a s`) is substance-universal
but attribute-*existential*, so PSR-style existence axioms
demote it cleanly. A15 is universal in *both* substance and
attribute (every god has *every* realised substance attribute),
which PSR's existence-explanatory shape cannot reach. The
distinction sharpens the categorisation of which axioms are
PSR-reducible and which are not.

**Demote taxonomy after §δ, §δ-2, §δ-3, §δ-4**:

| Axiom | Demote outcome | Pattern |
|-------|----------------|---------|
| A12 | Partial only — full content irreducible | Bennett-line evidence (universality of attribute-individuation) |
| A13 | Full success via modal translation | Redescription at equal strength (existence ↔ self-causation) |
| A14 | Full success, trivially | Redescription at equal strength (Attribute ↔ essence-perception) |
| A15 | Decomposition only via A25 + A26 — plenitude alone fails | Irreducible (Bennett-line evidence #2) |
| A27 | Not attempted | No modal-translation route (see A27 demote-path note; a PSR candidate would relocate, not reduce) |
| A31 | Not attempted | No modal-translation route (see A31 demote-path note; a PSR candidate would relocate, not reduce) |

**Bennett-honest scoping**: A24 is PSR-flavoured. Same caveat as
A22, A23 — the demote tells us about the *structure* of
Spinoza's commitments, not their elimination.

---

## A25, A26 — PSR plenitude + god uniqueness (Section III, modal)

**Status**: ✅ committed as fields of a `PSRPlenitude` class in
`Ethica/Pars1/ModalForm.lean`. Two axioms in one class because
they jointly demote A15 — neither alone suffices.

**Lean signatures**:
```lean
ax_plenitude_attribute :
  ∀ a s, Substance s → Attribute a s →
    ∃ g, IsGod g ∧ Attribute a g

ax_god_unique :
  ∀ g₁ g₂, IsGod g₁ → IsGod g₂ → g₁ = g₂
```

**Why we add them**: Della Rocca 2008 ch. 2's reading of A15
decomposes into (i) plenitude — every realised substance attribute
is realised in some god — and (ii) uniqueness — all gods are
identical.

**Used by**: `prop_A15_demote_via_decomposition` —
demonstrating that A15 fully demotes from A25 + A26 jointly.

**Mechanical finding**: A15 demote requires **both** axioms.
Plenitude alone is genuinely weaker than A15: see
`Ethica/Pars1/Models/Counterexamples.lean` `A15CounterModel`,
where plenitude holds but A15 fails. Hence A15 cannot be reduced
to plenitude alone — it is **irreducible** in the same sense A12
is. This is the **second mechanical evidence in the project for
Bennett 1984 §17 / §18's reading**: PSR's existence-explanatory
power does not reach genuinely universal claims (over attributes).

**A26 is strictly weaker than Prop. XIV**: A26 asserts only that
any two gods are identical — it does not rule out non-god
substances. Prop. XIV (`Praeter Deum nulla dari neque concipi
potest substantia` — *every* substance is god) is strictly
stronger: it requires combining A26 with the universality reach
of A15 to conclude `∀ s, Substance s → s = god`. The previous
self-assessment "A26 is essentially Prop. XIV's content" was too
generous; the corrected reading: **the A15 demote via A25 + A26
trades one universality (over attributes) for two commitments —
an existence (plenitude over attributes) plus a different
universality (over gods) — neither strictly weaker than A15.**

The decomposition into A25 + A26 is **not a reduction**:
universality of attribute-presence in gods (A15) is replaced by
universality of god-identity (A26) plus existence of god-bearers
(A25). The direction of universality shifts, but the
total Section III commitment count goes from 1 to 2.

**Bennett-honest scoping**: A25 + A26 are PSR-flavoured. The
decomposition documents the *structure* of A15's commitment,
showing it splits into existence (plenitude) + identity
(uniqueness) — each at Section III strength.

---

## A17-candidate — Substances do not depend on modes (Section III, modal)

**Status**: ⏳ **not yet promoted**. Currently a
`ConceptualDepAxioms` field.

**Lean signature**:
```lean
ax_substance_not_dep_on_mode :
  ∀ s m : Thing, Substance s → Mode m → ¬ conceptualDep s m
```

**Why we add it**: The asymmetry of Prop. I priority. Defs III/V
+ parallelism do not exclude substance-on-mode dependence; this
is precisely the asymmetric content Curley 1988 ch. 1 reads into
"prior natura".

**Commentary**: Same Bennett-vs-Della-Rocca geography as A16.

**Used by**: `prop_1_priority`.

**Closes**: GAP-6 (asymmetry side).

**Related GAP (Bennett-honest scoping)**: same as A16.

---

## §III.F — Pars III commitments

## P3p6-candidate — A mode's determinate expression of power is its striving (Section III, Pars III)

**Status**: ⏳ **not promoted**. Carried as a `def` in Lean
(`Ethica.Pars3.ConatusExOppositione`, registry row 3p6c) and consumed as
a named hypothesis by `prop_36_unaquaequeResConatur` and
`prop_37_conatusEstEssentia` — **one home, not a per-theorem copy**.

**Lean signature**:
```lean
def ConatusExOppositione (x c : Thing) : Prop :=
  exprimitPotentiam x → (∀ d : Thing, destruit d x → opponitur x d) →
    conatus c x
```
with the vocabulary `exprimitPotentiam` (ont3-exprimitPotentiam) and
`opponitur` (ont3-opponitur), both unconstrained `Pars3World` fields.

**Textual source**: P3p6's demonstratio — *"Res enim singulares modi sunt
quibus Dei attributa certo et determinato modo exprimuntur (per
corollarium propositionis 25 partis I) hoc est (per propositionem 34
partis I) res quæ Dei potentiam qua Deus est et agit, certo et determinato
modo exprimunt neque ulla res aliquid in se habet a quo possit destrui …
sed contra ei omni quod ejusdem existentiam potest tollere, opponitur (per
propositionem praecedentem) adeoque quantum potest et in se est, in suo
esse perseverare conatur."*

**Why we add it**: 1p34 (*"Dei potentia est ipsa ipsius essentia"*) is
mechanised at `prop_34_potentiaEssentia` and says it of GOD. Part III's
hinge applies it to modes: a singular thing's determinate share of the
divine power is its *conatus*. That extension is not derivable from
anything at this class chain's layer and it is what the whole of Part III
rests on. Naming it once turns P3p6 from a restatement of P3p4 into an
argument with three premises and one consequence.

**Not promoted, and why**: a field with this content on `Pars3World`
would be a Section III axiom added inside a feature commit, which
TRANSPARENCY rule 2 forbids ("promotions never ride along inside a larger
diff"); and the antecedent assembly (opposition from P3p4) is still being
narrowed, so the candidate's *shape* may yet change. Keeping it a `def`
also keeps every `Pars3World` field unconstrained, so the witness world
(`Ethica/Pars3/Models/Witness.lean`, 48 fields) is untouched.

**Demote path**: the commitment cannot be demoted to Section I or II —
Section I's bridges are definitional clause-equivalences, and this is a
substantive claim about what modes *are*. What can be tried, and has not
been: derive it from 1p36 (*"ex data cujuscunque rei essentia quædam
necessario sequuntur"*) plus 1p29 (*"res … aliud non possunt quam id quod
ex determinata earum natura necessario sequitur"*) if those were carried
onto this class chain — which they are not (their register form,
`sequiturAbsolutaNatura`, lives on the Pars I causal layer). Until then
it stays a §III candidate, and the honest statement is that Part III's
hinge is **bought, not derived**, exactly as before — what changed is
*where* it is stated and *what it now takes as input*.

**Used by**: `prop_36_unaquaequeResConatur` (existential form),
`prop_37_conatusEstEssentia` (at the specific `c`, giving the derived
`←` direction of the identity).

**Closes**: the modelling half of GAP-46's P3p6/P3p7 items. Leaves open:
1p34-as-applied-to-modes at axiom strength, and 1p29's *aliud non possunt*
(the missing `→` direction of P3p7).

**Bennett-honest scoping**: this is not a PSR-flavoured commitment like
A12–A15; it is a Spinoza-internal bridge (1p25c + 1p34 + the *sed contra*
clause). Nobody in the commentary contests that P3p6 needs it — the
contest is over whether the *demonstratio* supplies it, which on the
present register it does not.

---

## §III.G — Individuation principle (`Pars2Individuation`)

## A46 — One idea per ideatum (2p4 / 2p8s)

**Status**: ✅ committed (M3 individuation build, 2026-12-15; D25). A
`Pars2Individuation` field (`ax46_ideaIndividuatur`, `Ethica/Pars2/Ontology.lean`),
sibling of `Pars2Comprehension`/A45. Registry row `aux46`.

**Text finding first** (the brief's lemma name was a misnomer): the Latin
*Ethica* contains **no verb** *individuat* and no binary relation "x
individuates y". The relation-inventory regex `individu` matched the
**noun** *individuum / individua* — the composite individual (1p8s, 2d7,
2p11–2p27, 2p49, 3p17s, 3p57). No relation is invented to satisfy the
checklist. What 2p4's uniqueness content presupposes is a *principle*, and
it has two verbatim anchors:

- 2p4 (`texts/ethica2_la.txt`): *"Idea Dei ex qua infinita infinitis modis
  sequuntur, unica tantum esse potest."*
- 2p8's scholium (`texts/ethica2_la.txt`): *"Concipiantur jam ex infinitis
  illis duo tantum nempe E et D existere. Sane eorum etiam ideæ jam non
  tantum existunt quatenus solummodo in circuli idea comprehenduntur sed
  etiam quatenus illorum rectangulorum existentiam involvunt, quo fit ut a
  reliquis reliquorum rectangulorum ideis distinguantur."* Elwes 1883
  (`texts/en_part2_elwes.txt`): "wherefore they are distinguished from the
  remaining ideas of the remaining rectangles." 2p8s says the ideas of the two existing rectangles are
  *distinguished* from the ideas of the remaining rectangles. Read strictly
  that is the **injective** direction (distinct ideata → distinct ideas).
  A46 asserts the **functional** direction (co-ideata ideas coincide), which
  is NOT the contrapositive of 2p8s's remark — A46's own contrapositive is
  'distinct ideas have no shared ideatum'. So A46 is a **generalisation of
  2p4's special case** (God's idea is unique, *unica tantum esse potest*) to
  every ideatum: an assumption beyond the two quoted anchors. 2p7's *ordo et
  connexio* is the natural textual warrant, but 2p7 is not mechanised and no
  derivation is claimed.

**Lean signature** (in `Pars2Individuation`):
```lean
class Pars2Individuation (Thing : Type u) [Pars2World Thing] : Prop where
  ax46_ideaIndividuatur :
    ∀ i j x : Thing, Idea i → Idea j → ideaOf i x → ideaOf j x → i = j
```

**Why we add it**: `prop_24_divineIdeaUnique` carried `hideaObj` as a §5
hypothesis. Per GAP-46's first standing rule this had hidden a modelling
commitment as an anonymous hypothesis: the uniqueness step had no named
home. Moving it to a class field (the A45 pattern) gives it a row, a
signature, a witness, and a visible section-III price. It is **not** a `def`
over `ideaOf` — definitional functionality would make 2p4 true by
abbreviation; the field is an independent constraint on a world.

**Consequences** (built): `prop_24_divineIdeaUnique` loses the `hideaObj`
parameter and gains `[Pars2Individuation Thing]`; its uniqueness conjunct is
derived from A46. The theorem remains `partial` (the demonstratio's own
cited route — 1p30 classification + 1p14c1 uniqueness — does not distinguish
ideas, and the cardinality clause *infinita infinitis modis* is GAP-18's).

**Witness**: `Ethica/Pars2/Models/IndividuationWitness.lean` — a four-element
world `Iw = {god, ideaA, ideaB, thing}`, `Idea x := x = ideaA ∨ x = ideaB`,
`ideaOf` the two-fibre function `ideaA ↦ god`, `ideaB ↦ thing`. The
principle holds by exhaustive case analysis (singleton fibres), is not a
collapse (`twoDistinctIdeata`), and 2p4 fires at an arbitrary idea of God
(`witness_24`) with the full register holding (`witness_fullStack`).
**Disclosed**: finite model; the text anchors the principle but does not
state the general field as an axiom; the principle is a Section III
commitment, not derived from the prior register; it does not extend to
modes/bodies.

**Used by**: `prop_24_divineIdeaUnique`.

**Closes**: the §5 hypothesis `hideaObj` on 2p4 (relocated into A46, not
eliminated); relation-inventory hole `individuat` (the entry was a
mislabelled noun-regex hit — see the text finding above).

**Related GAPs**: GAP-34 (residual: adequacy transfer, Pars I consumers);
GAP-38 (2p4's remaining cardinality/route disclosures).

**Demote-path note**: no weaker register form was found. Dropping the field
would restore `hideaObj`, i.e. the very anonymous §5 hypothesis this entry
replaces; deriving it from A45 fails because `convenire` (agreement) is not
identity (GAP-34's negative result). No modal translation exists — the
modal layer has no `Idea`/`ideaOf` vocabulary.
