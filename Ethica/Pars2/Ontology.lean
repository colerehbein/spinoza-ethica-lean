/-
  Spinoza, *Ethica* Pars II — De natura et origine mentis.

  Ontology module: Pars II's own definitions (D1–D7), its five stated
  axioms (A1'–A5'), and the attribute-instance / idea vocabulary the
  Pars II propositions run on.

  Design constraints (per docs/TRANSPARENCY.md and the M2 task):
  - **No new commitments beyond the text**: the only axioms in this
    module are Pars II's own five stated axioms, encoded as fields of
    `Pars2Axioms` — the same pattern as `Pars1Axioms` for A1–A7.
    Every other primitive here is *vocabulary* (a `Pars2World` field
    or a def), carrying its exact source citation and — where the
    encoding flattens the text — a disclosed flattening note.
  - **Same universe as Pars I**: Pars II quantifies over the same
    `Thing : Type u` (`res`) — P2's "modus extensionis et idea
    illius modi una eademque est res" scholium is exactly this
    sharing, and Pars II's propositions cite Pars I results
    (per P25c etc.) as cross-references.
  - **Layering**: `Pars2World` extends `EthicaWorld` only — NOT
    `CausalWorld` / `CausalAxioms`. Pars II's stated axioms are
    independent of the causal-layer commitments; theorems that
    compose them with Pars I machinery will take both instances
    explicitly.

  Sources: `texts/ethica2_la.txt` (Latin, DEFINITIONES / AXIOMATA
  markers) and `texts/en_part2_elwes.txt` (Elwes 1883). Citation
  discipline as in Pars I: exact quotes from those files only; row
  ids `2d1`–`2d7`, `2a1`–`2a5` in `texts/registry.json`.
-/
import Ethica.Pars1.Definitions
import Ethica.Pars1.Axioms
import Ethica.Pars1.Ontology2

namespace Ethica.Pars2

open Ethica.Pars1
open EthicaWorld

universe u

/-! ## The Pars II vocabulary world -/

/-- Vocabulary world for Pars II: the primitives the Pars II
    definitions and axioms run on. **Every field is vocabulary, not
    an axiom** — no substantive constraint is committed on any of
    them by this class; the only substantive commitments are
    `Pars2Axioms`' five fields (Spinoza's stated A1'–A5'), exactly
    as `EthicaWorld` carries Def-vocabulary and `Pars1Axioms`
    carries the stated Pars I axioms.

    The Pars II text is given here in order:
    D1 *corpus* (body), D2 *ad essentiam pertinere* (essence-
    belonging), D3 *idea*, D4 *idea adæquata*, D5 *duratio*, D6
    *realitas/perfectio*, D7 *res singulares*; axioms A1'–A5'.
    Note the D-marker order differs from the A-marker order in one
    respect: the base-layer predicates each definition consumes are
    listed under their own source anchor below. -/
class Pars2World (Thing : Type u) extends EthicaWorld Thing where
  /-- The *attribute of thought*, as an attribute-instance: `Cogitatio a`
      reads "a is the thought attribute — that whose concept every
      singular thought involves". Source anchor: 2p1 (*"Cogitatio
      attributum Dei est sive Deus est res cogitans"* — P1 uses
      D5-of-Pars-I's attribute-form to derive it). Vocabulary: the
      attribute-instance predicates carry no constraint here; the
      substance-attribute tie is Def. IV of Pars I (`Attribute a s`). -/
  Cogitatio : Thing → Prop

  /-- The *attribute of extension*, as an attribute-instance.
      Source anchor: 2p2 (*"Extensio attributum Dei est sive Deus
      est res extensa"*). Same vocabulary status as `Cogitatio`. -/
  Extensio : Thing → Prop

  /-- `Corpus x` : "x is a body" — D1's *"modum qui Dei essentiam
      quatenus ut res extensa consideratur, certo et determinato
      modo exprimit"* (a mode which expresses God's essence, in so
      far as He is considered as an extended thing, in a certain and
      determinate manner). Held as a primitive because the *mode of
      expression* ("certo et determinato modo exprimit") has no
      composable primitive at this layer (the hasAttribute
      machinery is GAP-16; cf. row 1p36's note). Intended reading,
      not type-enforced: under P25c a body is `Mode x ∧ InGod
      hexists x` with the expression under `Extensio`. -/
  Corpus : Thing → Prop

  /-- `pertinetEssentiae y x` : "y belongs to the essence of x" —
      D2's *"Ad essentiam alicujus rei id pertinere dico quo dato
      res necessario ponitur et quo sublato res necessario
      tollitur"*. Directionality note (disclosed): D2 quantifies
      over "that which belongs", not over essence-objects —
      essences are not Things in the universe (the GAP-30 machinery
      note, `causeOfEssence`'s caveat (i)), so the predicate is a
      *mode-of-constitution* relation over the same thing-pair: the
      first argument is the constituting thing, the second the
      constituted thing. -/
  pertinetEssentiae : Thing → Thing → Prop

  /-- `Idea x` : "x is an idea" — D3's *"mentis conceptum quem mens
      format propterea quod res est cogitans"* (the mental
      conception formed by the mind as a thinking thing). Held as a
      primitive: the mind's act of *conceiving* (vs. *perceiving* —
      D3's own EXPLICATIO) is not decomposable at this layer. Genus
      note: ideas are modes of thinking (2p5's *"esse formale
      idearum modus est cogitandi (ut per se notum)"*), but the
      `Idea x → ModusCogitandi x` genus tie is *not* encoded as an
      axiom — it is textually "per se notum", not a stated axiom of
      Pars II, and adding it would exceed the stated register. The
      tie is priced as an unstated-but-textual step: disclosed here
      and in the registry notes; no axiom carries it. -/
  Idea : Thing → Prop

  /-- `ideaOf i x` : "i is the idea of x" — the ideatum relation the
      Pars II idea-propositions run on ("idea Dei", 2p3–2p4; "idea rei
      singularis", 2p8 onward; D3's own concept/object tie). Held as a
      `Pars2World` field: **vocabulary, not an axiom** — no constraint
      is committed on it. Two disclosed boundaries: (i) the *agreement*
      of the idea with its ideatum is A6's territory (Pars I row 1a6,
      GAP-34) and is deliberately NOT encoded here — `ideaOf` carries
      only the of-relation; (ii) the relation is *unconstrained*: two
      ideas of the same object are not forced to coincide by this field
      — that principle is the separate Section III class field A46
      (`Pars2Individuation.ax46_ideaIndividuatur`, row `aux46`, D25),
      which replaced 2p4's old §5 hypothesis `hideaObj` (GAP-34's
      family). -/
  ideaOf : Thing → Thing → Prop

  /-- `intrinsecasVeraeIdeae x` : "x has all the intrinsic
      properties / denominations of a true idea" — D4's *"omnes
      veræ ideæ proprietates sive denominationes intrinsecas
      habet"*, held as a primitive because the true-idea property
      machinery is exactly the A6 / idea-ideatum territory (GAP-34;
      Pars I row 1a6 is the blocked placeholder). D4's own
      EXPLICATIO (*"Dico intrinsecas ut illam secludam quæ
      extrinseca est nempe convenientiam ideæ cum suo ideato"*)
      excludes the extrinsic agreement-with-ideatum clause — so the
      primitive deliberately carries the intrinsic half only; the
      `Idea` conjunction in `IdeaAdequata` (below) plus this field
      is the whole D4 content. -/
  intrinsecasVeraeIdeae : Thing → Prop

  /-- `Vera x` : "`x` is true" (of an idea) — 2p32's predicate, *"Omnes
      ideæ quatenus ad Deum referuntur, veræ sunt"* (verbatim,
      `texts/ethica2_la.txt`), and 2p41's *"secundi autem et tertii est
      necessario vera"*. Held as a primitive because the register had
      **no truth predicate at all**: GAP-34 and GAP-43 disclose the
      absence explicitly (A45's agreement biconditional is `objContinetur
      i x ↔ ideaOf i x`, which says nothing about truth; D4's
      `intrinsecasVeraeIdeae` is "has the intrinsic denominations of a
      true idea", an adequacy-side primitive, and D4's EXPLICATIO
      *explicitly excludes* the idea–ideatum agreement from the
      intrinsic denominations — so identifying `Vera` with
      `intrinsecasVeraeIdeae`, or with `IdeaAdequata`, would conflict with
      the one textual fact GAP-34's M3 note rests on).

      **Kept apart from `intrinsecasVeraeIdeae` and from `IdeaAdequata`
      deliberately**: no axiom ties them. That truth is not adequacy is
      a textual thesis (2p34 *"Omnis idea quæ in nobis est absoluta sive
      adæquata et perfecta, vera est"*); at the time of this field's
      writing 2p34/2p35 were not mechanised and a tie here would have
      been 2p34 assumed, not proved. **Now mechanised (GAP-67)**: 2p34
      as `prop_234_omnisIdeaAdequataVera` (a priced `hadeqRefertur` +
      `prop_232`'s A45-derived agreement) and 2p35 as
      `prop_235_falsitasInPrivatione` (a priced equivalence) — still NO
      register tie, and none added.

      **Vocabulary, no constraint** — a world may make it empty or total,
      and no proposition is true by abbreviation. The one leap 2p32's
      demonstratio makes into this predicate is the §5 hypothesis
      `hveritas` on `prop_232_omnesIdeaeVerae` (`Ethica/Pars2/
      Propositions.lean`, GAP-18's M3 note). Registry row `ont2-Vera`.

      **Why Pars II and not the base layer**: truth is predicated of
      *ideas*, and `Idea`/`ideaOf` are Pars II vocabulary — unlike
      `refertur`, whose word occurs in all three Parts and so earned the
      base layer (D24). Pars I's A6 *"Idea vera debet cum suo ideato
      convenire"* therefore still has no truth predicate at its own
      layer; row 1a6's placeholder is unchanged.

      **Reconciled (L4) also with `formaFalsitatis` and `distinguitVerumAFalso`** (rows ont2-formaFalsitatis, ont2-distinguitVerumAFalso): distinct — truth predicate vs the constituting form of falsity (2p33) vs the act of distinguishing true from false (2p42); no register tie. -/
  Vera : Thing → Prop

  /-- `duratioIndefinita x` : "x has duration" — D5's *"indefinita
      existendi continuatio"* (the indefinite continuance of
      existing). D5's EXPLICATIO (*"determinari nequaquam potest …
      a causa efficiente quæ … rei existentiam necessario ponit,
      non autem tollit"*) is why this is a *primitive* and not a
      def over the causal layer: the indefinite-vs-determinate
      contrast is duration territory the Pars I `CausalWorld`
      cannot express (GAP-25's family — the same contrast the P45
      scholium of Pars II turns on: *"per existentiam non intelligo
      durationem"*). -/
  duratioIndefinita : Thing → Prop

  /-- `Perfectio x` : "x has perfection" — D6's second term.
      D6 (*"Per realitatem et perfectionem idem intelligo"*) is the
      *identity* claim: reality and perfection are synonymous. The
      encoding honours the sive-identity by definition: `Realitas x`
      (below) is *by definition* `Perfectio x` — the same
      sive-read-as-id-est precedent as Pars I Def. I's two causa-sui
      clauses (`causaSui` via the first clause, `Pars1Axioms`
      A11 recovering the pairing). Held as a primitive rather than
      a def over `expressesEternalEssence`: reality/perfection
      applies to modes as well as attributes (2p5's
      *"plus realitatis sive perfectionis"*), and no Pars I
      primitive covers that scope. -/
  Perfectio : Thing → Prop

  /-- `ResSingularis x` : "x is a particular thing" — D7's *"res
      quæ finitæ sunt et determinatam habet existentiam"* (things
      finite and having a determinate existence). Held as a
      primitive because D7's second sentence (the aggregate clause:
      several individuals concurring in one action count as one
      particular thing) is an individuation principle beyond this
      layer. Adjacency note (disclosed): this is the Pars II
      counterpart of Pars I's P28 antecedent vocabulary
      `finitaDeterminateExistens` (row ont-finitaDeterminateExistens,
      GAP-32); the two are kept apart — the P28 field is scoped to
      the finite-mode determination chain, D7 is Pars II's own
      universal-of-individuation — and no axiom ties them. -/
  ResSingularis : Thing → Prop

  /-- `Homo x` : "x is a (human) individual" — no definition is
      stated in Pars II; the term enters through A1' (*"Hominis
      essentia non involvit necessariam existentiam"*) and is used
      of the composite individual (mind + body) from 2p7s on. Held
      as a primitive with its 2a1 anchor; registry row
      ont2-Homo. -/
  Homo : Thing → Prop

  /-- `ModusCogitandi x` : "x is a mode of thinking" — A3''s own
      genus term (*"Modi cogitandi ut amor, cupiditas …"*). Held as
      a primitive: the genus tie to `Idea` is disclosed above (and
      not axiomatised). -/
  ModusCogitandi : Thing → Prop

  /-- `Affectus x` : "x is an affect" — A3''s examples (*"amor,
      cupiditas vel quicunque nomine affectus animi
      insigniuntur"*). Vocabulary, no constraint; the affect
      theory proper is Pars III.

      **Reconciled (L4) with Pars V's `effectus`** (row ont5-effectus): distinct — Latin *affectus* (affect, unary predicate here) vs *effectus* (effect, the binary effect-of relation in Axioma II); different words, arity and anchor, no register tie. -/
  Affectus : Thing → Prop

  /-- `inEodemIndividuo y m` : "y is in the same individual as m" —
      A3''s locality clause (*"non dantur nisi in eodem individuo
      detur idea rei amatæ"*). Vocabulary, no constraint; the
      individual-part relation is D7 territory (the aggregate
      clause) and stays unanalysed here.

      **Reconciled (L4) with Pars III's `inEodemSubjecto`** (row ont3-inEodemSubjecto): distinct fields, no register tie — A3''s same-individual locality vs P3p5's same-subject relation; the text's words differ (*individuum* vs *subjectum*) and nothing relates them. -/
  inEodemIndividuo : Thing → Thing → Prop

  /-- `afficitur c f` : "body c is affected by modification f" —
      A4''s *"Nos corpus quoddam multis modis affici sentimus"*.
      Vocabulary, no constraint; the affection taxonomy is the
      2p13 postulates' territory.

      **Reconciled (L4) with its Pars II/III specialisations `afficiturExterno`** (body affected by an external body, post. 3; row ont2-afficiturExterno) **and `afficiturMente`** (mind affected by an affect, P3p14; row ont3-afficiturMente): distinct fields — this is A4''s general body-modification relation; no register statement ties them. -/
  afficitur : Thing → Thing → Prop

  /-- `percipitur x` : "x is perceived / felt (by us)" — A4''s
      *sentimus* and A5''s *"sentimus nec percipimus"*. Vocabulary,
      no constraint; the perception-as-idea machinery is 2p12–2p19
      territory (and GAP-34's family). -/
  percipitur : Thing → Prop

  /-- `Mens x` : "x is a (human) mind" (*mens humana*) — 2p11's own
      subject term (*"Primum quod actuale mentis humanæ esse
      constituit"*). No definition is stated in Pars II; the term
      enters through 2p11 and is used through the human-mind arc
      (2p11–2p13, the 2p11c corollary's *pars infiniti intellectus*).
      Held as a primitive with its 2p11 anchor (the `Homo` precedent:
      a text-given universal without a stated definition). Registry
      row ont2-Mens. -/
  Mens : Thing → Prop

  /-- `CorpusHumanum x` : "x is the human body" — the POSTULATA's own
      subject term (*"Corpus humanum componitur …"*, post. 1). Held
      as a primitive: the tie "the body whose idea constitutes a
      human mind" (2p13's object reading) is downstream territory
      (the hmindobject pricing, GAP-40) and is NOT type-enforced
      here — no constraint is committed. Registry row
      ont2-CorpusHumanum. -/
  CorpusHumanum : Thing → Prop

  /-- `parsCorporis p c` : "p is one of the individuals composing
      body c" — post. 1's *"ex plurimis (diversæ naturæ) individuis
      componitur"*. Held as a primitive: D7's aggregate clause (several
      individuals concurring in one action count as one particular
      thing) is deliberately unanalysed at this layer (the ResSingularis
      field note), and the composition relation the postulates run on
      is exactly that machinery — so it travels as vocabulary, with
      the individuation commitments priced at GAP-41. Registry row
      ont2-parsCorporis. -/
  parsCorporis : Thing → Thing → Prop

  /-- `Fluidum x` : "x is a fluid (part)" — post. 2's *fluida*.
      Vocabulary, no constraint; the motion/rest mechanics behind
      fluidity are GAP-41's territory. Registry row ont2-Fluidum. -/
  Fluidum : Thing → Prop

  /-- `Molle x` : "x is a soft (part)" — post. 2's *mollia*.
      Vocabulary, no constraint. Registry row ont2-Molle. -/
  Molle : Thing → Prop

  /-- `Durum x` : "x is a hard (part)" — post. 2's *dura*.
      Vocabulary, no constraint. Registry row ont2-Durum. -/
  Durum : Thing → Prop

  /-- `afficiturExterno c y` : "body c is affected by the external
      body y" — post. 3's *"a corporibus externis plurimis modis
      afficitur"*. Kept apart from A4'''s `afficitur c f` (whose
      second argument is a *modification*): the postulate's
      affector is an external body, so the relation is body-to-body.
      Vocabulary, no constraint. Registry row ont2-afficiturExterno. -/
  afficiturExterno : Thing → Thing → Prop

  /-- `indigetAdConservandum c y` : "body c needs y for its
      preservation" — post. 4's *"indiget ut conservetur plurimis
      aliis corporibus"*. Vocabulary, no constraint; the
      *"continuo quasi regeneratur"* (continual regeneration) half
      exceeds the layer (no preservation-over-time machinery —
      duration territory, D5's family). Registry row
      ont2-indigetAdConservandum. -/
  indigetAdConservandum : Thing → Thing → Prop

  /-- `ExternumAd y c` : "y is external to c" — post. 5's *corpore
      externo* and post. 6's *corpora externa*. Held relational (y
      external *to c*): bare "external" is context-relative and the
      text's use is always relative to the human body. Vocabulary,
      no constraint. Registry row ont2-ExternumAd. -/
  ExternumAd : Thing → Thing → Prop

  /-- `impingit p q` : "part p impinges on part q" — post. 5's *"in
      aliam mollem sæpe impingat"*. Vocabulary, no constraint; the
      surface-change and imprint machinery (*"ejus planum mutat et
      veluti … vestigia imprimit"*) exceeds the layer — priced at
      GAP-41. Registry row ont2-impingit. -/
  impingit : Thing → Thing → Prop

  /-- `movetPotest c y` : "c can move y" — post. 6's *"potest corpora
      externa … movere"*. Vocabulary, no constraint. Flattening
      (disclosed): the *potest* is carried by the relation's own
      name — the capability reading; the modal reading of the
      possibility claim waits for a Pars II possibility layer
      (GAP-37's family) and is priced at GAP-41. Registry row
      ont2-movetPotest. -/
  movetPotest : Thing → Thing → Prop

  /-- `disponitPotest c y` : "c can arrange y" — post. 6's
      *"plurimisque modis disponere"*. Same status and disclosure as
      `movetPotest`. Registry row ont2-disponitPotest. -/
  disponitPotest : Thing → Thing → Prop

  /-- `communeOmnibusPartiToti x` : "x is common to all and equally in
      the part and the whole" — 2p38's own subject term (*"Illa quæ
      omnibus communia quæque æque in parte ac in toto sunt"*; Elwes:
      "Those things, which are common to all, and which are equally in
      a part and in the whole"). Held as a primitive: the part/whole
      clause has no composable primitive at this layer (the part-whole
      relation is D7's aggregate-clause territory, deliberately
      unanalysed — the `ResSingularis` field note), so both clauses
      travel whole inside the predicate. Vocabulary, no constraint.
      Registry row ont2-communeOmnibusPartiToti. -/
  communeOmnibusPartiToti : Thing → Prop

  /-- `communeHumanoExterno x` : "x is common to and a property of the
      human body and such external bodies as are wont to affect the
      human body, equally in each part of either or in the whole" —
      2p39's subject term (*"Id quod corpori humano et quibusdam
      corporibus externis a quibus corpus humanum affici solet, commune
      est et proprium"*). Held as a primitive with two disclosed
      flattenings: (i) the *affici solet* habituality (wont-to-affect)
      is folded into the predicate's reading — no habituality operator
      at this layer; (ii) the ties of `x` to WHICH human body and WHICH
      external bodies travel contextually (the individuation machinery
      is absent — the hmindobject territory, GAP-40), so the predicate
      carries the property content only. Vocabulary, no constraint.
      Registry row ont2-communeHumanoExterno. -/
  communeHumanoExterno : Thing → Prop

  /-- `sequiturExIdea j k` : "idea j follows from idea k (in the
      mind)" — 2p40's follow-relation among ideas (*"Quæcunque ideæ in
      mente sequuntur ex ideis quæ in ipsa sunt adæquatæ"*). Held as a
      primitive: the `sequitur`-family primitives run from God's nature
      to a thing (`sequiturAbsolutaNatura`, `sequiturModificato`),
      never BETWEEN ideas, and no axiom makes idea-succession structure
      available — the relation is exactly what 2p40's §5 pricing
      consumes. Vocabulary, no constraint — in particular, nothing
      forces the follow-relation to preserve anything (the adequacy
      preservation is 2p40's priced bridge, GAP-43). Registry row
      ont2-sequiturExIdea. -/
  sequiturExIdea : Thing → Thing → Prop

  /-- `cognitioPrimiGeneris x` : "x is knowledge of the first kind —
      opinion or imagination" — 2p40 scholium II's own naming (*"Ex
      omnibus supra dictis … Utrumque hunc res contemplandi modum
      cognitionem primi generis, opinionem vel imaginationem in
      posterum vocabo"*; Elwes: "I shall call both these ways of
      regarding things knowledge of the first kind, opinion, or
      imagination"). The scholium is the definitional source (the
      NaturaNaturans precedent: vocabulary anchored to a scholium), and
      it covers BOTH first-kind sources (the vague experience of the
      senses and the from-signs route). Vocabulary, no constraint — the
      classification bridge (first-kind ideas are the inadequate and
      confused ones) is 2p41's §5 pricing (GAP-43, GAP-34's family),
      NOT committed here. Registry row ont2-cognitioPrimiGeneris. -/
  cognitioPrimiGeneris : Thing → Prop

  /-- `cognitioSecundiGeneris x` : "x is knowledge of the second kind —
      reason" — 2p40 scholium II's own naming (*"atque hunc rationem et
      secundi generis cognitionem vocabo"*; Elwes: "this I call reason
      and knowledge of the second kind"), the scholium's definitional
      source being the common notions (2p38's corollary) and the
      adequate ideas of the properties of things (2p39). Vocabulary, no
      constraint — the adequacy classification is 2p41's §5 pricing
      (GAP-43). Registry row ont2-cognitioSecundiGeneris. -/
  cognitioSecundiGeneris : Thing → Prop

  /-- `cognitioTertiiGeneris x` : "x is knowledge of the third kind —
      intuitive knowledge (scientia intuitiva)" — 2p40 scholium II's
      own naming (*"Præter hæc duo cognitionis genera datur, ut in
      sequentibus ostendam, aliud tertium quod scientiam intuitivam
      vocabimus"*; Elwes: "there is, as I will hereafter show, a third
      kind of knowledge, which we will call intuition"). The scholium's
      route clause (*"ab adæquata idea essentiæ formalis quorundam Dei
      attributorum ad adæquatam cognitionem essentiæ rerum"*) names
      machinery this layer lacks twice over: essences are not Things
      (the GAP-30 machinery note) and the adequate-idea-of-attributes
      route is the idea/ideatum adequacy territory (GAP-34's family) —
      so the predicate carries the scholium's naming only; the route
      clause is quoted, not encoded. Vocabulary, no constraint.
      Registry row ont2-cognitioTertiiGeneris. -/
  cognitioTertiiGeneris : Thing → Prop

  /-- `necessarioContemplatur r x` : "r regards / contemplates x as
      necessary" — 2p44's own predicate (*"De natura rationis non est
      res ut contingentes sed ut necessarias contemplari"*; Elwes:
      "It is not in the nature of reason to regard things as
      contingent, but as necessary"). The first argument is the
      regarding idea, the second its object (the `ideaOf` shape).
      Held as a primitive with two disclosed flattenings: (i) the
      *necessity* is carried by the predicate's reading, not by a
      modal operator — GAP-33's family is the modal home, and the
      Pars II layer has no necessity/possibility operator (the
      GAP-37 possibility-halves are the sibling case); (ii) the
      "contemplari" is a regarding-act no Pars II primitive
      decomposes. Vocabulary, no constraint. Registry row
      ont2-necessarioContemplatur. -/
  necessarioContemplatur : Thing → Thing → Prop

  /-- `contingenterContemplatur r x` : "r regards x as contingent" —
      2p44's contrast term and 2p44 Corollary I's subject (*"a sola
      imaginatione pendere quod res tam respectu præteriti quam
      futuri ut contingentes contemplemur"*; Elwes: "it is only
      through our imagination that we consider things, whether in
      respect to the future or the past, as contingent"). Deliberately
      NOT defined as the negation of `necessarioContemplatur`: the
      two are independent vocabulary (no modal semantics is committed
      either way — GAP-33's family prices the modal reading), so
      2p44's two halves can be priced separately (the
      `hpersist`/`hpersistMed` precedent). Vocabulary, no constraint.
      Registry row ont2-contingenterContemplatur. -/
  contingenterContemplatur : Thing → Thing → Prop

  /-- `subSpecieAeternitatis r x` : "r perceives x under a certain
      form of eternity" — 2p44 Corollary II's own phrase (*"De
      natura rationis est res sub quadam æternitatis specie
      percipere"*; Elwes: "It is in the nature of reason to perceive
      things under a certain form of eternity"). Held as a primitive
      because "species æternitatis" is a *mode of conception* the
      register cannot build: `Eternal` (Pars I Def. VIII) is a
      property of things, not a form of regarding, and the
      time-relation vocabulary the phrase contrasts with (2p44n's
      imagination-of-time) is 2p17/2p18 territory, unmechanised.
      Vocabulary, no constraint — the corollary's content is
      §5-priced (GAP-44, over GAP-33's family). Registry row
      ont2-subSpecieAeternitatis.

      **Reconciled (L4) with Pars V's `intelligitSubSpecieAeternitatis`** (row ont5-intelligitSubSpecieAeternitatis): distinct fields, no register tie — here `r` is an idea (2p44c2's `cognitioSecundiGeneris`), there `m` is a mind; the Pars V row records the same separation. -/
  subSpecieAeternitatis : Thing → Thing → Prop

  /-- `involvitEssentiamDei i` : "idea i involves God's eternal and
      infinite essence" — 2p45's own predicate (*"Unaquæque
      cujuscunque corporis vel rei singularis actu existentis idea
      Dei æternam et infinitam essentiam necessario involvit"*;
      Elwes: "Every idea of every body, or of every particular thing
      actually existing, necessarily involves the eternal and
      infinite essence of God"). Held as a primitive: the
      *involvere* relation is the comprehension/involvement
      machinery A6's family prices (GAP-34 — Pars I's
      `involvesExistence` covers essence-involving for things, never
      idea-involving-essence), so no decomposition is committed and
      nothing is claimed about which ideas satisfy it. Vocabulary, no
      constraint. Registry row ont2-involvitEssentiamDei. -/
  involvitEssentiamDei : Thing → Prop

  /-- `cognitioEssentiaeDei c` : "c is the cognition of God's eternal
      and infinite essence" — 2p46's subject term (*"Cognitio æternæ
      et infinitæ essentiæ Dei quam unaquæque idea involvit, est
      adæquata et perfecta"*; Elwes: "The knowledge of the eternal
      and infinite essence of God which every idea involves is
      adequate and perfect"). Held apart from
      `involvitEssentiamDei` because 2p46's *"quam unaquæque idea
      involvit"* identifies the involved essence with a cognition —
      that identification is the priced bridge `hdeiCognitio` in
      `prop_247` (GAP-44), not a definition. Vocabulary, no
      constraint. Registry row ont2-cognitioEssentiaeDei.

      **Reconciled (L4) with Pars V's `ideaDeiInNobisAdequata`** (row ont5-ideaDeiInNobisAdequata; 5p18 cites 2p46 as ground): distinct — this is the cognition-of-God's-essence term (2p46), that is the mind-indexed adequate-idea predicate (5p18); no register tie. Also distinct from Pars IV's `deiCognitio` and `deumCognoscit` (P4p28). -/
  cognitioEssentiaeDei : Thing → Prop

  /-- `Affirmatio x` : "x is an affirmation" — the 2p49 vocabulary
      (*"In mente nulla datur volitio sive affirmatio et negatio
      præter illam quam idea quatenus idea est, involvit"*; Elwes:
      "There is in the mind no volition or affirmation and negation,
      save that which an idea, inasmuch as it is an idea, involves").
      Anchor: 2p49's statement and demonstratio (the triangle
      example: *"modum cogitandi quo mens affirmat tres angulos
      trianguli æquales esse duobus rectis"*). Held as a primitive:
      the act of affirming is a mode of thinking whose
      idea-involvement is exactly what 2p49 asserts, so it cannot be
      *defined* into the idea without begging the proposition.
      Vocabulary, no constraint. Registry row ont2-Affirmatio. -/
  Affirmatio : Thing → Prop

  /-- `Negatio x` : "x is a negation" — 2p49's second term (*"sive
      affirmatio et negatio"*); Elwes: "affirmation and negation".
      Kept apart from `Affirmatio` (the text names both, and the
      2p48 scholium's *"facultatem affirmandi et negandi"* is the
      paired faculty) — no relation between the two is committed.
      Vocabulary, no constraint. Registry row ont2-Negatio. -/
  Negatio : Thing → Prop

  /-- `involvitAffirmationem i a` : "idea i involves affirmation a" —
      the relation 2p49 turns on (*"… præter illam quam idea
      quatenus idea est, involvit"*; Elwes: "save that which an
      idea, inasmuch as it is an idea, involves"; the
      demonstratio's *"hæc trianguli idea hanc eandem affirmationem
      involvere debet"*). Held as a primitive: whether an idea
      involves an affirmation is precisely the question 2p49
      answers, so encoding it as a definition (e.g. by identity of
      the idea and the affirmation) would fake the theorem. The
      *essence-belonging* reading of the demonstratio's conclusion
      (*"hæc affirmatio ad essentiam ideæ trianguli pertinet"*) is
      `pertinetEssentiae`'s territory, kept separate. Vocabulary, no
      constraint. Registry row ont2-involvitAffirmationem. -/
  involvitAffirmationem : Thing → Thing → Prop

  /-- `aversatur m x` : "`m` shrinks from `x`" — aversion, `m` what
      recoils and `x` what is recoiled from.

      **A MISSING RELATION, added (D26) as the last hole of the relation
      inventory.** The exact form `aversatur` is attested three times:
        1. 2p48s (verbatim, `texts/ethica2_la.txt`): *"facultatem inquam
           intelligo qua mens quid verum quidve falsum sit, affirmat vel
           negat et non cupiditatem qua mens res appetit vel aversatur"*;
        2. 3p13c (verbatim): *"Hinc sequitur quod mens ea imaginari
           aversatur quæ ipsius et corporis potentiam minuunt vel
           coercent"*;
        3. 3p35s (verbatim): *"… rei amatæ imaginem pudendis et
           excrementis alterius jungere cogitur, eandem aversatur"*.
      The wider verb stem also occurs in inflected forms (*aversetur*
      3p15s, *aversabimur* and *aversari* 3p29, *aversamur* 3p29s,
      *aversari* and *aversabimur* 3p31s, *aversamur* 3p39s) — listed in
      `docs/relation-inventory.md`'s stem census and D26, same aversion
      relation, no extra hole. The noun's own definition stands later in
      the text, AFFECTUUM DEFINITIONES IX: *"Aversio est tristitia
      concomitante idea alicujus rei quæ per accidens causa est
      tristitiæ"* — a sadness-species distinguished from *odium* (def.
      VII: *"tristitia concomitante idea causæ externæ"*) by *per
      accidens* versus *causa externa*. So it is NOT a synonym of `Odium`
      (the D19 synonym-pair route is closed here by the text's own two
      definitions), and it is not definable from the register: the
      definition's ingredients — a sadness, an accompanying idea, the
      idea's cause — have no composable relation at this layer (the
      `Amor`/`Odium` precedent, whose definitions stand after 3p59 in the
      same list; the same positional disclosure). Row 3p13c had been left
      quoted-not-formalised for exactly this want.

      **Pars II–III placement, not the base layer.** The rule is: a word
      occurring in EVERY Part gets the base layer (the `exprimit`
      I:12/II:5/III:2 and `refertur` 1p31/2p32/3p... precedents). The
      word `aversatur` occurs 0 times in Pars I — only Pars II (2p48s)
      and Pars III (3p13c, 3p35s, affect def. IX and the inflected
      forms) — so it lives on `Pars2World`; Pars III extends Pars II, so
      Pars II–III are covered. The earlier "more than one Part" rule was
      a misstatement, corrected in D26.

      **Argument order — subject-first, as the Latin.** `m` is what
      shrinks (*mens … aversatur*; *eandem aversatur*), `x` what it
      shrinks from. Disclosed flattening: at 3p13c the complement is the
      infinitive clause *ea imaginari aversatur* — the mind shrinks from
      IMAGINING those things — and the field folds the *imaginari* into
      its reading ("shrinks from `x`"), since `imaginatur` is itself a
      relation on the same `x`. There is no infinitival-complement slot;
      what is asserted is `aversatur m x`, aversion directed at the
      thing. At 2p48s the verb is paired with *appetit* (*"res appetit
      vel aversatur"*) — there is no `appetit` field and none is added:
      the pair is the conative direction-pair, and only the negative
      member had no home (`conatus`/`Cupiditas` carry the positive side).

      **Vocabulary, not an axiom**: nothing is constrained on the
      relation; a world may make it empty or total (the D18/2p49
      pattern). Consumed by `prop_313c_mensAversatur`; inhabited in
      `Ethica/Pars3/Models/AversioWitness.lean`. Registry row
      `ont-aversatur`. -/
  aversatur : Thing → Thing → Prop

  /-- `aptaAdPluraPercipiendum m` : "`m` is apt (fitted) to perceive very
      many things" — 2p14's *"Mens humana apta est ad plurima
      percipiendum"*. Vocabulary, no constraint. Disclosed: (i) "plurima"
      is folded into the predicate — no counting framework (GAP-8a's
      family); the 2p14 theorem carries it by two distinct perceived
      affections (the 2a4 "multis modis" two-witness precedent); (ii) the
      comparative clause *"et eo aptior quo ejus corpus pluribus modis
      disponi potest"* is NOT carried: no degree measure and no *quo …
      eo* correlative operator exist (the 2p13n aptitude-comparison note,
      row 1p9 / D5's family) — the field carries the positive *apta* limb
      only, the comparative is disclosed as unencoded. Reconciled (L4)
      with Pars V's `aptiorAdResTertioCognitionisGenereIntelligendum`
      (P5p26) and Pars IV's `aptumRedditCorpusAdCorporaExternaPluribusModisAfficienda`
      (P4p38): distinct, no register tie. Registry row
      ont2-aptaAdPluraPercipiendum. Consumed by `prop_214_mensAptaAdPluraPercipiendum`. -/
  aptaAdPluraPercipiendum : Thing → Prop

  /-- `compositaExPluribusIdeis i` : "idea `i` is composed of very many
      ideas" — 2p15's *"non est simplex sed ex plurimis ideis
      composita"*. Vocabulary, no constraint. Disclosed: (i) *non est
      simplex* is not separately encoded — no simplicity predicate
      exists; the corrective *"non simplex sed …"* is read as the
      assertion of composition; (ii) there is no part-of-idea relation at
      this layer — the body-part relation is `parsCorporis` (bodies), so
      the composition is the unary predicate's reading and the 2p15
      bridge carries it (GAP-66; GAP-34's/41's family); (iii) "ex
      plurimis" is carried by two distinct component parts and their two
      ideas (the 2a4 two-witness convention). Reconciled (L4): distinct
      from `parsCorporis`, `pertinetEssentiae`, `IdeaAdequata`; no
      register tie. Registry row ont2-compositaExPluribusIdeis.
      Consumed by `prop_215_ideaMentisComposita`. -/
  compositaExPluribusIdeis : Thing → Prop

  /-- `involvitNaturam x y` : "`x` involves the nature of `y`" — 2p16's
      *"involvere debet naturam corporis humani et simul naturam corporis
      externi"* (of the idea of a mode) and 2p17's *"modo qui naturam
      corporis alicujus externi involvit"* (of the mode itself).
      Vocabulary, no constraint. Argument order subject-first (the
      involving thing, then the nature involved) — as the Latin has it in
      both places. Reconciled (L4): distinct from `involvitEssentiamDei`
      (unary, 2p45's idea-involves-God's-essence), `involvitAffirmationem`
      (2p49) and `involvesExistence` (Pars I Def. I): the relation
      inventory's "involvit" entry (flagged PARTIAL: only the
      essence/affirmation special cases existed) now has its nature-slot
      form; no register statement ties them (GAP-34's family prices the
      involvement's content). Registry row ont2-involvitNaturam.
      Consumed by `prop_216_ideaInvolvitNaturamUtriusque`, `prop_217_…`,
      `prop_225_…`, `prop_227_…`. -/
  involvitNaturam : Thing → Thing → Prop

  /-- `involvitCognitionemAdequatam a x` : "`a` involves an adequate
      cognition of `x`" — the negative claims 2p24, 2p25, 2p27:
      *"adaequatam cognitionem … non involvit"* (2p24, 2p27) and
      *"adaequatam … cognitionem non involvit"* (2p25). Subject `a` is a
      mind (2p24) or an idea (2p25, 2p27); `x` is the thing known (or the
      part). Vocabulary, no constraint. Held as a primitive and
      deliberately NOT a `def` over `IdeaAdequata`/`ideaOf`: defining it
      would make the three negative propositions true by abbreviation and
      swallow their priced bridges. Reconciled (L4): distinct from
      `involvitNaturam` (2p16, nature-involvement), `involvitEssentiamDei`
      (2p45), `involvitAffirmationem` (2p49); `IdeaAdequata` (D4) is the
      adequate-cognition counterpart named but NOT tied (no register
      statement equates them; the negative propositions' bridges carry the
      adequacy claim). Disclosed (L7): *involvere* + *adaequata cognitio*
      are folded into one binary predicate. Registry row
      ont2-involvitCognitionemAdequatam. Consumed by `prop_224_…`,
      `prop_225_…`, `prop_227_…`. -/
  involvitCognitionemAdequatam : Thing → Thing → Prop

  /-- `utPraesensContemplatur m x` : "mind `m` contemplates `x` as present
      (to itself)" — 2p17's *"mens humana idem corpus externum ut actu
      existens vel ut sibi praesens contemplabitur"* and 2p17c's *"velut
      praesentia essent"*. Vocabulary, no constraint. Argument order
      subject-first (the mind, then what is regarded). Disclosed: *"ut
      actu existens vel ut sibi praesens"* — the two *vel* alternatives
      are one regard (Elwes: "as actually existing, or as present to
      itself"); the *actu existens* half is the same content as the
      D7/`ResSingularis` flattening of 2p13 (disclosed, L8), folded into
      the name. No time-index slot: the *donec* persisting-until is the
      2p17 theorem's `hseclud` boundary condition, not a field (no
      temporal operator at this layer — GAP-25's family). Reconciled
      (L4) with `necessarioContemplatur` / `contingenterContemplatur`
      (2p44) and `subSpecieAeternitatis` (2p44c2): same contemplari
      family, different mode-of-regarding, no register tie. Registry row
      ont2-utPraesensContemplatur. Consumed by `prop_217_contemplaturUtPraesens`.

      **Reconciled (L4) with Pars V's `utAbsentemContemplatur`** (row ont5-utAbsentemContemplatur): distinct fields, no register tie — present-to-self vs absent regarding, anchors 2p17/2p17c vs 5p7; same `contemplari` family. -/
  utPraesensContemplatur : Thing → Thing → Prop

  /-- `simulAffectumSemel c y₁ y₂` : "body `c` was once affected by bodies
      `y₁` and `y₂` together" — 2p18's *"Si corpus humanum a duobus vel
      pluribus corporibus simul affectum fuerit semel"*. Vocabulary, no
      constraint. Temporal disclosure (the `simulAffecta` precedent):
      *simul* (at the same time) and *semel* (once) are carried by this
      relation's name; the *postea* of the consequent is the separate
      premise `imaginatur m y₁` of the theorem. No temporal operator at
      this layer (GAP-25's family / D5). "duobus vel pluribus" → two
      distinct witnesses `y₁ ≠ y₂` (the 2a4 precedent). Reconciled (L4)
      with Pars III's `simulAffecta m a b`: that field's subject is a MIND
      and its objects are affects (3p14's *"duobus affectibus simul
      affecta semel"*); this field's subject is a BODY and its objects
      external BODIES (2p18) — distinct relations, no register statement
      ties them; `simulAffecta` is NOT hoisted. Registry row
      ont2-simulAffectumSemel. Consumed by `prop_218_imaginaturDuoRecordatur`. -/
  simulAffectumSemel : Thing → Thing → Thing → Prop

  /-- `secluditExistentiam i c` : "`i` excludes the existence of `c`" —
      HOISTED to `Pars2World` (D26's rule: the word occurs in Pars II and
      Pars III; Pars III extends Pars II, so every Pars III consumer still
      resolves the field). 2p17's *"donec corpus afficiatur affectu qui
      ejusdem corporis existentiam vel praesentiam secludat"* (the
      Pars II anchor), P3p10's *"Idea quæ corporis nostri existentiam
      secludit"* and P3p13's *"rerum … quæ horum existentiam
      secludunt"*. One relation for all occurrences (the `oriturEx`
      one-relation precedent). Vocabulary, no constraint. Registry row
      ont3-secluditExistentiam (id kept; lean ref now `Ethica.Pars2.secluditExistentiam`).

      **Reconciled (L4) with Pars IV's `necessarioSecluditExistentiam`** (row ont4-necessarioSecluditExistentiam), companion `ponitExistentiam` and Pars IV `necessarioPonitExistentiam`: distinct fields — this is P3p10/P3p13/P2p17's excludes-existence relation; the Pars IV field carries necessity and is consumed by P4 Definition III; no register tie. -/
  secluditExistentiam : Thing → Thing → Prop

  /-- `recordatur m b` : "mind `m` remembers (recalls) `b`" — HOISTED to
      `Pars2World` (D26's rule). 2p18's *"ubi mens postea eorum aliquod
      imaginabitur, statim et aliorum recordabitur"* (the Pars II anchor)
      and P3p14's demonstratio: *"ubi mens postea eorum alterutrum
      imaginatur, statim et alterius recordabitur (per propositionem 18
      partis II)"*. The *statim* (straightway) is 2p18's association (no
      temporal operator; `recordatur` carries the recall only), and
      *recordari* is kept apart from `imaginari` for the reason recorded
      at `conatusAdRecordandum`: the text contrasts them (P3p12 imagines,
      P3p13 remembers what excludes). Vocabulary, no constraint. Registry
      row ont3-recordatur (id kept; lean ref now `Ethica.Pars2.recordatur`). -/
  recordatur : Thing → Thing → Prop

  /-- `imaginatur m x` : "`m` imagines `x`" — HOISTED to `Pars2World`
      (D26's rule: the word occurs in Pars II 2p17s/2p18 and throughout
      Pars III; Pars III extends Pars II). The Pars II anchor is 2p18's
      *"ubi mens postea eorum aliquod imaginabitur"* (and 2p17s's
      *"imaginemur"* / 2p18s *"imaginatur"*); the Pars III anchors are
      P3p19's *"Qui id quod amat destrui imaginatur"* and P3p20's *"Qui id
      quod odio habet, destrui imaginatur"*. The register carries
      imagination otherwise only through `imaginatioDefixa` (D4's wonder)
      and the two conatus-target relations, none of which is "m imagines
      x". In P3p19/P3p20 `x` here is the image, not the imagined content:
      the destruction/preservation is carried by the image's relation to
      the loved thing (`secluditExistentiam` / `ponitExistentiam`), which
      is how the demonstrationes themselves put it.

      **Reconciled (L4) with the affect definitions V–XXIV — disclosed
      content shift, same field.** In `Commiseratio` (XVIII, row 3ad18)
      the same two-place field carries the imagined CONTENT, not an image:
      `imaginatur m y` is "m imagines another y" and `imaginatur m e` is
      "m imagines an evil e" (the Latin *alteri quem nobis similem esse
      imaginamur* / *mali quod … evenit*). No new field was added and no
      register statement equates the image-reading with the
      content-reading; the two readings are kept apart by this disclosure.
      Vocabulary, no constraint. Registry row ont3-imaginatur (id kept;
      lean ref now `Ethica.Pars2.imaginatur`).

      **Reconciled (L4) with Pars II's `simulAffectumSemel`** (row ont2-simulAffectumSemel): distinct fields, no register tie — this is mind-to-imagined-content; the latter is a body's once-being-affected-by-two-bodies precondition (2p18), which `prop_218_imaginaturDuoRecordatur` uses as its antecedent. Not a duplicate. -/
  imaginatur : Thing → Thing → Prop

  /-- `confusa x` : "`x` is a confused idea" — 2p28's *"non sunt claræ
      et distinctæ sed confusæ"* (Pars II anchor, verbatim,
      `texts/ethica2_la.txt`), 2p35's *"ideæ inadæquatæ sive mutilatæ et
      confusæ"* and 2p36's *"Ideæ inadæquatæ et confusæ"*. Held as a
      Pars II primitive — the *claræ et distinctæ / confusæ* contrast is
      2p28's own conclusion and 2p35's description of the ideas whose
      privation falsity is. **RECONCILIATION CORRECTION (L4)**: an earlier
      draft of this doc said 'the register has no confusion predicate' —
      FALSE: Pars III declares `ideaConfusa` (ont3-ideaConfusa, 3p59's
      general affect definition) and Pars V `claramDistinctamIdeamFormat`
      (ont5-*). `confusa` is a distinct Pars II field: NOT identified with
      either, no register tie, different layer/anchor (2p28's contrast vs
      3p59's definition vs 5p3's forming a clear distinct idea).
      **Vocabulary, no constraint**: nothing ties `confusa` to
      `¬ IdeaAdequata` — `IdeaAdequata` is D4's adequate idea, and
      2p36's *"adæquatæ sive claræ ac distinctæ ideæ"* is read as the
      disclosed equivalence of the two epithets, NOT as a definitional
      tie (that reading is disclosed at 2p28 and 2p36), nor to
      `cognitioPrimiGeneris` (2p40s2's classification is 2p41's priced
      bridge). *Mutilatæ* (2p35, 2p29c) is folded into the
      inadequate-and-confused description — no third status field.
      **Reconciled (L4)**: distinct from `ideaConfusa` (Pars III,
      ont3-ideaConfusa), `claramDistinctamIdeamFormat` (Pars V),
      `IdeaAdequata` (D4, a def),
      `intrinsecasVeraeIdeae` (D4's intrinsic denominations), `Vera` /
      `Falsa` (2p32/2p35, truth-side predicates of an idea), and the
      three `cognitio…Generis` kind predicates (2p40s2's items, not
      properties of a given idea). Registry row ont2-confusa.
      Consumed by `prop_228_ideaeConfusae`; inhabited in
      `Ethica/Pars2/Models/CloseWitness.lean`.

      **Flagged (audit)**: the pair `confusa` / `ideaConfusa` (Pars III, ont3-ideaConfusa) is recorded as a suspected true duplicate in `docs/vocabulary-audit.md` (GAP-69): same signature (`Thing → Prop`) and same gloss ("is a confused idea"), differing only in anchor/consumer; not merged (owner decision — theorem statements would change). -/
  confusa : Thing → Prop

  /-- `Falsa x` : "`x` (an idea) is false" — 2p33's *"propter quod falsæ
      dicuntur"* and 2p35's *"Falsitas consistit in cognitionis
      privatione quam ideæ inadæquatæ … involvunt"* (Pars II anchors).
      Held as a primitive: the register's truth-side vocabulary in Pars II was
      `Vera` (2p32) alone (note `ideaFalsa` exists LATER, Pars IV,
      ont4-ideaFalsa — `Falsa` is distinct from it, no register tie), and
      **no principle ties them** — identifying
      `Falsa` with `¬ Vera`, or with `¬ IdeaAdequata`, would assert 2p35
      by abbreviation. 2p35's equivalence is its own priced §5 bridge;
      2p33's non-positivity claim runs on `formaFalsitatis`.
      **Vocabulary, no constraint** (a world may make it empty or total;
      the CloseWitness world reads `Falsa` and `Vera` independently, and
      discloses that the register has no complementarity between them).
      **Reconciled (L4)**: distinct from `Vera` (2p32, no tie),
      `ideaFalsa` (Pars IV, ont4-ideaFalsa, no tie),
      `intrinsecasVeraeIdeae` (D4), `IdeaAdequata` (D4), and
      `formaFalsitatis` (2p33's constituting predicate of a mode of
      thinking). Registry row ont2-Falsa. Consumed by 2p35's bridge
      hypothesis (`prop_235_falsitasInPrivatione`).

      **Flagged (audit)**: the pair `Falsa` / `ideaFalsa` (Pars IV, ont4-ideaFalsa) is recorded as a suspected true duplicate in `docs/vocabulary-audit.md` (GAP-69): same signature (`Thing → Prop`) and same gloss ("is a false idea"), differing only in anchor/consumer; not merged (owner decision — theorem statements would change). -/
  Falsa : Thing → Prop

  /-- `formaFalsitatis e` : "`e` constitutes the form of error or falsity"
      — 2p33's demonstratio verbatim: *"concipe si fieri potest, modum
      positivum cogitandi qui formam erroris sive falsitatis constituat"*
      (and 2p35's *"quod falsitatis formam constituat"*). Held as a
      primitive: 2p33's reductio SUPPOSES such a positive mode of thinking
      and refutes its existence, and the register had no predicate for
      "being the form of falsity". **Vocabulary, no constraint.**
      **Reconciled (L4)**: distinct from `Falsa` (the predicate of an
      idea that is false — 2p35's term, a truth-value-side property) and
      from `ModusCogitandi` (A3''s genus): `formaFalsitatis` is a
      *constituting* predicate of a mode of thinking (2p33's *modum
      positivum cogitandi*), not the truth-valued `Falsa`; no register
      statement relates them. Registry row ont2-formaFalsitatis. Used in
      `prop_233_nihilPositivumFalsitatis`'s conclusion; inhabited in
      `CloseWitness.lean` OUTSIDE the idea-sort (`formaFalsitatis` at
      `body`, which is not an `Idea` there) — the non-vacuity disclosure
      of that file.

      **Reconciled (L4) also with `Vera`** (row ont2-Vera): distinct — truth predicate of an idea vs this constituting predicate of a mode of thinking; no register tie. -/
  formaFalsitatis : Thing → Prop

  /-- `cognitioDurationis i x` : "`i` is a cognition of the duration of
      `x`" — 2p30's *"Nos de duratione nostri corporis … cognitionem
      habere possumus"* and 2p31's *"de duratione rerum singularium quæ
      extra nos sunt"* (Pars II anchors). First argument the cognition
      (an idea), second the thing whose duration is cognised. Held as a
      primitive: `duratioIndefinita x` says only that `x` HAS duration
      (D5), never that anything cognises that duration, and the
      register's other cognition predicates are unary (`cognitioEssentiaeDei`,
      2p46) or kind-classifications (2p40s2). **Vocabulary, no
      constraint**: nothing forces a cognition of any duration to exist,
      and nothing ties `cognitioDurationis` to `IdeaAdequata` (the
      inadequacy claim is 2p30/2p31's priced bridges). **Reconciled
      (L4)**: distinct from `duratioIndefinita` (D5, a property of the
      thing), `cognitioEssentiaeDei` (2p46), `cognitioPrimiGeneris` /
      `Secundi` / `Tertii` (2p40s2), and `distinguitVerumAFalso` (2p42).
      Registry row ont2-cognitioDurationis. Used in
      `prop_230_durationisCorporisInadaequata` and
      `prop_231_durationisRerumSingulariumInadaequata`; inhabited in
      `CloseWitness.lean`. -/
  cognitioDurationis : Thing → Thing → Prop

  /-- `distinguitVerumAFalso x` : "`x` (a cognition) teaches us to
      distinguish the true from the false" — 2p42's *"docet nos verum a
      falso distinguere"* and its demonstratio's *"inter verum et falsum
      scit distinguere"* (Pars II anchor). Held as a primitive: the verb
      *distinguere* had no field, and the register's truth-side
      predicates (`Vera`, `Falsa`, `intrinsecasVeraeIdeae`) are of ideas,
      not of the act of distinguishing; 2p42's *docet nos* is folded into
      the predicate's reading (the "us" is the human mind, the reading's
      implicit subject). **Vocabulary, no constraint. Reconciled (L4)**:
      distinct from `Vera` / `Falsa` (2p32/2p35), from the three
      `cognitio…Generis` kind predicates (2p40s2 — 2p42's priced bridges
      connect the kinds to this predicate, no register statement does),
      and from Pars IV/V's `intelligit` (4p26's understanding predicate,
      distinct). Registry row ont2-distinguitVerumAFalso. Consumed by
      `prop_242_kindsVerumAFalso`; inhabited in `CloseWitness.lean`. -/
  distinguitVerumAFalso : Thing → Prop

open Pars2World

variable {Thing : Type u} [Pars2World Thing]

/-! ## Pars II Definitiones (D1–D7) — defs over the vocabulary -/

/-! **Pars II, Definition 2 — essence-belonging.** The relation
    itself is the `pertinetEssentiae` field (see its doc comment for
    the directionality note); this section anchor documents D2. The
    two clauses of D2 (*"quo dato res necessario ponitur et quo
    sublato res necessario tollitur; vel id sine quo res et vice
    versa id quod sine re nec esse nec concipi potest"*) — the
    given-removal biconditional and the mutual-inconceivability
    reading — exceed this layer's vocabulary (no removal/tollitur
    operator); the *pertinence* relation is the definitional core,
    the clause content is priced in the row 2d2 note. -/

/-- **Pars II, Definition 6 — reality and perfection are the same.**
    `Realitas x` is *by definition* `Perfectio x`: the definition's
    content (*"Per realitatem et perfectionem idem intelligo"*) is
    the synonymy itself, encoded definitionally (the Pars I Def. I
    sive-id-est precedent). The D6 row (2d6) anchors here. -/
def Realitas (x : Thing) : Prop :=
  Perfectio x

/-- **Pars II, Definition 4 — adequate idea.** An adequate idea is
    an idea which, considered in itself without relation to its
    object, has all the intrinsic properties of a true idea:
    `Idea x ∧ intrinsecasVeraeIdeae x`. The *without relation to
    the object* clause (*"quatenus in se sine relatione ad objectum
    consideratur"*) is honoured by the EXPLICATIO's own exclusion —
    D4 says the intrinsic denominations are what remain when the
    extrinsic agreement-with-ideatum (*"convenientiam ideæ cum suo
    ideato"*) is set aside — so the def carries no ideatum clause
    at all: the extrinsic agreement is the A6 bridge (Pars I row
    1a6, blocked, GAP-34), deliberately NOT part of adequacy's
    encoding. This is the adequate-idea machinery vocabulary the
    Pars II propositions (2p30–2p36, 2p41–2p43) run on. -/
def IdeaAdequata (x : Thing) : Prop :=
  Idea x ∧ intrinsecasVeraeIdeae x

/-- **The 2p49 vocabulary, statement-level: *volitio sive affirmatio et
    negatio*.** `Volitio x` is *by definition* `Affirmatio x ∨ Negatio
    x` — the statement's own "sive" (a volition, that is, an
    affirmation or a negation), encoded definitionally per the Pars I
    Def. I sive-read-as-id-est precedent (`causaSui`, `Realitas`).
    That the *only* volitions are these is 2p49's own content and is
    NOT encoded here: `prop_249_volitioIsIdea` prices the
    idea-involvement bridge as a §5 hypothesis (GAP-44) and the
    demonstratio's "præter ideam nihil sit" is exactly what that
    bridge carries. Registry row ont2-Volitio. -/
def Volitio (x : Thing) : Prop :=
  Affirmatio x ∨ Negatio x

/-! ## Pars II Axiomata (A1'–A5') — the stated axioms, as a class -/

open EthicaWorld

/-- Pars II's five stated axioms, as typeclass fields (the
    `Pars1Axioms` pattern: a `Prop` class parameterised by the
    vocabulary world, not extending it — a `Prop` cannot carry
    `Type`-valued parent fields). These are Spinoza's own statements
    at the AXIOMATA marker of Pars II — *stated axioms*, not Section
    III commitments; they are registered as rows 2a1–2a5 and need
    no `auxiliary_axioms.md` entry (that register is for commitments
    made *on Spinoza's behalf* beyond the stated register).

    Where an axiom-half exceeds this layer's vocabulary, the field
    encodes the mechanisable half and the shortfall is disclosed in
    the field's doc comment and in the registry row's notes (the
    honest-labelling rule; the possibility-claims of A1' and A3'
    second halves are the main cases). -/
class Pars2Axioms (Thing : Type u) [Pars2World Thing] : Prop where
  /-- A1' — man's essence does not involve necessary existence.

      LA: *Hominis essentia non involvit necessariam existentiam
      hoc est ex naturæ ordine tam fieri potest ut hic et ille homo
      existat quam ut non existat.*
      EN (Elwes): "The essence of man does not involve necessary
      existence, that is, it may, in the order of nature, come to
      pass that this or that man does or does not exist."

      Encoding: the first half is mechanised — for every human
      individual, the essence does NOT involve existence
      (`involvesExistence` is the Pars I Def. I primitive, the very
      predicate A1' negates). The second half (*"tam fieri potest
      ut … existat quam ut non existat"*) is a *possibility claim*
      about the order of nature — it needs a possibility operator
      this layer lacks; it is quoted and disclosed rather than
      faked (registry row 2a1, status partial). Note this axiom is
      the *negative* image of Pars I's substance side: substances
      involve existence (P7), men do not — the contrast 2p10's
      demonstratio runs on. -/
  ax21_hominisEssentiaNonInvolvitExistentiam :
    ∀ x : Thing, Homo x → ¬ involvesExistence x

  /-- A2' — man thinks.

      LA: *Homo cogitat.*
      EN (Elwes): "Man thinks."

      Encoding: for every human individual there is a mode of
      thinking that belongs to him — read here as `ModusCogitandi
      x` on the individual itself (the composite, in so far as he
      thinks, is a mode of thought; cf. 2p11's *mentis humanae
      esse* analysis where the thinking constituent IS a mode of
      thinking). Flattening (disclosed): the A2' statement does not
      say the man *is* a mode of thinking; it says he thinks. The
      mind/body decomposition (*"idea rei singularis"*, 2p11) is
      what would split the thinking-half off the composite, and
      that machinery is downstream (2p11–2p13). Registered row
      2a2, status partial. -/
  ax22_homoCogitat :
    ∀ x : Thing, Homo x → ModusCogitandi x

  /-- A3' — modes of thinking that are affects presuppose an idea
      in the same individual (first half mechanised).

      LA: *Modi cogitandi ut amor, cupiditas vel quicunque nomine
      affectus animi insigniuntur, non dantur nisi in eodem
      individuo detur idea rei amatæ, desideratæ etc. At idea dari
      potest quamvis nullus alius detur cogitandi modus.*
      EN (Elwes): "Modes of thinking, such as love, desire, or any
      other of the passions, do not take place, unless there be in
      the same individual an idea of the thing loved, desired,
      &c.  But the idea can exist without the presence of any
      other mode of thinking."

      Encoding: the first half — every affective mode of thinking
      requires an idea in the same individual. NOT carried: the
      second half (*"At idea dari potest quamvis nullus alius
      detur cogitandi modus"*) is a *possibility* claim — an idea
      can exist though no other mode of thinking exists — which
      needs a possibility operator this layer lacks (same family
      as A1''s second half); it is quoted and disclosed rather
      than faked (registry row 2a3, status partial). Also NOT
      carried: the *intentionality* of the required idea ("idea
      *rei amatæ*" — of the thing loved): the idea-of-object
      relation is the idea/ideatum machinery (GAP-34), so the
      mechanised content carries the locality clause
      (`inEodemIndividuo`) without the object-directedness. -/
  ax23_affectusIndigentIdea :
    ∀ m : Thing, ModusCogitandi m → Affectus m →
      ∃ i : Thing, Idea i ∧ inEodemIndividuo i m

  /-- A4' — we feel that a certain body is affected in many ways.

      LA: *Nos corpus quoddam multis modis affici sentimus.*
      EN (Elwes): "We perceive that a certain body is affected in
      many ways."

      Encoding: there is a body affected by (at least two distinct)
      modifications — the "multis modis" made explicit as a
      two-witness existential with distinctness. Flattening
      (disclosed): the *sentimus* half ("we feel/perceive") is
      absorbed into the statement's evidential force — the axiom is
      given as what we perceive to be the case; the perceiver
      machinery (who "we" are, the idea of the affection) is 2p12–
      2p19 and GAP-34's territory. Registry row 2a4. -/
  ax24_corpusMultisModisAfficitur :
    ∃ c f₁ f₂ : Thing, Corpus c ∧
      afficitur c f₁ ∧ afficitur c f₂ ∧ f₁ ≠ f₂

  /-- A5' — we feel and perceive no particular things besides
      bodies and modes of thought.

      LA: *Nullas res singulares præter corpora et cogitandi modos
      sentimus nec percipimus.*
      EN (Elwes): "We feel and perceive no particular things, save
      bodies and modes of thought."

      Encoding: for every particular thing that is perceived, it is
      a body or a mode of thinking — the perceived-domain
      restriction read as the universal over `percipitur` (the
      axiom's scope is what we perceive; the negation rides the
      antecedent, so the form is: perceived particular → body ∨
      thinking-mode). The sentimus/percipimus pairing is carried by
      the single `percipitur` primitive (the two verbs are read as
      one felt-perception relation; disclosed flattening —
      registry row 2a5). -/
  ax25_nullaResSingularisPraeterCorporaEtCogitandiModos :
    ∀ x : Thing, ResSingularis x → percipitur x →
      Corpus x ∨ ModusCogitandi x

/-! ## A6 — the comprehension bridge (Section III commitment, A45)

  A6 is a **stated axiom of Pars I** (Latin: *Idea vera debet cum suo
  ideato convenire*; Elwes: "A true idea must correspond with its
  ideate or object"), and its registry row `1a6` has been a `True`
  placeholder since M1 — the register had no idea/ideatum vocabulary
  to state it with. With `Idea`, `ideaOf` (Pars II) and
  `objContinetur` (base layer, row `ont-objContinetur`) now in place,
  the axiom can be stated for real.

  **Why a separate class, not a field of `Pars2Axioms`**:
  `Pars2Axioms` is the registry's *stated* register — Spinoza's own
  A1'–A5' at the Pars II AXIOMATA marker, which needs no
  `auxiliary_axioms.md` entry. A6 is stated as a Pars I axiom but
  cannot be *encoded* there (no idea vocabulary at Pars I); encoding it
  here is a substantive commitment made on Spinoza's behalf *about*
  that stated axiom (which reading of *convenire* the development
  takes), so it is a Section III commitment and carries a register
  entry (A45, `docs/auxiliary_axioms.md` §III.E). Keeping it a
  sibling class — not a parent of `Pars2Axioms` — is the
  `StatedAxioms`/`Pars1Axioms` pattern: a world can satisfy the stated
  Pars II axioms while falsifying A6's reading, which is exactly what
  a demotion bench would need. -/

/-- **A6 (A45)** — a true idea's objective content is exactly its
    ideatum. Encoded as the biconditional over ideas:
    `objContinetur i x ↔ ideaOf i x`; the ⟸ direction is the axiom's
    literal force (*the idea of `x` has `x` as objective content*, i.e.
    it agrees with its ideatum), the ⟹ direction is *convenire* read as
    agreement rather than mere inclusion (an idea cannot objectively
    contain what it is not the idea of) — disclosed as the stronger
    reading, and discharged by every model in `Ethica/Pars2/Models/`.

    **What is deliberately NOT encoded** (and why): the demonstratio
    gloss A6 carries in Pars I P30 — *"id quod in intellectu objective
    continetur, debet necessario in natura dari"* (what is objectively
    contained in the intellect must necessarily be given in nature) —
    is **absorbed at this layer**, not omitted for convenience: the
    nature-side predicate available here is `InGod`, and `InGod` is
    *provable of every thing* (`prop_15_omneInDeo`: A1 + A1ₑ +
    P14c1's uniqueness), so the gloss's content collapses into a
    theorem and a field carrying it would be a fake commitment (it
    could be discharged by `prop_15` alone). The consequence is
    disclosed in the A45 register entry ("consequences": A6's
    reality-direction is monism-absorbed; its agreement-direction is
    what carries content). The *vera* qualifier is likewise not
    encoded: the register has no truth predicate at this layer (D4's
    `intrinsecasVeraeIdeae` is the intrinsic-denomination primitive,
    not a truth predicate), so the axiom is stated of every idea —
    the flattening is the same one `Pars1Axioms`' A6 placeholder note
    anticipates ("the substantive form requires the idea/ideatum
    machinery introduced in Pars II").

    First load-bearing uses (M3 Task 1): `prop_238_commonNotionsAdequate`
    and `prop_243_trueIdeaKnowsItself`. -/
class Pars2Comprehension (Thing : Type u) [Pars2World Thing] : Prop where
  /-- A6: the objective content of an idea is exactly its ideatum.
      *Idea vera debet cum suo ideato convenire.* -/
  ax6_ideaAgreesWithIdeatum :
    ∀ i x : Thing, Idea i → (objContinetur i x ↔ ideaOf i x)

/-! ## The individuation principle (Section III commitment, A46)

  **Text finding (recorded, not glossed over).** The Latin text of the
  *Ethica* contains **no verb** *individuat* — the relation inventory's
  regex `individu` matched the noun *individuum / individua* (the
  composite individual: 1p8s, 2d7, 2p11–2p27, 2p49, 3p17s, 3p57), not a
  verb "individuates". No passage states a binary relation "x
  individuates y", so none is invented here. What 2p4's uniqueness
  content presupposes is a **principle**, and that principle has two
  textual anchors: 2p4's own *"Idea Dei ex qua infinita infinitis modis
  sequuntur, unica tantum esse potest"* (one divine idea) and 2p8's
  scholium — *"Concipiantur jam ex infinitis illis duo tantum nempe E
  et D existere … quo fit ut a reliquis reliquorum rectangulorum ideis
  distinguantur"* (ideas are distinguished by their ideata — distinct
  ideata yield distinct ideas, the INJECTIVE direction; A46 asserts the
  FUNCTIONAL direction, a generalisation of 2p4's special case to every
  ideatum, NOT the contrapositive of 2p8s). The principle is therefore encoded as a field, not a
  relation, and is NOT a `def` over `ideaOf` (a definitional
  functionality would make 2p4 true by abbreviation).

  **Why a separate class**: `Pars2World`'s fields are vocabulary, not
  axioms; this is a substantive constraint on `ideaOf`, so it follows
  the `Pars2Comprehension`/A45 pattern as a sibling `Prop` class over
  `Pars2World`. It is Section III commitment **A46**
  (`docs/auxiliary_axioms.md` §III.G), row `aux46`. -/

/-- **A46 — the one-idea-per-ideatum principle (Pars II, 2p4 / 2p8s).**
    `ax46_ideaIndividuatur i j x` says: if `i` and `j` are both ideas of the
    same ideatum `x`, then `i = j`.

    Textual anchors (verbatim): 2p4 — *"Idea Dei ex qua infinita
    infinitis modis sequuntur, unica tantum esse potest"*; 2p8s —
    *"quo fit ut a reliquis reliquorum rectangulorum ideis
    distinguantur"* (Elwes: "wherefore they are distinguished from the
    remaining ideas of the remaining rectangles").

    **Disclosure**: the text has no verb *individuat* and no binary
    "x individuates y" relation; this principle is the reading that
    discharges 2p4's `hideaObj` bridge, and it is a committed principle,
    not a theorem of the prior register. It is independent of `ideaOf`
    (no definition ties them), so it cannot make the principle true by
    abbreviation; a world may assign `ideaOf` non-functionally only by
    failing this instance. The witness
    `Ethica/Pars2/Models/IndividuationWitness.lean` inhabits it with
    two distinct ideas of two distinct ideata and fires 2p4 with it. -/
class Pars2Individuation (Thing : Type u) [Pars2World Thing] : Prop where
  /-- One idea per ideatum: co-ideata ideas coincide. -/
  ax46_ideaIndividuatur :
    ∀ i j x : Thing, Idea i → Idea j → ideaOf i x → ideaOf j x → i = j

end Ethica.Pars2
