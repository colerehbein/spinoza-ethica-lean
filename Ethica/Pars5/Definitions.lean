/-
  Spinoza, *Ethica Ordine Geometrico Demonstrata*
  Pars V — De potentia intellectus seu de libertate humana

  The opening of Part V: the PRAEFATIO (its gist), the two AXIOMATA
  (I–II) and the vocabulary on which P5p1–P5p42 run. Part V HAS NO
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
    P5p1–P5p42 and the two stated axioms run on. **Every field is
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
      row ont5-claramDistinctamIdeamFormat.

      **Reconciled (L4) with `clarumDistinctumConceptumFormat`** (row ont5-clarumDistinctumConceptumFormat): distinct fields — P5p3's *ideam* vs P5p4's *conceptum*; kept apart, no register identification. -/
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
      constraint. Registry row ont5-utAbsentemContemplatur.

      **Reconciled (L4) with Pars II's `utPraesensContemplatur`** (row ont2-utPraesensContemplatur): distinct fields, no register tie — absent vs present-to-self regarding, anchors 5p7 vs 2p17/2p17c; same `contemplari` family. (This row already records distinctness from `imaginatur` and the Pars IV temporal-imagination fields.) -/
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
      row ont5-effectus.

      **Reconciled (L4) with Pars II's `Affectus`** (row ont2-Affectus): distinct — *effectus* (effect, binary relation here) vs *affectus* (affect, unary predicate); different words, arity and anchor, no register tie. -/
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

  -- ---------------------------------------------------------------
  -- P5p9–P5p18 vocabulary (rows ont5-*)
  -- ---------------------------------------------------------------

  /-- `adPluresDiversasCausasRefertur a` : "affect `a` is referred to
      several and diverse causes" — P5p9's *"Affectus qui ad plures et
      diversas causas refertur"*. **Reconciled (L4)** with
      `pluribusCausisSimulConcurrentibusExcitatur` (P5p8: distinct field,
      no register statement ties them; the 5p8 word is *excitatur*, this
      one *refertur*, and 5p9 adds the mind-contemplation clause carried
      separately by `causasCumAffectuSimulContemplatur`), with
      `causaExternaAffectus` (Pars III) and with P4p66's
      `adUnamVelAliquotNecOmnesPartesRefertur`: distinct, no tie.
      **Disclosed (L7)**: the plural *plures et diversas* is carried by
      the name (no counting/degree; GAP-47 family). Consumed by
      `prop_509`. Vocabulary, no constraint. Registry row
      ont5-adPluresDiversasCausasRefertur. -/
  adPluresDiversasCausasRefertur : Thing → Prop

  /-- `adUnamSolamVelPaucioresCausasRefertur b` : "affect `b` is referred
      to one sole or fewer causes" — P5p9's *"qui ad unam solam vel
      pauciores causas refertur"*. The Latin's alternative *unam solam
      vel pauciores* is folded into the single field name (L7,
      disclosed); **reconciled (L4)** with
      `adPluresDiversasCausasRefertur` (distinct; neither is the other's
      negation, no register tie), `paucioribusCausisExcitatur` (P5p8:
      distinct word *excitatur*, no tie) and `causaExternaAffectus`.
      No counting (GAP-47 family). Consumed by `prop_509`.
      Vocabulary, no constraint. Registry row
      ont5-adUnamSolamVelPaucioresCausasRefertur. -/
  adUnamSolamVelPaucioresCausasRefertur : Thing → Prop

  /-- `causasCumAffectuSimulContemplatur m a` : "mind `m` contemplates,
      together with affect `a`, the causes to which `a` is referred" —
      P5p9's *"quas mens cum ipso affectu simul contemplatur"* and
      P5p11's *"quas omnes mens (per hypothesin) ex ipso affectu simul
      contemplatur"*. **Reconciled (L4)** with `utAbsentemContemplatur`
      (P5p7: contemplates a thing as absent), `imaginatur` (Pars III)
      and `causas...`-vocabulary (none): distinct field, no register
      statement ties them; **disclosed (L8)**: two-place (mind, affect),
      not a thing-contemplation field, and the plural causes are carried
      by the name (no set/counting). Consumed by `prop_509` and
      `prop_511`. Vocabulary, no constraint. Registry row
      ont5-causasCumAffectuSimulContemplatur. -/
  causasCumAffectuSimulContemplatur : Thing → Thing → Prop

  /-- `minusNoxius a b` : "affect `a` is less harmful than affect `b`" —
      P5p9's *"minus noxius est … quam alius æque magnus affectus qui
      ad unam solam vel pauciores causas refertur"*. **Reconciled (L4)**
      with `noxiumHomini` (a thing harmful to man: distinct role)
      and `intensior` (P4 affect-strength comparative: distinct
      predicate, no register tie; harm is not strength). **Disclosed
      (L7/L8)**: the comparison is a binary predicate over affects with
      no degree measure (GAP-47 family); the *æque magnus* control is
      not separately encoded (no degree/equality field). Consumed by
      `prop_509`. Vocabulary, no constraint. Registry row
      ont5-minusNoxius. -/
  minusNoxius : Thing → Thing → Prop

  /-- `minusPatiturPerAffectum m a b` : "mind `m` is less passive through
      affect `a` than through affect `b`" — P5p9's *"minus per ipsum
      patimur … quam … alius æque magnus affectus"*. **Reconciled (L4)**
      with Pars III D2's `Patitur` (a def: `∃ e, CausaInadaequata m e`)
      and `minusAbAffectibusPatitur` (P5p6, unary over the mind):
      distinct field, no register statement ties them; **disclosed
      (L8)**: three-place comparison over (mind, affect, affect), not a
      restatement of `Patitur`. No degree (GAP-47 family). Consumed by
      `prop_509`. Vocabulary, no constraint. Registry row
      ont5-minusPatiturPerAffectum. -/
  minusPatiturPerAffectum : Thing → Thing → Thing → Prop

  /-- `minusAfficiturErgaUnamquamqueCausam m a b` : "mind `m` is less
      affected towards each single cause through affect `a` than through
      affect `b`" — P5p9's *"erga unamquamque causam minus afficimur
      quam … alius æque magnus affectus"*. **Reconciled (L4)** with
      `affectusErgaRem` (P4p10: an affect towards a thing),
      `afficiturMente` (P3p14) and `imaginatur`: distinct field, no
      register tie. **Disclosed (L7/L8)**: the *unamquamque* universal
      over causes is carried by the name (no per-cause quantification
      argument), and the field is a three-place comparison over (mind,
      affect, affect) with no degree measure (GAP-47 family). Consumed
      by `prop_509`. Vocabulary, no constraint. Registry row
      ont5-minusAfficiturErgaUnamquamqueCausam. -/
  minusAfficiturErgaUnamquamqueCausam : Thing → Thing → Thing → Prop

  /-- `affectibusNaturaeContrariisNonConflictatur m` : "`m` is not
      conflicted by affects contrary to its nature" — P5p10's
      *"Quamdiu affectibus qui nostræ naturæ sunt contrarii, non
      conflictamur"*. **Reconciled (L4/L8)** with P4p33's
      `affectibusPassionumConflictatur` (the same passive vocabulary,
      but there the conflicts are *passiones*, here affects *contrary to
      our nature*; distinct field, no register statement ties them) and
      with `contrarius` (P4p33–35: its second argument is the
      person/nature, not identified with this unary predicate). The
      negation *non* is in the name (L7, disclosed); *quamdiu* is no
      temporal operator (GAP-25 family, disclosed). Consumed by
      `prop_510`. Vocabulary, no constraint. Registry row
      ont5-affectibusNaturaeContrariisNonConflictatur. -/
  affectibusNaturaeContrariisNonConflictatur : Thing → Prop

  /-- `potestatemHabetOrdinandiAffectionesCorporisSecundumIntellectum m`
      : "mind `m` has the power of ordering and concatenating the
      affections of the body according to the order of the intellect" —
      P5p10's *"tamdiu potestatem habemus ordinandi et concatenandi
      corporis affectiones secundum ordinem ad intellectum"*.
      **Reconciled (L4)** with `ordoEtConnexioAffectionumCorporis`
      (P5p1: the order/connection correspondence, not a power),
      `potestasEfficiendiPerLegesSuaeNaturae` (Pars IV),
      `majoremInAffectusPotentiamHabet` (P5p6) and `actio`: distinct
      field, no register statement ties them. **Disclosed (L7/L8)**:
      *ordinandi et concatenandi* and *secundum ordinem ad intellectum*
      are folded into the name; the *tamdiu* temporal scope is the
      theorem's implication, not encoded. Consumed by `prop_510`.
      Vocabulary, no constraint. Registry row
      ont5-potestatemHabetOrdinandiAffectionesCorporisSecundumIntellectum.
      -/
  potestatemHabetOrdinandiAffectionesCorporisSecundumIntellectum : Thing → Prop

  /-- `adPluresResRefertur i` : "image `i` is referred to more things" —
      P5p11's *"Quo imago aliqua ad plures res refertur"*. **Reconciled
      (L4)** with `imagoRei` (Pars III: image-to-thing arrow),
      `refertur` (base layer: the *refertur ad* relation) and
      `causas`-reference fields of P5p9/P5p11: distinct field, no
      register statement ties them; the *plures* plurality is in the
      name (no counting, GAP-47 family). **Disclosed (L8)**: "objects"
      and "things" are the same `Thing` sort here (no object/thing
      type split in the register). Consumed by `prop_511`. Vocabulary,
      no constraint. Registry row ont5-adPluresResRefertur. -/
  adPluresResRefertur : Thing → Prop

  /-- `adPaucioresResRefertur j` : "image `j` is referred to fewer
      things" — the comparison's second relatum for P5p11's *quo …
      eo* proportion (disclosed, the same device as P5p8's
      `paucioribusCausisExcitatur`). **Reconciled (L4)** with
      `adPluresResRefertur` (distinct; neither is the other's negation,
      no register tie) and `imagoRei`: distinct field, no counting.
      Consumed by `prop_511`. Vocabulary, no constraint. Registry row
      ont5-adPaucioresResRefertur. -/
  adPaucioresResRefertur : Thing → Prop

  /-- `frequentiorSeuSaepiusViget i j` : "image `i` is more frequent,
      or more often vivid, than image `j`" — P5p11's *"eo frequentior
      est seu sæpius viget"* and P5p13's *"eo sæpius viget"*.
      **Reconciled (L4)** with `inconstans` (P3p17), `idemSemperManet`
      (P5p7) and `intensior` (P4: affect strength, not frequency):
      distinct field, no register statement ties them. **Disclosed
      (L7/L8)**: the *seu* synonymy (*frequentior* = *sæpius viget*) is
      folded into one binary predicate; *sæpius* is carried by the name,
      not a temporal operator (GAP-25 family); no frequency measure
      (GAP-47 family). Consumed by `prop_511` and `prop_513`.
      Vocabulary, no constraint. Registry row
      ont5-frequentiorSeuSaepiusViget. -/
  frequentiorSeuSaepiusViget : Thing → Thing → Prop

  /-- `mentemMagisOccupat m i j` : "image `i` occupies mind `m` more
      than image `j`" — P5p11's *"et (per propositionem 8 hujus) mentem
      magis occupat"*. **Reconciled (L4)** with `imaginatur` (Pars III),
      `affectusAliisCogitationibusJunctus` (P5p2), `frequentiorSeuSaepiusViget`
      (distinct: occupation of the mind is a separate clause) and
      `maximusAffectus` (P5p5): distinct field, no register tie.
      **Disclosed (L7/L8)**: three-place (mind, image, image) comparison
      with no degree measure; `prop_508`'s `intensior` is NOT identified
      with it (L8: the demonstratio cites 5p8 for this step, but the
      conclusion here is *occupat*, not *major est*). Consumed by
      `prop_511`. Vocabulary, no constraint. Registry row
      ont5-mentemMagisOccupat. -/
  mentemMagisOccupat : Thing → Thing → Thing → Prop

  /-- `clareEtDistincteIntelligit m x` : "mind `m` clearly and distinctly
      understands `x`" — P5p12's *"res quas clare et distincte
      intelligimus"* and P5p15's *"Qui se suosque affectus clare et
      distincte intelligit"*. **Reconciled (L4/L8)** with `intelligit`
      (P4p26/P4p28: understands, without the clarity/distinctness
      modifier — distinct field, no register statement ties them),
      `claramDistinctamIdeamFormat` (P5p3: forms a clear(distinct) idea
      of an AFFECT), `clarumDistinctumConceptumFormat` (P5p4: forms a
      clear(distinct) concept of a thing), `cognitioSecundiGeneris` /
      `cognitioTertiiGeneris`: distinct field, no tie. **Disclosed
      (L8)**: the *se* of 5p15 is `m` in the object slot, and *suos
      affectus* is applied to an affect element (no set of affects).
      Consumed by `prop_512` and `prop_515`. Vocabulary, no constraint.
      Registry row ont5-clareEtDistincteIntelligit. -/
  clareEtDistincteIntelligit : Thing → Thing → Prop

  /-- `faciliusImaginiJungitur i j k` : "image `i` is joined more easily
      to image `j` than to image `k`" — P5p12's *"Rerum imagines
      facilius imaginibus … junguntur quam aliis"*. **Reconciled (L4/L8)**
      with `junctaImaginiTemporis` (P3p18: image joined to the image of
      time), `affectusAliisCogitationibusJunctus` (P5p2: affect joined
      to other thoughts), `imagoRei` (Pars III) and `imaginatur`: distinct
      field, no register statement ties them; three-place comparison
      over (image, image, image), no degree measure (GAP-47 family).
      Consumed by `prop_512`. Vocabulary, no constraint. Registry row
      ont5-faciliusImaginiJungitur. -/
  faciliusImaginiJungitur : Thing → Thing → Thing → Prop

  /-- `pluribusAliisImaginibusJuncta i` : "image `i` is joined to more
      other images" — P5p13's *"Quo imago aliqua pluribus aliis juncta
      est"*. **Reconciled (L4)** with `junctaImaginiTemporis` (P3p18), `faciliusImaginiJungitur`
      (P5p12) and `imagoRei`: distinct field, no register tie; the
      *pluribus aliis* plurality is in the name (no counting, GAP-47
      family). Consumed by `prop_513`. Vocabulary, no constraint.
      Registry row ont5-pluribusAliisImaginibusJuncta. -/
  pluribusAliisImaginibusJuncta : Thing → Prop

  /-- `paucioribusAliisImaginibusJuncta j` : "image `j` is joined to
      fewer other images" — the comparison's second relatum for P5p13's
      *quo … eo* proportion (disclosed, the P5p8 device). **Reconciled
      (L4)** with `pluribusAliisImaginibusJuncta` (distinct; neither is
      the other's negation, no register tie) and `faciliusImaginiJungitur`:
      distinct field, no counting. Consumed by `prop_513`. Vocabulary,
      no constraint. Registry row ont5-paucioribusAliisImaginibusJuncta.
      -/
  paucioribusAliisImaginibusJuncta : Thing → Prop

  /-- `potestOmnesAffectionesAdDeiIdeamReferre m` : "mind `m` can bring
      it about that all affections of the body (or images of things) are
      referred to the idea of God" — P5p14's *"Mens efficere potest ut
      omnes corporis affectiones seu rerum imagines ad Dei ideam
      referantur"*. **Reconciled (L4)** with `refertur` (base layer:
      the *refertur ad* relation), `adUnamVelAliquotNecOmnesPartesRefertur`
      (P4p66: refers to one or some but not all parts), `deiCognitio`
      (P4p28) and `deumCognoscit` (P4p28): distinct field, no register
      statement ties them. **Disclosed (L7/L8)**: *omnes* is carried by
      the name (no universal argument), *seu rerum imagines* is folded
      in (one class under two names), *potest* is the bridge's
      capability licence, and the idea of God is named, not a separate
      `Idea` element. Consumed by `prop_514`. Vocabulary, no constraint.
      Registry row ont5-potestOmnesAffectionesAdDeiIdeamReferre. -/
  potestOmnesAffectionesAdDeiIdeamReferre : Thing → Prop

  /-- `eoMagisDeumAmatQuoMagisSeSuosqueAffectusIntelligit m g` : "mind
      `m` loves God `g` the more, the more it understands itself and its
      affects" — P5p15's *"Deum amat et eo magis quo se suosque affectus
      magis intelligit"*. **Reconciled (L4)** with `Amor m g` (Pars III:
      the love relation itself, consumed separately in `prop_515`),
      `deumCognoscit` (P4p28), `intensior` (P4 affect-strength) and
      `summaAcquiescentia` (P4p52): distinct field, no register
      statement ties them. **Disclosed (L7/L8)**: the proportional *eo
      magis quo* is folded into a binary field over (mind, God) with no
      degree/intensity measure (GAP-47 family); *se suosque affectus* is
      in the name, applied instance-wise to one affect. Consumed by
      `prop_515`. Vocabulary, no constraint. Registry row
      ont5-eoMagisDeumAmatQuoMagisSeSuosqueAffectusIntelligit. -/
  eoMagisDeumAmatQuoMagisSeSuosqueAffectusIntelligit : Thing → Thing → Prop

  /-- `amorErgaDeumJunctusOmnibusCorporisAffectionibus m g` : "the love
      of mind `m` towards God `g` is joined to all affections of its
      body" — P5p16's *"Est enim hic amor junctus omnibus corporis
      affectionibus (per propositionem 14 hujus)"*. **Reconciled (L4)**
      with `Amor m g` (Pars III), `affectusAliisCogitationibusJunctus`
      (P5p2) and `junctaImaginiTemporis` (P3p18): distinct field, no
      register tie. **Disclosed (L7/L8)**: *omnibus* is in the name (no
      universal argument); the field is binary over (mind, God) rather
      than carrying a body element. Consumed by `prop_516`. Vocabulary,
      no constraint. Registry row
      ont5-amorErgaDeumJunctusOmnibusCorporisAffectionibus. -/
  amorErgaDeumJunctusOmnibusCorporisAffectionibus : Thing → Thing → Prop

  /-- `amorErgaDeumAbOmnibusCorporisAffectionibusFovetur m g` : "the
      love of mind `m` towards God `g` is fostered by all affections of
      its body" — P5p16's *"quibus omnibus fovetur (per propositionem 15
      hujus)"*. **Reconciled (L4)** with `aCausisExternisNonFovetur`
      (P5p7: not fed by external causes) and `Amor m g`: distinct field,
      no register tie. **Disclosed (L7/L8)**: *omnibus* in the name, no
      universal argument; binary over (mind, God). Consumed by
      `prop_516`. Vocabulary, no constraint. Registry row
      ont5-amorErgaDeumAbOmnibusCorporisAffectionibusFovetur. -/
  amorErgaDeumAbOmnibusCorporisAffectionibusFovetur : Thing → Thing → Prop

  /-- `amorErgaDeumMentemMaximeOccupat m g` : "the love of mind `m`
      towards God `g` holds the chief place in the mind" — P5p16's
      *"Hic erga Deum amor mentem maxime occupare debet"*. **Reconciled
      (L4)** with `mentemMagisOccupat` (P5p11: comparative, distinct
      field, no register tie), `maximusAffectus` (P5p5) and `Amor m g`:
      distinct field, no tie. **Disclosed (L7/L8)**: the superlative
      *maxime* is in the name, with no degree/order measure (GAP-47
      family); *debet* is the bridge's normative/modal force, not a
      separate operator. Consumed by `prop_516`. Vocabulary, no
      constraint. Registry row
      ont5-amorErgaDeumMentemMaximeOccupat. -/
  amorErgaDeumMentemMaximeOccupat : Thing → Thing → Prop

  /-- `expersPassionum g` : "`g` is without passions" — P5p17's *"Deus
      expers est passionum"*. **Reconciled (L4)** with Pars III's
      `Passio m a` (def: `Affectus a ∧ CausaInadaequata m a`),
      `Patitur m` (D2) and `affectibusPassionumConflictatur` (P4p33):
      distinct unary predicate, no register statement ties it to
      `∀ a, ¬ Passio g a` (L8 disclosed: it is not defined as that
      negation). Consumed by `prop_517`. Vocabulary, no constraint.
      Registry row ont5-expersPassionum. -/
  expersPassionum : Thing → Prop

  /-- `nulloLaetitiaeAutTristitiaeAffectuAfficitur g` : "`g` is affected
      by no affect of joy or sadness" — P5p17's *"nec ullo lætitiæ aut
      tristitiæ affectu afficitur"*. **Reconciled (L4)** with
      `Laetitia`/`Tristitia` (Pars III affect defs II/III),
      `afficiturMente` (P3p14: mind affected by affect) and
      `transitioAdMajoremPerfectionem`/`transitioAdMinoremPerfectionem`
      (the thin primitives behind joy/sadness): distinct field, no
      register tie. **Disclosed (L7/L8)**: the *nullo … aut* negative
      universal is folded into the name (no quantifier argument), and
      the field is predicated of `g` (God), not of a mind. Consumed by
      `prop_517`. Vocabulary, no constraint. Registry row
      ont5-nulloLaetitiaeAutTristitiaeAffectuAfficitur. -/
  nulloLaetitiaeAutTristitiaeAffectuAfficitur : Thing → Prop

  /-- `ideaDeiInNobisAdequata m` : "the idea of God which is in us is
      adequate and perfect" — P5p18's *"Idea Dei quæ in nobis est, est
      adæquata et perfecta"*. **Reconciled (L4)** with `deiCognitio`
      (P4p28: cognition of God), `deumCognoscit` (P4p28),
      `IdeaAdequata` (Pars II D4) and `Vera` (2p32): distinct field, no
      register tie. **Reconciled also with Pars II's `cognitioEssentiaeDei`**
      (2p46's subject term; mechanised `prop_246_cognitionOfDeiEssentiaAdequate`,
      `prop_247_mindKnowsDeiEssentiam`) — which 5p18's own demonstratio cites
      as ground; distinct: a MIND-INDEXED unary predicate `ideaDeiInNobisAdequata m`
      vs the existential cognition-of-God's-essence idiom. **Disclosed
      (L7/L8)**: *in nobis* is carried by the unary predicate over the
      person `m`; *perfecta* is folded into the name with *adaequata* —
      NOTE the 2p46 precedent deliberately left *et perfecta* UNENCODED
      ('NOT faked', since no adequacy→perfection bridge exists): here
      *perfecta* is folded into this field's name as a label for the
      composite phrase, NOT a separate perfection predicate; the idea
      itself is not a separate element here. Consumed by `prop_518`. Vocabulary, no constraint.
      Registry row ont5-ideaDeiInNobisAdequata. -/
  ideaDeiInNobisAdequata : Thing → Prop

  -- ---------------------------------------------------------------
  -- P5p19–P5p28 vocabulary (rows ont5-*) — the eternal-mind block
  -- ---------------------------------------------------------------

  /-- `conaturUtDeusIpsumContraAmet m g` : "mind `m` strives that God
      `g` should love `m` in return" — P5p19's *"conari non potest ut
      Deus ipsum contra amet"*. **Reconciled (L4)** with `conatus c x`
      (Pars III: a conatus of a thing), the `conatusAd-*` target family
      (`conatusAdImaginandum`, `conatusAdPotiendum`, …, Pars III),
      `cupit m x` (Pars III: desire) and `Amor m g` (Pars III: love):
      distinct field, no register statement ties any of them.
      **Disclosed (L7/L8)**: the *ut* + subjunctive clause (*ut Deus
      ipsum contra amet*) is folded into the name; *contra* ("in
      return") is carried by `IpsumContraAmet`, and the embedded content
      — God's love in return — is NOT asserted and NOT identified with
      `Amor g m` (no register tie; the proposition denies the striving,
      not the reciprocal love). Two-place over (mind, God), not an
      element-level conatus relation. Consumed by `prop_519`. Vocabulary,
      no constraint. Registry row ont5-conaturUtDeusIpsumContraAmet. -/
  conaturUtDeusIpsumContraAmet : Thing → Thing → Prop

  /-- `inquinaturInvidia m g` : "the love of mind `m` towards God `g` is
      stained by the affect of envy" — P5p20's *"neque invidiæ neque
      zelotypiæ affectu inquinari potest"*. **Reconciled (L4)** with
      `invidet x y` (P3p55: one man envies another — a two-place relation
      between persons), the affect definitions (P3 affect def XXIII,
      *Invidia*), `Amor m g` (Pars III) and `inquinaturZelotypia` (P5p20,
      the sibling field, distinct and not its negation): distinct field,
      no register statement ties them. **Disclosed (L8)**: the field is
      binary over (mind, God) — the *love towards God* whose staining is
      at issue is folded into the name, not a separate argument; the
      negation *neque* is the theorem's `¬`, not the field. Consumed by
      `prop_520`. Vocabulary, no constraint. Registry row
      ont5-inquinaturInvidia. -/
  inquinaturInvidia : Thing → Thing → Prop

  /-- `inquinaturZelotypia m g` : "the love of mind `m` towards God `g`
      is stained by the affect of jealousy" — P5p20's *"neque invidiæ
      neque zelotypiæ affectu inquinari potest"*. **Reconciled (L4)**
      with `inquinaturInvidia` (P5p20, sibling, distinct and not its
      negation), `invidet` (P3p55), and `prop_335_zelotypiaOdium` (P3p35:
      mechanised, its conclusion is the love/hate/jealousy affect
      configuration, NOT this staining predicate): distinct field, no
      register statement ties them. **Disclosed (L7/L8)**: the
      demonstrating text's cross-reference (*definitionem zelotypiæ, quam
      vide in scholio propositionis 35 partis III*, the *zelotypia* note
      deferred at 3p35n) is priced in the bridge and NOT mechanised as a
      separate field; binary over (mind, God), the love folded; the
      negation is the theorem's `¬`. Consumed by `prop_520`. Vocabulary, no constraint. Registry row
      ont5-inquinaturZelotypia. -/
  inquinaturZelotypia : Thing → Thing → Prop

  /-- `eoMagisFoveturQuoPluresHominesEodemAmorisVinculoCumDeoJunctosImaginatur
      m g` : "the love of mind `m` towards God `g` is the more fostered
      the more men it imagines joined to God by the same bond of love" —
      P5p20's *"eo magis fovetur quo plures homines eodem amoris vinculo
      cum Deo junctos imaginamur"*. **Reconciled (L4)** with
      `amorErgaDeumAbOmnibusCorporisAffectionibusFovetur` (P5p16), `Amor m g`,
      `imaginatur m y` (Pars III), `frequentiorSeuSaepiusViget` (P5p11)
      and `eoMagisDeumAmatQuoMagisSeSuosqueAffectusIntelligit` (P5p15):
      distinct field, no register statement ties them. **Disclosed
      (L7/L8)**: the proportional *eo magis quo* is folded into the name
      with no degree measure (GAP-47 family); the *plures homines* plural
      is carried by the name (no quantifier/counting); *eodem amoris
      vinculo* is in the name; binary over (mind, God) rather than a
      plural predicate over men; the Latin's *imaginamur* (first-person
      plural, "we imagine") is re-indexed onto the mind `m` in the name (as
      5p24's *intelligimus*). Consumed by `prop_520`. Vocabulary, no
      constraint. Registry row
      ont5-eoMagisFoveturQuoPluresHominesEodemAmorisVinculoCumDeoJunctosImaginatur.
      -/
  eoMagisFoveturQuoPluresHominesEodemAmorisVinculoCumDeoJunctosImaginatur : Thing → Thing → Prop

  /-- `duranteCorpore m` : "mind `m` exists only during its body — the
      body lasts (for `m`)" — P5p21's *"nisi durante corpore"*, P5p23's
      *"ipsi durationem non tribuimus nisi durante corpore"*. The ablative
      absolute *durante corpore* ("while the body lasts") is indexed on
      the mind whose body it is. **Reconciled (L4)** with
      `duratioIndefinita` (Pars II D5) and `tempusFinitumInvolvit`
      (P3p11's field): distinct field, no register statement ties them; also
      distinct from `CorpusHumanum` and `pertinetEssentiae` (a body lasts ≠
      a body is human / belongs to a mind's essence).
      **Disclosed (L8)**: unary over the mind, the body element folded
      into the name (no body argument; P5p22/P5p23's `b` is not an
      argument of this field); *nisi durante corpore* is a CONDITION on
      imagining/remembering (the theorem's implication), not a claim
      that the body always lasts; the *non* of *non … nisi* is the
      theorem's `→`/`¬`, not the field. Consumed by `prop_521`.
      Vocabulary, no constraint. Registry row ont5-duranteCorpore. -/
  duranteCorpore : Thing → Prop

  /-- `mensCumCorporeAbsoluteDestruiPotest m` : "mind `m` can be
      absolutely destroyed with the body" — P5p23's *"Mens humana non
      potest cum corpore absolute destrui"*. **Reconciled (L4)** with
      `destruit e x` (Pars III: destroys) and `duranteCorpore` (P5p21):
      distinct field, no register statement ties them. **Disclosed
      (L7/L8)**: unary over the mind — *cum corpore* ("with the body")
      and *absolute* ("absolutely, i.e. without remainder") are folded
      into the name, no body argument; the negation *non potest* is the
      theorem's `¬`, not the field; *absolute* is not a degree/modal
      operator (GAP-33 family), disclosed. Consumed by `prop_523`.
      Vocabulary, no constraint. Registry row
      ont5-mensCumCorporeAbsoluteDestruiPotest. -/
  mensCumCorporeAbsoluteDestruiPotest : Thing → Prop

  /-- `quoMagisResSingularesIntelligitEoMagisDeumIntelligit m` : "the more
      mind `m` understands singular things, the more it understands God"
      — P5p24's *"Quo magis res singulares intelligimus eo magis Deum
      intelligimus"*. **Reconciled (L4)** with `intelligit m x`
      (P4p26/P4p28: understands a thing), `deumCognoscit m` (P4p28: knows
      God), `deiCognitio c` (P4p28), `ResSingularis x` (Pars II) and the
      P5p15 proportional field
      `eoMagisDeumAmatQuoMagisSeSuosqueAffectusIntelligit`: distinct
      field, no register statement ties them. **Disclosed (L7/L8)**: the
      proportional *quo magis … eo magis* is folded into the name with no
      degree/measure operator (GAP-47 family); the text's *intelligimus*
      (we) is indexed on the mind `m`; unary over the mind, the *res
      singulares* universal folded in (no quantifier). Consumed by
      `prop_524` (and `prop_525`/`prop_527` through it). Vocabulary, no
      constraint. Registry row
      ont5-quoMagisResSingularesIntelligitEoMagisDeumIntelligit. -/
  quoMagisResSingularesIntelligitEoMagisDeumIntelligit : Thing → Prop

  /-- `summusMentisConatusSummaVirtusEstResTertioCognitionisGenereIntelligere
      m` : "the highest striving of mind `m` and its highest virtue is to
      understand things by the third kind of knowledge" — P5p25's
      *"Summus mentis conatus summaque virtus est res intelligere tertio
      cognitionis genere"*. **Reconciled (L4)** with `summaMentisVirtus m`
      (P4p28: the mind's highest virtue), `deumCognoscit m` (P4p28:
      4p28's *Deum intelligere seu cognoscere*), `conatus c x` (P3p6–P3p7:
      a conatus of a thing), `conatusAd-*` (Pars III target family),
      `cognitioTertiiGeneris x` (Pars II) and `intelligit m x` (P4p26):
      distinct field, no register statement ties them. **Disclosed
      (L7/L8)**: unary over the mind; *summus*/*summa* and *tertio
      cognitionis genere* are kept in the name; the *res* universal and
      the text's equation *conatus = virtus = intelligere* are folded (no
      definitional equation is committed); the *seu* of 4p28 (*Deum
      intelligere seu cognoscere*) is not re-asserted. Consumed by
      `prop_525` (and `prop_527` through it). Vocabulary, no constraint.
      Registry row
      ont5-summusMentisConatusSummaVirtusEstResTertioCognitionisGenereIntelligere.
      -/
  summusMentisConatusSummaVirtusEstResTertioCognitionisGenereIntelligere : Thing → Prop

  /-- `aptiorAdResTertioCognitionisGenereIntelligendum m` : "mind `m` is
      more apt (capable) for understanding things by the third kind of
      knowledge" — P5p26's *"Quo mens aptior est ad res tertio cognitionis
      genere intelligendum"*. **Reconciled (L4)** with
      `aptumRedditCorpusAdCorporaExternaPluribusModisAfficienda` (P4p38),
      `corpusMinusAptumReddit` (P4p38), `intelligit m x` (P4p26),
      `cognitioTertiiGeneris x` (Pars II) and
      `potestasEfficiendiPerLegesSuaeNaturae` (Pars IV): distinct field,
      no register statement ties them. **Disclosed (L7/L8)**: the
      comparative *aptior* is kept in the name but has no degree measure
      (GAP-47 family); the *ad res … intelligendum* gerundive clause is
      folded in; unary over the mind (the *res* universal and the
      third-kind reference are in the name). Consumed by `prop_526`.
      Vocabulary, no constraint. Registry row
      ont5-aptiorAdResTertioCognitionisGenereIntelligendum. -/
  aptiorAdResTertioCognitionisGenereIntelligendum : Thing → Prop

  /-- `quoAptiorEoMagisCupitResTertioCognitionisGenereIntelligere m` :
      "the more apt mind `m` is, the more it desires to understand things
      by that same kind of knowledge" — P5p26's *"eo magis cupit res
      eodem hoc cognitionis genere intelligere"*. **Reconciled (L4)**
      with `cupit m x` (Pars III: desire for a thing), `Cupiditas` (P3
      affect def I's `def`, not a field),
      `aptiorAdResTertioCognitionisGenereIntelligendum` (P5p26's premise
      field, distinct and not its restatement: this one is the
      proportional *quo … eo* conclusion), `cupiditasExRatione` (P4p63)
      and `conatusSeuCupiditasCognoscendiResTertioCognitionisGenere`
      (P5p28, distinct): distinct field, no register statement ties them.
      **Disclosed (L7/L8)**: the proportional *quo … eo* is folded into
      the name with no degree measure (GAP-47 family); the *eodem hoc
      cognitionis genere* anaphora is in the name; unary over the mind —
      the desired object is not a `Thing` argument (not `cupit m x`).
      Consumed by `prop_526`. Vocabulary, no constraint. Registry row
      ont5-quoAptiorEoMagisCupitResTertioCognitionisGenereIntelligere. -/
  quoAptiorEoMagisCupitResTertioCognitionisGenereIntelligere : Thing → Prop

  /-- `exTertioCognitionisGenereOriturSummaMentisAcquiescentia m` : "from
      the third kind of knowledge arises the highest acquiescence of mind
      `m` that can be given" — P5p27's *"Ex hoc tertio cognitionis genere
      summa quæ dari potest mentis acquiescentia, oritur"*. **Reconciled
      (L4)** with `summaAcquiescentia a` (P4p52: the greatest
      self-approval that can be given, over an affect element),
      `AcquiescentiaInSeIpso` (P3 affect def XXV's `def`, not a field),
      `exRationeOritur a` (P4p52), `oriturEx k i` (P3p3: one element
      arises from another), `cognitioTertiiGeneris x` (Pars II) and
      `deiCognitio` (P4p28): distinct field, no register statement ties
      them. **Disclosed (L7/L8)**: unary over the mind (the acquiescence
      is not an element and the source is a COGNITION KIND, not an
      element, so `oriturEx` is not used — disclosed); *summa quæ dari
      potest* kept in the name (no degree measure, GAP-47 family); *ex
      hoc* anaphora folded in. Consumed by `prop_527`. Vocabulary, no
      constraint. Registry row
      ont5-exTertioCognitionisGenereOriturSummaMentisAcquiescentia. -/
  exTertioCognitionisGenereOriturSummaMentisAcquiescentia : Thing → Prop

  /-- `conatusSeuCupiditasCognoscendiResTertioCognitionisGenere m` :
      "mind `m`'s striving, or desire, to know things by the third kind
      of knowledge" — P5p28's *"Conatus seu cupiditas cognoscendi res
      tertio cognitionis genere"*. **Reconciled (L4)** with `conatus c x`
      (Pars III: a conatus of a thing), `conatusAd-*` (Pars III target
      family), `Cupiditas` (P3 affect def I's `def`), `cupit m x` (Pars
      III), `cognitioTertiiGeneris x` (Pars II) and
      `cupiditasCognoscendiTertioGenereExPrimoOritur` /
      `cupiditasCognoscendiTertioGenereExSecundoOritur` (P5p28, the two
      origin fields, distinct): distinct field, no register statement
      ties them. **Disclosed (L7/L8)**: the *seu* synonymy (*conatus seu
      cupiditas*) is folded into one unary predicate (not a disjunction;
      the text treats them as one thing); unary over the mind, the *res …
      tertio cognitionis genere* clause folded in. Consumed by
      `prop_528`. Vocabulary, no constraint. Registry row
      ont5-conatusSeuCupiditasCognoscendiResTertioCognitionisGenere. -/
  conatusSeuCupiditasCognoscendiResTertioCognitionisGenere : Thing → Prop

  /-- `cupiditasCognoscendiTertioGenereExPrimoOritur m` : "mind `m`'s
      desire to know things by the third kind arises from the first kind
      of knowledge" — P5p28's *"oriri non potest ex primo"*. **Reconciled
      (L4)** with `oriturEx k i` (P3p3: one element arises from another),
      `cognitioPrimiGeneris x` (Pars II),
      `cupiditasCognoscendiTertioGenereExSecundoOritur` (P5p28, sibling,
      distinct and not its negation) and
      `conatusSeuCupiditasCognoscendiResTertioCognitionisGenere` (the
      subject field): distinct field, no register statement ties them.
      **Disclosed (L7/L8)**: unary over the mind; `oriturEx` is NOT used
      because its source slot is a `Thing` element whereas here the
      source is a cognition KIND (a predicate on ideas) — the *ex primo
      cognitionis genere* clause is folded into the name; the negation
      *non potest* is the theorem's `¬`, not the field. Consumed by
      `prop_528`. Vocabulary, no constraint. Registry row
      ont5-cupiditasCognoscendiTertioGenereExPrimoOritur. -/
  cupiditasCognoscendiTertioGenereExPrimoOritur : Thing → Prop

  /-- `cupiditasCognoscendiTertioGenereExSecundoOritur m` : "mind `m`'s
      desire to know things by the third kind arises from the second
      kind of knowledge" — P5p28's *"at quidem ex secundo cognitionis
      genere"*. **Reconciled (L4)** with `oriturEx k i` (P3p3),
      `cognitioSecundiGeneris x` (Pars II), the sibling
      `cupiditasCognoscendiTertioGenereExPrimoOritur` (distinct, not its
      negation) and
      `conatusSeuCupiditasCognoscendiResTertioCognitionisGenere`:
      distinct field, no register statement ties them. **Disclosed
      (L7/L8)**: unary over the mind, `oriturEx` not used (source is a
      cognition kind, not an element — same disclosure as the sibling);
      the affirmative *at quidem* is the theorem's second conjunct.
      Consumed by `prop_528`. Vocabulary, no constraint. Registry row
      ont5-cupiditasCognoscendiTertioGenereExSecundoOritur. -/
  cupiditasCognoscendiTertioGenereExSecundoOritur : Thing → Prop

  -- P5p29–P5p38 vocabulary (rows ont5-*) — the *amor Dei intellectualis* block

  /-- `intelligitSubSpecieAeternitatis m x` : "mind `m` understands thing `x`
      under the form of eternity" — P5p29's *"Quicquid mens sub specie
      æternitatis intelligit"*. **Reconciled (L4)** with `intelligit m x`
      (P4p26/P4p28), `clareEtDistincteIntelligit` (P5p12) and Pars II's
      `subSpecieAeternitatis r x` (the 2p44c2 field): distinct field, no
      register statement ties them. **Disclosed (L8)**: NOT identified with
      `subSpecieAeternitatis r x`, whose first slot is an IDEA (the 2p44c2
      `cognitioSecundiGeneris r` antecedent is NOT re-asserted here) — this
      field is mind-to-thing; and NOT `intelligit m x` (the *sub specie
      æternitatis* clause is the field's own content, no kind operator).
      Binary over (mind, thing); no degree. Consumed by `prop_529`.
      Vocabulary, no constraint. Registry row ont5-intelligitSubSpecieAeternitatis. -/
  intelligitSubSpecieAeternitatis : Thing → Thing → Prop

  /-- `concipitCorporisPraesentemActualemExistentiam m` : "mind `m` conceives
      the body's present actual existence" — P5p29's *"quod corporis
      præsentem actualem existentiam concipit"*. **Reconciled (L4)** with
      `duranteCorpore m` (P5p21), `CorpusHumanum b` and `duratioIndefinita`
      (Pars II D5): distinct fields, no register statement ties them (the
      *præsentem actualem* is not the duration field, and no body argument
      is carried). **Disclosed (L7/L8)**: unary over the mind, the body
      element folded into the name; *præsentem* / *actualem* are in the
      name, no present-time operator; the Latin's *concipit* (conceives) is
      the field's verb. Consumed by `prop_529`. Vocabulary, no constraint.
      Registry row ont5-concipitCorporisPraesentemActualemExistentiam. -/
  concipitCorporisPraesentemActualemExistentiam : Thing → Prop

  /-- `concipitCorporisEssentiamSubSpecieAeternitatis m` : "mind `m` conceives
      the body's essence under the form of eternity" — P5p29's *"quod
      corporis essentiam concipit sub specie æternitatis"* (5p23's *"ad
      mentis naturam etiam pertinet corporis essentiam sub specie æternitatis
      concipere"*). **Reconciled (L4)** with `subSpecieAeternitatis r x`
      (2p44c2, idea-to-thing), `intelligitSubSpecieAeternitatis` (the P5p29
      sibling, distinct: *concipere* vs *intelligere*) and
      `concipitCorporisPraesentemActualemExistentiam` (the sibling the text
      opposes to it): distinct, not a negation of one another. **Disclosed
      (L7/L8)**: unary over the mind, body element folded in; *sub specie
      æternitatis* carried in the name (not a `subSpecieAeternitatis` call —
      no idea slot). Consumed by `prop_529`. Vocabulary, no constraint.
      Registry row ont5-concipitCorporisEssentiamSubSpecieAeternitatis. -/
  concipitCorporisEssentiamSubSpecieAeternitatis : Thing → Prop

  /-- `cognoscitSeEtCorpusSubSpecieAeternitatis m` : "mind `m` knows itself
      and the body under the form of eternity" — P5p30's *"Mens nostra
      quatenus se et corpus sub æternitatis specie cognoscit"*. **Reconciled
      (L4)** with `intelligitSubSpecieAeternitatis` (P5p29, distinct verb
      *cognoscit* vs *intelligit*), `subSpecieAeternitatis r x` (Pars II,
      idea-to-thing, no idea slot here) and `clareEtDistincteIntelligit`
      (P5p12): distinct field, no register tie. **Disclosed (L7/L8)**: unary
      over the mind; the reflexive *se* and the *corpus* are folded into the
      name (no self-slot, no body-slot — the *se* is NOT reified as an
      argument). Consumed by `prop_530`. Vocabulary, no constraint. Registry
      row ont5-cognoscitSeEtCorpusSubSpecieAeternitatis. -/
  cognoscitSeEtCorpusSubSpecieAeternitatis : Thing → Prop

  /-- `scitSeInDeoEsseEtPerDeumConcipi m g` : "mind `m` knows that it is in
      God `g` and is conceived through God" — P5p30's *"scitque se in Deo
      esse et per Deum concipi"*. **Reconciled (L4)** with `InGod hexists x`
      (Pars I, an element-level relation to the *chosen* God), `deumCognoscit
      m` (P4p28) and `conceivedThroughAnother` (Pars I): distinct field, no
      register statement ties them (in particular NOT `InGod`, which has no
      God argument and is defined on the chosen witness). **Disclosed
      (L7/L8)**: binary over (mind, God) — the *in Deo esse* and the *per
      Deum concipi* are folded into ONE field (the text pairs them by *et*;
      not split); the *scit* (knows) is the field's verb, not an epistemic
      operator; the reflexive *se* folded in. Consumed by `prop_530`.
      Vocabulary, no constraint. Registry row
      ont5-scitSeInDeoEsseEtPerDeumConcipi. -/
  scitSeInDeoEsseEtPerDeumConcipi : Thing → Thing → Prop

  /-- `tertiumCognitionisGenusPendetAMenteUtAFormaliCausa m` : "the third
      kind of knowledge depends on mind `m` as on its formal cause" — P5p31's
      *"Tertium cognitionis genus pendet a mente tanquam a formali causa"*.
      **Reconciled (L4)** with `cognitioTertiiGeneris x` (Pars II: an item `x`
      IS knowledge of the third kind — this field is about the KIND's
      dependence on a mind, unary over the mind, not a kind-membership
      predicate), `CausaAdequata c e` and `CausaInadaequata c e` (Pars III)
      and `Actio`: distinct, no register tie; no `formalisCausa` field exists
      in the register. **Disclosed (L7/L8)**: unary over the mind; *tanquam a
      formali causa* folded into the name (not `CausaAdequata`), *tertium
      cognitionis genus* in the name (no kind argument); the *quatenus mens
      ipsa æterna est* is the theorem's antecedent `eternal m`, NOT in this
      field. Consumed by `prop_531`. Vocabulary, no constraint. Registry row
      ont5-tertiumCognitionisGenusPendetAMenteUtAFormaliCausa. -/
  tertiumCognitionisGenusPendetAMenteUtAFormaliCausa : Thing → Prop

  /-- `delectaturTertioCognitionisGenere m` : "mind `m` takes delight in
      whatever it understands by the third kind of knowledge" — P5p32's
      *"Quicquid intelligimus tertio cognitionis genere, eo delectamur"*.
      **Reconciled (L4)** with `Laetitia a` (Pars III) and
      `exTertioCognitionisGenereOriturSummaMentisAcquiescentia` (P5p27) and
      `intelligitSubSpecieAeternitatis` (P5p29): distinct field, no register
      tie; no `delectari` field exists in the register. **Disclosed
      (L7/L8)**: unary over the mind — the *quicquid … eo* universal object
      is FOLDED into the name (no object argument; a deliberate narrowing of
      the text's object slot, disclosed); the Latin's *delectamur* ("we") is
      re-indexed onto the mind `m`; no degree. Consumed by `prop_532`.
      Vocabulary, no constraint. Registry row
      ont5-delectaturTertioCognitionisGenere. -/
  delectaturTertioCognitionisGenere : Thing → Prop

  /-- `concomitanteIdeaDeiTanquamCausa m` : "that delight is accompanied by
      the idea of God as cause" — P5p32's *"et quidem concomitante idea Dei
      tanquam causa"*. **Reconciled (L4)** with `Amor m x` (3d6's *lætitia
      concomitante idea*), `deumCognoscit m` (P4p28) and the P3 affect
      definitions that all leave the *concomitante idea* clause unencoded:
      distinct field, no register tie; Pars III's consistent disclosure is
      repeated — there is NO accompaniment relation in the register.
      **Disclosed (L7/L8)**: unary over the mind; the *concomitante* clause
      is this field's own content (a whole predication, not a relation to an
      idea-item); *tanquam causa* is folded into the name (*causa* here is
      the text's *as cause*, not `CausaAdequata`). Consumed by `prop_532`.
      Vocabulary, no constraint. Registry row
      ont5-concomitanteIdeaDeiTanquamCausa. -/
  concomitanteIdeaDeiTanquamCausa : Thing → Prop

  /-- `amorDeiIntellectualis m g` : "mind `m`'s intellectual love of God `g`"
      — P5p33's *"Amor Dei intellectualis"* (named in the 5p32 corollary,
      deferred row 5p32c: *"hoc est quod amorem Dei intellectualem voco"*),
      5p36's *"Mentis amor intellectualis erga Deum"*, 5p37's *"huic amori
      intellectuali"*. **Reconciled (L4)** with `Amor m x` (Pars III, 3d6 —
      the genus; no stated tie, and the intellectual love is the 5p32c
      species *"non quatenus ipsum ut præsentem imaginamur … sed quatenus
      Deum æternum esse intelligimus"*, whose differential is NOT asserted
      by this bare field, disclosed) and the P5p15/P5p16 `amorErgaDeum*`
      fields: distinct field, no register tie; NOT identified with `Amor m g`
      (L8 — no silent homing). **Disclosed (L7/L8)**: binary over (mind,
      God); the *ex tertio cognitionis genere oritur* clause is NOT in this
      field; no degree. Consumed by `prop_533`. Vocabulary, no constraint.
      Registry row ont5-amorDeiIntellectualis. -/
  amorDeiIntellectualis : Thing → Thing → Prop

  /-- `amorDeiIntellectualisEstAeternus m g` : "mind `m`'s intellectual love
      of God `g` is eternal" — P5p33's *"Amor Dei intellectualis qui ex
      tertio cognitionis genere oritur, est æternus"*. **Reconciled (L4)**
      with Pars I's `eternal : Thing → Prop` (Def. VIII's *æternitas*), which
      cannot carry this predication: the love is a `Prop`-level relation in
      this layer, not an element of `Thing` (L8 — `eternal` is NOT
      type-shifted, and no fake love-element is introduced), so the
      predication is a distinct binary field; also reconciled with
      `amorDeiIntellectualis` (the subject, distinct) and
      `amorErgaDeumMentemMaximeOccupat` (P5p16): no register tie.
      **Disclosed (L7/L8)**: binary over (mind, God); *est æternus* is this
      field's content; the *qui ex tertio cognitionis genere oritur* relative
      clause is NOT in the field and NOT in the theorem's premise (the premise
      is the bare `amorDeiIntellectualis m g`) — it is priced only in the
      bridge `haeternus`;
      no modal operator for *necessario* (1a3's modality priced in the
      bridge). Consumed by `prop_533`. Vocabulary, no constraint. Registry
      row ont5-amorDeiIntellectualisEstAeternus. -/
  amorDeiIntellectualisEstAeternus : Thing → Thing → Prop

  /-- `deusSeIpsumAmatAmoreIntellectualiInfinito g` : "God `g` loves himself
      with an infinite intellectual love" — P5p35's *"Deus se ipsum amore
      intellectuali infinito amat"*. **Reconciled (L4)** with `Amor m x`
      (3d6), Pars I D6's *absolute infinitus* (`absolutelyInfinite`),
      `amorDeiIntellectualis` (the mind's love, distinct — this one is God's
      own, self-directed) and `expersPassionum` (P5p17, the P5p17 pattern: a
      unary over God): distinct field, no register tie. **Disclosed
      (L7/L8)**: unary over God (the subject is God, NOT the mind, and the
      reflexive *se ipsum* is folded into the name); *infinito* is carried
      by the name with NO degree/infinity measure (GAP-47 family) — the
      text's *absolute infinitus* (1d6) is not re-asserted as
      `absolutelyInfinite`; *amore intellectuali* folded in. Consumed by
      `prop_535`. Vocabulary, no constraint. Registry row
      ont5-deusSeIpsumAmatAmoreIntellectualiInfinito. -/
  deusSeIpsumAmatAmoreIntellectualiInfinito : Thing → Prop

  /-- `amorMentisErgaDeumEstIpseDeiAmorQuoDeusSeIpsumAmat m g` : "mind `m`'s
      intellectual love of God `g` is that very love of God whereby God loves
      himself" — P5p36's *"Mentis amor intellectualis erga Deum est ipse Dei
      amor quo Deus se ipsum amat"*. **Reconciled (L4)** with
      `amorDeiIntellectualis m g` (P5p33, the subject),
      `deusSeIpsumAmatAmoreIntellectualiInfinito g` (P5p35, the identified
      love) and `Amor m x`: distinct field, no register tie; the identity is
      a field, NOT an equation `amorDeiIntellectualis = …` (L8). **Disclosed
      (L7/L8)**: binary over (mind, God); the Latin's restriction *"non
      quatenus infinitus est sed quatenus per essentiam humanæ mentis sub
      specie æternitatis consideratam explicari potest"* is NOT a separate
      condition field — it is DROPPED from the formal content and stated
      here plainly (the field carries only the identity predicate; the
      *quatenus* restriction is priced in the bridge `hidem` of `prop_536`).
      Consumed by `prop_536`. Vocabulary, no constraint. Registry row
      ont5-amorMentisErgaDeumEstIpseDeiAmorQuoDeusSeIpsumAmat. -/
  amorMentisErgaDeumEstIpseDeiAmorQuoDeusSeIpsumAmat : Thing → Thing → Prop

  /-- `amorMentisErgaDeumParsEstInfinitiAmorisQuoDeusSeIpsumAmat m g` : "mind
      `m`'s intellectual love of God `g` is part of the infinite love whereby
      God loves himself" — P5p36's *"hoc est mentis erga Deum amor
      intellectualis pars est infiniti amoris quo Deus se ipsum amat"*.
      **Reconciled (L4)** with the sibling
      `amorMentisErgaDeumEstIpseDeiAmorQuoDeusSeIpsumAmat` (the text's *hoc
      est* restatement — distinct field, not its negation, neither defined
      from the other), `deusSeIpsumAmatAmoreIntellectualiInfinito` (P5p35) and
      `amorDeiIntellectualis` (P5p33): distinct, no register tie. **Disclosed
      (L7/L8)**: binary over (mind, God); *pars* is carried by the name —
      NO part/whole mereology exists and none is committed (GAP-47 family);
      *infiniti* has no degree measure. Consumed by `prop_536`. Vocabulary,
      no constraint. Registry row
      ont5-amorMentisErgaDeumParsEstInfinitiAmorisQuoDeusSeIpsumAmat. -/
  amorMentisErgaDeumParsEstInfinitiAmorisQuoDeusSeIpsumAmat : Thing → Thing → Prop

  /-- `contrariusAmoriIntellectuali m g x` : "`x` is contrary to mind `m`'s
      intellectual love of God `g`" — P5p37's *"Nihil in natura datur quod
      huic amori intellectuali sit contrarium"*. **Reconciled (L4)** with
      `contrarius a b` (Pars III / P5 Axioma I's field), `opponitur`,
      `amorDeiIntellectualis` (P5p33, the relatum) and `Amor m x`: distinct
      field, no register tie; *contrarius* here is NOT Pars III's symmetric
      `contrarius a b` (L8: three-place, (mind, God, item), the love is not
      reified as an argument). **Disclosed (L7/L8)**: three-place because the
      love is a (mind, God) relation, so the item is the third slot; the
      *in natura* restriction is NOT a predicate — `Thing` is the domain
      (disclosed); the *nihil* is the theorem's `∀`/`¬`. Consumed by
      `prop_537`. Vocabulary, no constraint. Registry row
      ont5-contrariusAmoriIntellectuali. -/
  contrariusAmoriIntellectuali : Thing → Thing → Thing → Prop

  /-- `potestTollereAmoremIntellectualem m g x` : "`x` can take away mind
      `m`'s intellectual love of God `g`" — P5p37's *"sive quod ipsum possit
      tollere"*. **Reconciled (L4)** with `destruit e x` (Pars III),
      `contrariusAmoriIntellectuali` (the P5p37 sibling, distinct — *sive*
      pairs two formulations, neither a negation of the other) and the
      register's `potest`-verb fields: distinct field, no register tie.
      **Disclosed (L7/L8)**: three-place (mind, God, item) as its sibling;
      the modal *possit* is carried by the name (*potest*) and is NOT a
      modality operator; the *in natura* restriction is not a predicate.
      Consumed by `prop_537`. Vocabulary, no constraint. Registry row
      ont5-potestTollereAmoremIntellectualem. -/
  potestTollereAmoremIntellectualem : Thing → Thing → Thing → Prop

  /-- `quoPluresResSecundoEtTertioGenereIntelligit m` : "the more things mind
      `m` understands by the second and third kind of knowledge" — P5p38's
      *"Quo plures res secundo et tertio cognitionis genere mens intelligit"*.
      **Reconciled (L4)** with
      `quoMagisResSingularesIntelligitEoMagisDeumIntelligit` (P5p24, the
      proportional sibling), `cognitioSecundiGeneris`/`cognitioTertiiGeneris`
      (Pars II), `intelligit m x` (P4p26) and
      `pluribusAliisImaginibusJuncta` (P5p13): distinct field, no register
      tie. **Disclosed (L7/L8)**: unary over the mind — the proportional
      *quo plures … eo* AND the *res* universal are folded into the name
      with NO counting/degree (GAP-47 family); the two kinds are *both*
      named (no split into two fields). Consumed by `prop_538`. Vocabulary,
      no constraint. Registry row
      ont5-quoPluresResSecundoEtTertioGenereIntelligit. -/
  quoPluresResSecundoEtTertioGenereIntelligit : Thing → Prop

  /-- `minusPatiturAbAffectibusMalis m` : "mind `m` suffers less from the
      affects which are evil" — P5p38's *"eo minus ipsa ab affectibus qui
      mali sunt, patitur"*. **Reconciled (L4)** with `Patitur x` (Pars III
      D2/D3's `Patitur`), `Malum a` (Pars III: an item is evil), `Affectus a`
      and `minusAbAffectibusPatitur` (P5p6's field — distinct: that one is
      the P5p6 *minus ab iisdem patitur*, this one is P5p38's *ab affectibus
      qui mali sunt*): distinct field, no register tie. **Disclosed
      (L7/L8)**: unary over the mind; *ab affectibus qui mali sunt* and the
      comparative *minus* are folded into the name — no affect argument, no
      degree/measure (`Malum`/`Affectus` are NOT called here). Consumed by
      `prop_538`. Vocabulary, no constraint. Registry row
      ont5-minusPatiturAbAffectibusMalis. -/
  minusPatiturAbAffectibusMalis : Thing → Prop

  /-- `mortemMinusTimet m` : "mind `m` fears death the less" — P5p38's
      *"et mortem minus timet"*. **Reconciled (L4)** with
      `deNullaReMinusQuamDeMorteCogitat` (P4p67's field — distinct: thinking
      of nothing less than death ≠ fearing death less),
      `minusPatiturAbAffectibusMalis` (the P5p38 sibling, distinct) and
      the Pars III affect definitions: distinct field, no register tie; no
      `timere` field exists in the register. **Disclosed (L7/L8)**: unary
      over the mind; *mortem* is folded into the name (no death-item
      argument; nothing is identified with a death), and the comparative
      *minus* has no degree (GAP-47 family). Consumed by `prop_538`.
      Vocabulary, no constraint. Registry row ont5-mortemMinusTimet. -/
  mortemMinusTimet : Thing → Prop

  /- ## The P5p39–P5p42 proposition vocabulary (rows ont5-*; L4
      reconciliations and Latin anchors at each field). -/

  /-- `corpusAdPlurimaAptumHabet m b` : "mind `m` has a body `b` apt for
      the greatest number of things" — P5p39's *"Qui corpus ad plurima
      aptum habet"*. **Reconciled (L4)** with
      `aptumRedditCorpusAdCorporaExternaPluribusModisAfficienda` (P4p38 —
      distinct: that says what RENDERS the body apt for many modes; this
      is the person's HAVING of an apt body), `corpusMinusAptumReddit`
      (P4p38), `Corpus` and `CorpusHumanum` (Pars II): distinct field, no
      register tie. **Disclosed (L7/L8)**: two-place (mind, body) — the
      *qui … habet* subject/object of the sentence; *ad plurima* (for the
      greatest number of things) and *aptum* are folded into the name,
      NO counting (GAP-47 family); no `aptus` field exists. Consumed by
      `prop_539`. Vocabulary, no constraint. Registry row
      ont5-corpusAdPlurimaAptumHabet. -/
  corpusAdPlurimaAptumHabet : Thing → Thing → Prop

  /-- `maximaParsMentisEstAeterna m` : "mind `m`'s greatest part is
      eternal" — P5p39's *"mentem habet cujus maxima pars est æterna"*.
      **Reconciled (L4)** with `amorDeiIntellectualisEstAeternus` (P5p33,
      the eternity predicated of the love), Pars I's `eternal : Thing →
      Prop` (God's eternity — NOT type-shifted: the part is not a Thing,
      L8), `mortemMinusTimet` (P5p38's comparative) and `eternal` as used
      at P5p31: distinct field, no register tie. **Disclosed (L7/L8)**:
      unary over the mind; *maxima pars* and *est æterna* are folded into
      the name — no part/whole mereology (`∃ i, … eternal i` of P5p23 is
      NOT re-asserted) and no degree; `eternal` is NOT homed here.
      Consumed by `prop_539`. Vocabulary, no constraint. Registry row
      ont5-maximaParsMentisEstAeterna. -/
  maximaParsMentisEstAeterna : Thing → Prop

  /-- `plusPerfectionisHabet x` : "thing `x` possesses more of perfection"
      — P5p40's *"Quo unaquæque res plus perfectionis habet"*. **Reconciled
      (L4)** with Pars II Definition VI's *realitas et perfectio idem
      intelligo* (no `realitas` or `perfectio` field exists in the
      register), `potentior x y` (Pars I/III power comparison — distinct,
      no register tie), `majusBonum` (P4p65 comparison of goods) and
      `perfectior` (the P5p40 sibling, distinct): distinct field, no
      register tie. **Disclosed (L7/L8)**: unary over a THING (the
      sentence's *unaquæque res*); the comparative *plus* is folded into
      the name, no degree/measure (GAP-47 family); the 2d6 identification
      *realitas = perfectio* is priced at `prop_540`'s bridges, NOT
      committed as a field equation. Consumed by `prop_540`. Vocabulary,
      no constraint. Registry row ont5-plusPerfectionisHabet. -/
  plusPerfectionisHabet : Thing → Prop

  /-- `magisAgit x` : "thing `x` acts the more" — P5p40's *"eo magis
      agit"* (and *"quo magis agit"*). **Reconciled (L4)** with `actio a`
      (the Pars V Axioma I field — distinct: that is the unary "is an
      action", this is the comparative *agere* of a thing), `Actio m x`
      (Pars III Definition II, two-place — distinct, no register tie),
      `Patitur x` (Pars III Definition III) and `minusPatitur` (the P5p40
      sibling): distinct field, no register tie. **Disclosed (L7/L8)**:
      unary over a THING; the comparative *magis* is folded into the name,
      no degree (GAP-47 family); neither `actio` nor `Actio` is
      identified with it (no type-shift). Consumed by `prop_540`.
      Vocabulary, no constraint. Registry row ont5-magisAgit. -/
  magisAgit : Thing → Prop

  /-- `minusPatitur x` : "thing `x` is passive the less" — P5p40's *"et
      minus patitur"*. **Reconciled (L4)** with `Patitur x` (Pars III
      Definition III — a person is passive; distinct, no register tie),
      `minusPatiturAbAffectibusMalis` (P5p38 — the mind and evil affects
      only) and `minusAbAffectibusPatitur` (P5p6 — affects only): distinct
      field, no register tie. **Disclosed (L7/L8)**: unary over a THING;
      the comparative *minus* is folded into the name, no degree (GAP-47
      family); `Patitur` is NOT identified with it. Consumed by `prop_540`.
      Vocabulary, no constraint. Registry row ont5-minusPatitur. -/
  minusPatitur : Thing → Prop

  /-- `perfectior x` : "thing `x` is more perfect" — P5p40's *"eo
      perfectior est"*. **Reconciled (L4)** with `plusPerfectionisHabet`
      (the P5p40 sibling — distinct: the *plus perfectionis habere* and
      the *perfectior esse* are kept apart as the Latin keeps them),
      `potentior x y` (power comparison) and `majusBonum`: distinct field,
      no register tie. **Disclosed (L7/L8)**: unary over a THING; the
      comparative *-ior* is folded into the name, no degree/measure
      (GAP-47 family). Consumed by `prop_540`. Vocabulary, no constraint.
      Registry row ont5-perfectior. -/
  perfectior : Thing → Prop

  /-- `scitMentemAeternamEsse m` : "mind `m` knows that the mind is
      eternal" — P5p41's *"Quamvis nesciremus mentem nostram æternam esse"*.
      EPISTEMIC (L9): the knowledge, not the ontic `eternal`. **Reconciled
      (L4)** with `scitSeInDeoEsseEtPerDeumConcipi` (P5p30 — a different
      object of the same *scire*), `amorDeiIntellectualisEstAeternus`
      (P5p33) and Pars I's `eternal : Thing → Prop`: distinct field, no
      register tie; the epistemic field is NOT the ontic eternity (L9/L8).
      **Disclosed (L7/L8)**: unary over the mind; the *nostram* is
      re-indexed on `m`; the *nesciremus* is the theorem's `¬`; no
      knowledge relation or epistemic operator exists at this layer.
      Consumed by `prop_541`. Vocabulary, no constraint. Registry row
      ont5-scitMentemAeternamEsse. -/
  scitMentemAeternamEsse : Thing → Prop

  /-- `pietatemEtReligionemEtQuaeAdAnimositatemEtGenerositatemReferunturPrimaHabet m`
      : "mind `m` holds as primary piety and religion and all things which
      were shown in Part IV to be referred to animosity and generosity" —
      P5p41's *"pietatem tamen et religionem et absolute omnia quæ ad
      animositatem et generositatem referri ostendimus in quarta parte,
      prima haberemus"*. **Reconciled (L4)** with `suumUtileQuaerit`
      (P4p20) and `exFundamentoSuumUtileQuaerendi` (P4p24 — the
      foundation clause the demonstration invokes), `summaMentisVirtus`
      (P4p28) and `summumMentisBonum`: distinct field, no register tie;
      NO `pietas`, `religio`, `animositas` or `generositas` field exists in
      the register (the 3p59s and 4p37s definitions are deferred
      scholia). **Disclosed (L7/L8)**: unary over the mind; the whole
      object list and the *quæ … referri ostendimus in quarta parte*
      clause are folded into the name; *prima* (primary) is kept in the
      name, no ordering; *absolute omnia* is the conjunction's scope, not a
      universal argument. Consumed by `prop_541`. Vocabulary, no
      constraint. Registry row
      ont5-pietatemEtReligionemEtQuaeAdAnimositatemEtGenerositatemReferunturPrimaHabet. -/
  pietatemEtReligionemEtQuaeAdAnimositatemEtGenerositatemReferunturPrimaHabet :
    Thing → Prop

  /-- `beatitudoEstVirtutisPraemium m` : "mind `m`'s blessedness is the
      reward of virtue" — P5p42's *"Beatitudo non est virtutis præmium"*.
      **Reconciled (L4)** with `beatitudoEstIpsaVirtus` (the P5p42 sibling —
      distinct: the sentence's *non … sed*; neither is the other's
      negation), `Virtus h` (P4 Definition VIII — predicated of a man, not
      identified, L8), `virtusEst a` (P4p53 — predicated of an affect) and
      `summaMentisVirtus`: distinct field, no register tie. **Disclosed
      (L7/L8)**: unary over the mind; *beatitudo* and *virtutis præmium*
      are folded into the name (no beatitudo element, no reward relation);
      the negation *non* is the theorem's `¬`; no degree. Consumed by
      `prop_542`. Vocabulary, no constraint. Registry row
      ont5-beatitudoEstVirtutisPraemium. -/
  beatitudoEstVirtutisPraemium : Thing → Prop

  /-- `beatitudoEstIpsaVirtus m` : "mind `m`'s blessedness is virtue
      itself" — P5p42's *"sed ipsa virtus"*. **Reconciled (L4)** with
      `Virtus h` (P4 Definition VIII — a man's essence/power; distinct
      predicate, no register tie; the *ipsa* is kept in the name),
      `virtusEst a` (P4p53 — an affect is a virtue), `beatitudoEstVirtutisPraemium`
      (the P5p42 sibling) and `amorDeiIntellectualis` (P5p33 — the
      demonstration's ground): distinct field, no register tie.
      **Disclosed (L7/L8)**: unary over the mind; the identity *beatitudo
      = virtus* is the field's reading, NOT an equation between fields;
      *de (...) definitionem 8 partis IV ipsa virtus est* is priced at
      `prop_542`. Consumed by `prop_542`. Vocabulary, no constraint.
      Registry row ont5-beatitudoEstIpsaVirtus. -/
  beatitudoEstIpsaVirtus : Thing → Prop

  /-- `gaudetBeatitudineQuiaLibidinesCoercet m` : "mind `m` rejoices in
      blessedness because it coerces the lusts" — P5p42's *"nec eadem
      gaudemus quia libidines coercemus"*. **Reconciled (L4)** with
      `gaudetExAlteriusBono`/`gaudetExAlteriusMalo` (Pars III rejoicing
      fields — distinct objects), `beatitudoEstIpsaVirtus` (the P5p42
      sibling) and `cupiditasExRatione`: distinct field, no register tie;
      no bare `gaudet` field exists. **Disclosed (L7/L8)**: unary over the
      mind; *eadem* (= beatitudo) and the *quia libidines coercemus*
      causal clause are folded into the name; the negation is the
      theorem's `¬`; no coercion relation; no degree. Consumed by
      `prop_542`. Vocabulary, no constraint. Registry row
      ont5-gaudetBeatitudineQuiaLibidinesCoercet. -/
  gaudetBeatitudineQuiaLibidinesCoercet : Thing → Prop

  /-- `potestasLibidinesCoercendiExBeatitudineOritur m` : "mind `m`'s power
      of coercing the lusts arises from blessedness" — P5p42's *"sed
      contra quia eadem gaudemus, ideo libidines coercere possumus"* and
      the demonstration's *"potestas libidines coercendi ex ipsa
      beatitudine oritur"*. **Reconciled (L4)** with `oriturEx k i` (Pars
      III — its source slot is an element; here the source is a beatitude
      state, NOT used, disclosed), `exRationeOritur` (P4p52),
      `majoremInAffectusPotentiamHabet` (P5p6) and
      `minusPatiturAbAffectibusMalis` (P5p38): distinct field, no register
      tie. **Disclosed (L7/L8)**: unary over the mind; *libidines
      coercere* and the *quia eadem gaudemus* reason are folded into the
      name; no coercion relation, no degree. Consumed by `prop_542`.
      Vocabulary, no constraint. Registry row
      ont5-potestasLibidinesCoercendiExBeatitudineOritur. -/
  potestasLibidinesCoercendiExBeatitudineOritur : Thing → Prop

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
