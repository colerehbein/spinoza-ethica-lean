/-
  Spinoza, *Ethica Ordine Geometrico Demonstrata*
  Pars V — De potentia intellectus seu de libertate humana

  The opening of Part V: the PRAEFATIO (its gist), the two AXIOMATA
  (I–II) and the vocabulary on which P5p1–P5p8 run. Part V HAS NO
  DEFINITIONES. Public-domain sources:

    Latin   : texts/ethica5_la.txt (The Latin Library, public domain)
    English : texts/en_part5_elwes.txt (Elwes 1883, public domain)

  -- Preface gist (what *potentia intellectus* and *libertas* mean) ------
  *"Transeo tandem ad alteram Ethices partem quæ est de modo sive via
  quæ ad libertatem ducit."* Part V is *de potentia rationis* — what
  reason can do against the affects and what the mind's freedom or
  blessedness is (*"quid ipsa ratio in affectus possit et deinde quid
  mentis libertas seu beatitudo sit"*). Spinoza excludes from this part
  both the perfecting of the intellect and the care of the body
  (*"hoc enim ad medicinam, illud autem ad logicam spectat"*), and says
  he has already shown that we have no absolute command over the
  affects (*"nos in ipsos imperium absolutum non habere jam supra
  demonstravimus"*). He rejects the Stoic absolute command and
  Descartes's pineal-gland account (the *"occulta qualitate
  occultiorem"* of mind-body union, the gland's movements, the
  *"nulla datur comparatio inter mentis et corporis potentiam"*), and
  concludes: *"Igitur quia mentis potentia ut supra ostendi, sola
  intelligentia definitur, affectuum remedia … sola mentis cognitione
  determinabimus et ex eadem illa omnia quæ ad ipsius beatitudinem
  spectant, deducemus."* The Preface is prose only; **no preface row
  exists in Parts I–IV** (verified: no registry row in `texts/registry.json`
  has a preface id, and no `kind` is `preface`) — Part V follows that
  precedent and states it plainly: the PRAEFATIO is quoted in this
  header, not rowed (disclosed, not silently omitted).

  -- Design note (mirrors D33 / the Pars IV opening) ------------------
  The Pars V opening follows the Pars IV pattern field-for-field:
  - `Pars5World (Thing) extends Pars4World Thing` carries only
    **vocabulary** fields, each unconstrained, with its exact Latin
    anchor in the doc comment and an `ont5-` registry row;
  - Part V HAS NO DEFINITIONES, so there are no `5d*` rows and
    `Ethica/Pars5/Definitions.lean` is scanned by `AXIOM_FIELD_FILES`
    only (not `DEFINITION_FILES` — no column-0 `def` lives here);
  - every textual tie the development cannot derive travels as a
    **named §5 hypothesis on the consuming theorem**, never as a field
    constraint;
  - the two stated axioms of the part are `Pars5Axioms` class fields
    (the `Pars4Axioms` pattern), `ax`-prefixed so the coverage gate sees
    them, with registry rows `5a1` and `5a2`;
  - the vocabulary is homed to `ont5-*` rows.

  The disclosures and L4 reconciliations for every new field are at the
  field doc comments; the gap is GAP-65 and the decision D41.
-/

import Ethica.Pars4.Definitions

namespace Ethica.Pars5

open Ethica.Pars1 Ethica.Pars2 Ethica.Pars3 Ethica.Pars4

universe u

/-! ## The Pars V vocabulary world -/

/-- Vocabulary world for Pars V: the primitives the opening propositions
    P5p1–P5p8 and the two stated axioms run on. **Every field is
    vocabulary, not an axiom** — no substantive constraint is committed
    on any of them; the only substantive commitments of the part's
    opening are the two stated AXIOMATA, carried by the separate
    `Pars5Axioms` class (the `Pars1Axioms`/`Pars2Axioms` pattern).
    Extends `Pars4World` (D41, mirroring D33's Pars IV pattern).

    Satisfiability: every field is an unconstrained `→ Prop`, so any
    `Pars4World` instance extends to a `Pars5World` instance by setting
    all fields to `False` — nothing here can make the register
    inconsistent, and no model migration is needed for the Pars I–IV
    witnesses (they instantiate their own worlds, unchanged). The
    shipped Pars V witness `Ethica/Pars5/Models/Witness.lean` inhabits
    the vocabulary non-vacuously. -/
class Pars5World (Thing : Type u) extends Pars4World Thing where
  /-- `ordoEtConnexioIdearumInMente m` : "the thoughts and the ideas of
      things are ordered and connected in mind `m`" — P5p1's first
      clause (*"Prout cogitationes rerumque ideæ ordinantur et
      concatenantur in mente"*). **Reconciled (L4)** with
      `prop_27_parallelism` (2p7's `ordo et connexio idearum idem est ac
      ordo et connexio rerum`, encoded through `intelligibleThrough` and
      `Cause`, not a field) and with the Pars II `intelligibleThrough`:
      same *ordo/connexio* vocabulary, distinct field, no register
      statement ties them. **Disclosed**: the Latin's *prout … ita* is
      the correspondence the demonstratio proves in both directions (see
      `prop_501`), not a causal operator; *ad amussim* ("exactly") is
      carried by the biconditional reading and disclosed, not a separate
      predicate. Consumed by `prop_501`. Vocabulary, no constraint.
      Registry row ont5-ordoEtConnexioIdearumInMente. -/
  ordoEtConnexioIdearumInMente : Thing → Prop

  /-- `ordoEtConnexioAffectionumCorporis b` : "the affections of body
      `b`, or the images of things, are ordered and connected in the
      body" — P5p1's second clause (*"ita corporis affectiones seu rerum
      imagines ad amussim ordinantur et concatenantur in corpore"*). The
      *seu rerum imagines* synonymy is folded into the name (the field
      is over the body; no `imagoRei` argument). **Reconciled (L4)**
      with `affectioCorporis x c` (Pars III: an individual affection of
      a body) and `imagoRei i x` (Pars III): distinct field, no register
      statement ties them. Consumed by `prop_501`. Vocabulary, no
      constraint. Registry row ont5-ordoEtConnexioAffectionumCorporis. -/
  ordoEtConnexioAffectionumCorporis : Thing → Prop

  /-- `causaeExternaeCogitatio m c` : "the thought of external cause `c`
      is present to mind `m`" — P5p2's *"a causæ externæ cogitatione"*
      (the accompanying idea of the external cause; the affect-definition
      VI/VII *concomitante idea causæ externæ*). **Reconciled (L4)**
      with `causaExternaAffectus x p` (Pars III: the external cause of an
      affect), `causaExterna c x` (Pars III: external to a thing) and
      `imaginatur m y`: distinct field, no register statement ties them.
      **Disclosed**: the removal the text performs (*amoveamus*, *hac
      … sublata*) is encoded as the NEGATION `¬ causaeExternaeCogitatio`
      at the consuming theorem — no separate "remove" action field is
      introduced. Consumed by `prop_502`. Vocabulary, no constraint.
      Registry row ont5-causaeExternaeCogitatio. -/
  causaeExternaeCogitatio : Thing → Thing → Prop

  /-- `affectusAliisCogitationibusJunctus a i` : "affect `a` is joined
      to the other thought `i`" — P5p2's *"et aliis jungamus
      cogitationibus"*. **Reconciled (L4)** with `associatioAffectuum`/
      `junctaImaginiTemporis` and `imaginaturAlterumAffectum` (Pars III):
      distinct field, no register statement ties them; the *alius*
      ("other") plurality is carried by the field's name (no set of
      thoughts, disclosed). Consumed by `prop_502`. Vocabulary, no
      constraint. Registry row ont5-affectusAliisCogitationibusJunctus. -/
  affectusAliisCogitationibusJunctus : Thing → Thing → Prop

  /-- `animiFluctuatio m` : "`m` is a vacillation of mind" — P5p2's
      *"animi fluctuationes quæ ex his affectibus oriuntur"*. **Reconciled
      (L4)**: *animi fluctuatio* is the text's word at 3p17s, whose row
      `3p17n` is DEFERRED (quoted, not formalised); no fluctuation field
      existed. This field is new and is NOT identified with the deferred
      scholium's relation (the register ties nothing); the *quæ ex his
      affectibus oriuntur* clause is priced into the §5 bridge `hfluct`
      of `prop_502` (no `oriturEx` argument, disclosed). Unary over the
      mind, not the affect (disclosed). Consumed by `prop_502`.
      Vocabulary, no constraint. Registry row ont5-animiFluctuatio. -/
  animiFluctuatio : Thing → Prop

  /-- `claramDistinctamIdeamFormat m a` : "mind `m` forms a clear and
      distinct idea of affect `a`" — P5p3's *"simulatque ejus claram et
      distinctam formamus ideam"*. **Reconciled (L4)** with
      `IdeaAdequata i` (Pars II: an adequate idea), `cognitioSecundiGeneris`
      and `intrinsecasVeraeIdeae` (Pars II), and `AffectusGeneralis`
      (Pars III: the affect as a confused idea): same clear/distinct
      vocabulary, distinct field, no register statement ties any of
      them. **Disclosed (L8)**: the Latin's *ideam* is kept as its own
      field and NOT identified with `IdeaAdequata` (`IdeaAdequata` is
      predicated of an idea-element, this is a two-place forming
      relation on mind and affect); the demonstratio's 2p21 step (the
      idea differs from the affect only by reason) is priced in the
      bridge. Consumed by `prop_503`. Vocabulary, no constraint. Registry
      row ont5-claramDistinctamIdeamFormat. -/
  claramDistinctamIdeamFormat : Thing → Thing → Prop

  /-- `desinitEssePassio m a` : "affect `a` ceases (for mind `m`) to be
      a passion" — P5p3's *"desinit esse passio"*. **Reconciled (L4)**:
      `Passio m a` is Pars III's D3 EXPLICATIO definition
      (`Affectus a ∧ CausaInadaequata m a`); this field records the
      text's transition claim and is NOT the negation of `Passio` (no
      register statement ties `desinitEssePassio` to `¬ Passio`).
      **Disclosed**: encoding the conclusion as `¬ Passio` would make the
      theorem `Passio m a → … → ¬ Passio m a` unsatisfiable; the
      transition field avoids that and records the claim without
      asserting the affect no longer exists. Consumed by `prop_503`.
      Vocabulary, no constraint. Registry row ont5-desinitEssePassio. -/
  desinitEssePassio : Thing → Thing → Prop

  /-- `clarumDistinctumConceptumFormat m x` : "mind `m` forms a clear
      and distinct concept of `x`" — P5p4's *"aliquem clarum et
      distinctum non possumus formare conceptum"*. **Reconciled (L4)**
      with `claramDistinctamIdeamFormat` (P5p3): the text's words differ
      (*conceptum* here, *ideam* at 5p3) and the two fields are kept
      apart — no register statement identifies them (L8: not silently
      identified). Also distinct from `IdeaAdequata` and
      `cognitioSecundiGeneris`. Consumed by `prop_504`. Vocabulary, no
      constraint. Registry row ont5-clarumDistinctumConceptumFormat. -/
  clarumDistinctumConceptumFormat : Thing → Thing → Prop

  /-- `simpliciterImaginatur m x` : "mind `m` imagines `x` simply (not
      as necessary, nor as possible, nor as contingent)" — P5p5's *"rem
      quam simpliciter et non ut necessariam neque ut possibilem neque ut
      contingentem imaginamur"*. **Reconciled (L4)** with `imaginatur m y`
      (Pars III), `remUtNecessariamImaginatur m x` (P4p11's field),
      `remUtPossibilem`/`remUtContingentem` (no fields) and `imaginatur…`
      predicates: distinct field, no register statement ties them.
      **Disclosed (L7)**: the three negations *non ut necessariam neque
      ut possibilem neque ut contingentem* are FOLDED into the single
      field's name, not encoded as separate negated conjuncts (no
      possible- or contingent-imagining fields exist; `Possibile` and
      `Contingens` are Part IV's ontic definitions, not attitudes).
      Consumed by `prop_505`. Vocabulary, no constraint. Registry row
      ont5-simpliciterImaginatur. -/
  simpliciterImaginatur : Thing → Thing → Prop

  /-- `maximusAffectus a` : "`a` is the greatest of affects" — P5p5's
      *"cæteris paribus omnium est maximus"*. **Reconciled (L4)** with
      the affect-strength comparative `intensior a b` (Pars IV), the
      superlatives `summaAcquiescentia`/`maximaSuiIgnorantia` (Pars IV)
      and `summaMentisVirtus`: distinct field, no register statement
      ties them; **disclosed**: the superlative *omnium* is not a
      quantified ordering (no order/measure field exists — GAP-47
      family), and *cæteris paribus* is not encoded. Consumed by
      `prop_505`. Vocabulary, no constraint. Registry row
      ont5-maximusAffectus. -/
  maximusAffectus : Thing → Prop

  /-- `omnesResUtNecessariasIntelligit m` : "mind `m` understands all
      things as necessary" — P5p6's *"Quatenus mens res omnes ut
      necessarias intelligit"*. **Reconciled (L4)** with `intelligit m x`
      (P4p30/P4p32's cognition field) and `remUtNecessariamImaginatur m x`
      (P4p11's imagining-as-necessary): distinct field, no register
      statement ties them; the *omnes res* universal is carried by the
      name (no `∀ x` argument, disclosed). Consumed by `prop_506`.
      Vocabulary, no constraint. Registry row
      ont5-omnesResUtNecessariasIntelligit. -/
  omnesResUtNecessariasIntelligit : Thing → Prop

  /-- `majoremInAffectusPotentiamHabet m` : "`m` has greater power over
      the affects" — P5p6's *"eatenus majorem in affectus potentiam
      habet"*. **Reconciled (L4)** with `potentior y x` (Pars IV),
      `definiturPotentiaNostra p f` (P4p5) and `imperiumInAffectus`-type
      vocabulary (none): distinct field, no register statement ties them.
      **Disclosed**: the comparative *majorem* has no degree measure
      (GAP-47 family); the *eatenus … eatenus* scope is the theorem's
      implication, not a respect parameter. Consumed by `prop_506`.
      Vocabulary, no constraint. Registry row
      ont5-majoremInAffectusPotentiamHabet. -/
  majoremInAffectusPotentiamHabet : Thing → Prop

  /-- `minusAbAffectibusPatitur m` : "`m` is less passive from the
      affects" — P5p6's *"seu minus ab iisdem patitur"*. **Reconciled
      (L4)** with `Patitur m` (Pars III D2, a def: `∃ e,
      CausaInadaequata m e`) and `Passio m a` (Pars III D3): this field
      is unary over the mind/person and is NOT the def `Patitur` and NOT
      `¬ Passio` (no register statement ties them; disclosed). The *seu*
      of 5p6 pairs this with `majoremInAffectusPotentiamHabet` as one
      claim under two descriptions — encoded as two conjoined fields
      (L7 disclosed; the *seu* is not a disjunction here). Consumed by
      `prop_506`. Vocabulary, no constraint. Registry row
      ont5-minusAbAffectibusPatitur. -/
  minusAbAffectibusPatitur : Thing → Prop

  /-- `utAbsentemContemplatur m x` : "mind `m` contemplates `x` as
      absent" — P5p7's *"quas ut absentes contemplamur"*. **Reconciled
      (L4)** with `imaginatur m y` (Pars III), `remPraeteritamImaginatur`
      and `remUtNecessariamImaginatur` (Pars IV): distinct field, no
      register statement ties them. **Disclosed**: the *ut absentem*
      is carried by the field's name (no absence predicate); the
      demonstratio's 2p17 route (the thing is regarded as absent because
      the body is affected by another affect excluding its existence) is
      priced in the bridge. Consumed by `prop_507`. Vocabulary, no
      constraint. Registry row ont5-utAbsentemContemplatur. -/
  utAbsentemContemplatur : Thing → Thing → Prop

  /-- `idemSemperManet a` : "affect `a` stays always the same" —
      P5p7's *"talis affectus idem semper manet"*. **Reconciled (L4)**
      with `inconstans a` (Pars III) and the deferred `3p17n`
      *animi fluctuatio*: distinct field, no register statement ties
      them. **Disclosed**: *semper* is carried by the field's name, not
      a temporal operator (GAP-25 family). Consumed by `prop_507`.
      Vocabulary, no constraint. Registry row ont5-idemSemperManet. -/
  idemSemperManet : Thing → Prop

  /-- `aCausisExternisNonFovetur b` : "affect `b` is not fed by its
      external causes" — P5p7's *"quique a suis causis externis non
      foventur"*. **Reconciled (L4)** with `causaExternaAffectus x p`
      (Pars III), `causaExterna c x` and `fovetur`-vocabulary (none):
      distinct field, no register statement ties them. The negation is
      carried by the name (no separate "fed" field, disclosed). Consumed
      by `prop_507`. Vocabulary, no constraint. Registry row
      ont5-aCausisExternisNonFovetur. -/
  aCausisExternisNonFovetur : Thing → Prop

  /-- `pluribusCausisSimulConcurrentibusExcitatur a` : "affect `a` is
      excited by several simultaneously concurring causes" — P5p8's
      *"a pluribus causis simul concurrentibus excitatur"*. **Reconciled
      (L4)** with `causaExternaAffectus x p` (Pars III), `causaExterna`
      and `simulAffecta` (Pars III): distinct field, no register
      statement ties them; the plural *pluribus* is carried by the name
      (no counting, disclosed — GAP-47 family). Consumed by `prop_508`.
      Vocabulary, no constraint. Registry row
      ont5-pluribusCausisSimulConcurrentibusExcitatur. -/
  pluribusCausisSimulConcurrentibusExcitatur : Thing → Prop

  /-- `paucioribusCausisExcitatur b` : "affect `b` is excited by fewer
      causes" — P5p8's Demonstratio *"quam si pauciores essent"*. The
      Latin's comparative clause is turned into the comparison's second
      relatum (disclosed); **reconciled (L4)** with
      `pluribusCausisSimulConcurrentibusExcitatur` (distinct; neither is
      the other's negation, no register statement ties them) and with
      `causaExternaAffectus`: distinct field, no counting. Consumed by
      `prop_508`. Vocabulary, no constraint. Registry row
      ont5-paucioribusCausisExcitatur. -/
  paucioribusCausisExcitatur : Thing → Prop

  /-- `actio a` : "`a` is an action" — Axioma I's *"duæ contrariæ
      actiones excitentur"*. **Reconciled (L4)** with Pars III's
      `Actio m x` (def: `Affectus x ∧ CausaAdequata m x`, two-place and
      tied to adequate causation): this field is unary and is the axiom's
      own general *actio*; distinct, no register statement ties them
      (L8 disclosed: not identified with adequate-causation action, and
      no type shift of `Actio`). Also distinct from `Affectus`. Used in
      the stated Axioma I. Vocabulary, no constraint. Registry row
      ont5-actio. -/
  actio : Thing → Prop

  /-- `mutatioFieri a` : "a change is made in `a`" — Axioma I's *"vel in
      utraque vel in una sola mutatio fieri"*. **Reconciled (L4)** with
      `transitioAdMajoremPerfectionem`/`transitioAdMinoremPerfectionem`
      (Pars III transition fields) and `mutationemPatitur` (P4p4):
      distinct field, no register statement ties them. **Disclosed**:
      *necessario* is the axiom's assertion; the *vel in utraque vel in
      una sola* alternative is encoded as a plain disjunction over the
      two actions (`mutatioFieri a ∨ mutatioFieri b`, inclusive — the
      "both or one only" contrast is not exclusive, disclosed). Used in
      the stated Axioma I. Vocabulary, no constraint. Registry row
      ont5-mutatioFieri. -/
  mutatioFieri : Thing → Prop

  /-- `desinuntContrariaeEsse a b` : "`a` and `b` cease to be contrary"
      — Axioma I's *"donec desinant contrariæ esse"*. **Reconciled (L4)**
      with `contrarius a b` (P4p33–P4p35's field) and `opponitur`
      (Pars III): distinct field, no register statement ties them.
      **Disclosed**: *donec* is not a temporal operator — the field
      records the cessation the change continues towards, with no time
      or "until" semantics (GAP-25 family). Used in the stated Axioma I.
      Vocabulary, no constraint. Registry row
      ont5-desinuntContrariaeEsse. -/
  desinuntContrariaeEsse : Thing → Thing → Prop

  /-- `effectus e c` : "`e` is an effect of `c`" — Axioma II's
      *"Effectus potentia definitur potentia ipsius causæ"*. **Reconciled
      (L4)** with Pars III's `causaExterna c x` and `causaPerSe`/
      `causaPerAccidens`: distinct field, no register statement ties
      them; the Part I `Cause` lives on the other world and is not tied.
      Used in the stated Axioma II. Vocabulary, no constraint. Registry
      row ont5-effectus. -/
  effectus : Thing → Thing → Prop

  /-- `essentiaPerCausaeEssentiamExplicatur e c` : "the essence of `e`
      is explained (or defined) by the essence of its cause `c`" —
      Axioma II's *"quatenus ejus essentia per ipsius causæ essentiam
      explicatur vel definitur"*. **Reconciled (L4)** with
      `pertinetEssentiae y x` (Pars I/II) and `estActualisEssentia e h`
      (Pars III): distinct field, no register statement ties them;
      **disclosed (L7)**: *explicatur vel definitur* is folded into the
      single field's name (the two verbs are synonymously paired by
      *vel*, not encoded as alternatives). Used in the stated Axioma II.
      Vocabulary, no constraint. Registry row
      ont5-essentiaPerCausaeEssentiamExplicatur. -/
  essentiaPerCausaeEssentiamExplicatur : Thing → Thing → Prop

  /-- `effectusPotentiaDefiniturPotentiaCausae e c` : "the power of
      effect `e` is defined by the power of its cause `c`" — Axioma II's
      *"Effectus potentia definitur potentia ipsius causæ"*. **Reconciled
      (L4)** with `definiturPotentiaCausaeExternae p x` (P4p5: a
      passion's power defined by an external cause's power compared with
      our own) and `definiturPotentiaNostra`: distinct field, no register
      statement ties them; the general *effectus/causa* wording is NOT
      identified with P4p5's passion/external-cause wording (L8,
      disclosed). Used in the stated Axioma II. Vocabulary, no
      constraint. Registry row
      ont5-effectusPotentiaDefiniturPotentiaCausae. -/
  effectusPotentiaDefiniturPotentiaCausae : Thing → Thing → Prop

/-! ## The two stated axioms of Pars V -/

open EthicaWorld Pars2World Pars3World Pars4World Pars5World

/-- The two AXIOMATA of Pars V (Latin: `texts/ethica5_la.txt`, the
    `AXIOMATA` block directly after the PREFATIO; there are no Part V
    DEFINITIONES). Each is a stated axiom of the part, not an auxiliary
    commitment (`Pars1Axioms`/`Pars2Axioms`/`Pars4Axioms` pattern);
    `ax`-prefixed so `scripts/gen_coverage.py` enumerates them from
    `Ethica/Pars5/Definitions.lean` in `AXIOM_FIELD_FILES`; registry rows
    `5a1` and `5a2`. -/
class Pars5Axioms (Thing : Type u) [Pars5World Thing] : Prop where
  /-- Axioma I: *"Si in eodem subjecto duæ contrariæ actiones excitentur,
      debebit necessario vel in utraque vel in una sola mutatio fieri
      donec desinant contrariæ esse."* Encoding: `∀ a b, actio a →
      actio b → inEodemSubjecto a b → contrarius a b → (mutatioFieri a ∨
      mutatioFieri b) ∧ desinuntContrariaeEsse a b`. **Disclosed**:
      *actiones* is typed by the unary `actio` (the axiom's own word, not
      Pars III's `Actio`); *duæ* is two items `a b`; *in eodem subjecto*
      is Pars III's binary `inEodemSubjecto a b` (same subject; not a
      subject argument); the *vel in utraque vel in una sola* alternative
      is a plain inclusive disjunction (not exclusive); *donec* is no
      temporal operator (`desinuntContrariaeEsse` records the cessation) —
      the flattening is a real loss of structure: the change is not tied to
      the cessation (two independent conjuncts); *vel in utraque vel in una
      sola* = at least one, so the inclusive `∨` is exact, not a weakening;
      the Latin's *necessario* is the axiom's own assertion. No order or
      well-foundedness properties are committed. -/
  ax51_duaeContrariaeActionesInEodemSubjecto :
    ∀ (a b : Thing), actio a → actio b → inEodemSubjecto a b →
      contrarius a b → (mutatioFieri a ∨ mutatioFieri b) ∧ desinuntContrariaeEsse a b

  /-- Axioma II: *"Effectus potentia definitur potentia ipsius causæ
      quatenus ejus essentia per ipsius causæ essentiam explicatur vel
      definitur. Patet hoc axioma ex propositione 7 partis III."*
      Encoding: `∀ e c, effectus e c → essentiaPerCausaeEssentiamExplicatur
      e c → effectusPotentiaDefiniturPotentiaCausae e c`. **Disclosed**:
      *explicatur vel definitur* is folded into the single field
      `essentiaPerCausaeEssentiamExplicatur`; the text's cross-reference
      *Patet hoc axioma ex propositione 7 partis III* is recorded
      verbatim at row `5a2` (P3p7 is not mechanised as a call here; the
      axiom is stated, not derived). *quatenus ejus essentia per ipsius causæ
      essentiam explicatur* is the SECOND antecedent (material implication) —
      the safe, weaker reading. No measure field; the definitional
      force is the field's name. -/
  ax52_effectusPotentiaDefiniturPotentiaCausae :
    ∀ (e c : Thing), effectus e c → essentiaPerCausaeEssentiamExplicatur e c →
      effectusPotentiaDefiniturPotentiaCausae e c

end Ethica.Pars5
