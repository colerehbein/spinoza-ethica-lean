/-
  Spinoza, *Ethica Ordine Geometrico Demonstrata*
  Pars III — De origine et natura affectuum
  Definitiones (the opening D1–D3, D3's action/passion note, and the
  affect definitions I–XXIV: Cupiditas, Lætitia, Tristitia, Admiratio,
  Contemptus … Misericordia)

  Public-domain sources used throughout this project:
    Latin   : The Latin Library (public domain), texts/ethica3_la.txt
    English : Elwes 1883 translation (en.wikisource, public domain),
              texts/en_part3_elwes.txt

  The Curley 1985 translation is consulted for interpretive cross-check
  but never copied — references only by section when diverging from
  Elwes is significant.

  -- Design note (the M2-gap-ledger §4 item-2 question) ----------------
  Does the affect vocabulary follow the 2p49 pattern? **Yes.** The 2p49
  precedent (`Ethica/Pars2/Ontology.lean`: `Affirmatio` / `Negatio` /
  `involvitAffirmationem` as unconstrained `Pars2World` fields, the
  substantive step as a §5 hypothesis) is followed field-for-field:

  - every primitive here is **vocabulary, not an axiom** — a
    `Pars3World` field carrying no constraint, its exact text anchor in
    the field doc comment, and a `ont3-` registry row;
  - every textual *tie* the development cannot derive (adequate idea ↔
    action; the determinant's attribute; action/passion origin) travels
    as a **named §5 hypothesis on the consuming theorem**, never as a
    field constraint and never as a Section III axiom;
  - no affect is *defined into* its expected connections: `Laetitia`
    is not defined as "whatever the mind has when adequate", `Actio`
    is not defined as "whatever arises from an adequate idea" — the
    definitions carry the text's own structure only (transition,
    causality-of-affection), and the propositions pay for the bridges.

  The full reasoning, the options priced and refused, and the
  per-theorem bridge table: `docs/pars3-affect-note.md`; the decision
  is recorded as D18 in `docs/DECISIONS.md` and priced as GAP-45 in
  `docs/gaps.md`.

  -- Positional disclosure (affect definitions I–XXIV) ------------------
  The affect definitions I–XXIV encoded at the end of this file
  (*Cupiditas*, *Lætitia*, *Tristitia*, *Admiratio*, then *Contemptus*
  through *Misericordia*) stand in the TEXT after P3p59, not at the
  part's opening: the Latin puts them under *AFFECTUUM DEFINITIONES*
  only after the last proposition of Part III, and their EXPLICATIONES
  cite P3p9's scholium, P3p11's scholium and P3p52. They are encoded
  HERE, at the opening, for vocabulary-first reasons — P3p1–P3p13
  already use the affect vocabulary, and a register that introduced the
  words after their first consumers would have to forward-declare them.
  The jump is disclosed, not hidden: no registry row claims the text
  places these definitions before P3p1 (rows 3ad1–3ad24 carry the
  text's own position in their notes). Definitions V–XXIV are encoded
  in the text's own order after IV; the two definitions the text itself
  passes over (*veneratio*, *dedignatio*: *"Definitiones venerationis
  et dedignationis missas hic facio"*) are not rows.
-/

import Ethica.Pars2.Ontology

namespace Ethica.Pars3

open Ethica.Pars1 Ethica.Pars2

universe u

/-! ## The Pars III vocabulary world -/

/-- Vocabulary world for Pars III: the affect-theory primitives the
    opening definitions and P3p1–P3p3 run on. **Every field is
    vocabulary, not an axiom** — no substantive constraint is
    committed on any of them; the only substantive commitments of the
    development stay where they are registered (`Pars1Axioms`,
    `CausalAxioms`, `Pars2Axioms`, `Pars2Postulata`,
    `Pars2Comprehension`). Extends `Pars2World` (D18: the 2p49
    pattern — primitives here, ties as §5 hypotheses on consumers).

    Satisfiability: every field is an unconstrained `→ Prop`, so any
    `Pars2World` instance extends to a `Pars3World` instance by
    setting all seventy fields to `False` — nothing here can make the
    register inconsistent, and no model migration is needed (the
    Pars II models instantiate `Pars2World`, which is unchanged). -/
class Pars3World (Thing : Type u) extends Pars2World Thing where
  /-- `CausaAdequata c e` : "`c` is the adequate cause of `e`" — Pars
      III Definition I's primary term (*"Causam adæquatam appello eam
      cujus effectus potest clare et distincte per eandem percipi"*;
      Elwes: "By an adequate cause, I mean a cause through which its
      effect can be clearly and distinctly perceived"). Held as a
      primitive, not a def over a clarity predicate: no
      clarity/distinctness predicate exists at this layer (Pars II's
      `percipitur` is unary and carries A4''s *sentimus*, not D1's
      through-cause clarity).

      The register does carry the *"per … intelligi"* relation —
      `intelligibleThrough`, in `Ethica/Pars1/Causation.lean`, with
      axiom A4 (`ax4_effectIntelligibleThroughCause : Cause c e →
      intelligibleThrough e c`). Encoding D1 as
      `Cause c e ∧ intelligibleThrough e c` was considered and
      **refused**: `intelligibleThrough` is a bare dependence relation
      carrying no adequacy content (the identical shape would satisfy
      D1's *inadaequata* half, so the *adaequata / inadaequata*
      contrast would be erased), and this class chain extends
      `EthicaWorld` through `Pars2World`, not `CausalWorld`, so that
      encoding would import the Pars I causal layer (and A4 with it)
      into the affect vocabulary. D1's content is therefore carried by
      the relation's name and reading — disclosed at GAP-45.

      One of **three** causal relations in the development —
      `Cause`/`intelligibleThrough` (Pars I), `causeOfEssence`
      (GAP-30), `CausaAdequata` (here) — with no stated interrelation
      between them. Stated, not built. Vocabulary, no constraint.
      Registry row ont3-CausaAdequata. -/
  CausaAdequata : Thing → Thing → Prop

  /-- `CausaInadaequata c e` : "`c` is the inadequate (partial) cause
      of `e`" — Definition I's second half (*"Inadæquatam autem seu
      partialem illam voco cujus effectus per ipsam solam intelligi
      nequit"*; Elwes: "By an inadequate or partial cause, I mean a
      cause through which, by itself, its effect cannot be understood").
      Kept apart from `CausaAdequata` (the text names both and commits
      no relation between them; D2's *at contra* is a contrast of
      readings, not an encoded exclusivity). Vocabulary, no constraint.
      Registry row ont3-CausaInadaequata. -/
  CausaInadaequata : Thing → Thing → Prop

  /-- `affectioCorporis f c` : "`f` is an affection (modification) of
      body `c`" — Definition III's subject term (*"Per affectum
      intelligo corporis affectiones quibus ipsius corporis agendi
      potentia augetur vel minuitur"*). Pars II carries `afficitur c f`
      (body `c` is affected by `f`, A4''s *sentimus* shape); this field
      is the same content in the text's own noun direction (the
      affection, then the body), so the D3 definition can be stated
      without the afficitur inversion. Vocabulary, no constraint.
      Registry row ont3-affectioCorporis. -/
  affectioCorporis : Thing → Thing → Prop

  /-- `augetPotentiam f c` : "affection `f` increases body `c`'s power
      of acting" — D3's *"agendi potentia augetur … juvatur"* (the
      "aided" half folded in, as D3's own *vel* pairs them: increase or
      aid). Vocabulary, no constraint. Registry row
      ont3-augetPotentiam. -/
  augetPotentiam : Thing → Thing → Prop

  /-- `minuitPotentiam f c` : "affection `f` diminishes body `c`'s
      power of acting" — D3's *"minuitur … coercetur"* (diminished or
      constrained). Kept apart from `augetPotentiam`: the POSTULATA's
      first postulate names affections that do *neither*, so the two
      are not an exhaustive or exclusive pair and no relation between
      them is committed. Vocabulary, no constraint. Registry row
      ont3-minuitPotentiam. -/
  minuitPotentiam : Thing → Thing → Prop

  /-- `transitioAdMajoremPerfectionem t` : "`t` is a transition from a
      lesser to a greater perfection" — the affect definition II
      (*"Lætitia est hominis transitio a minore ad majorem
      perfectionem"*). The *transition* reading is D3's EXPLICATIO
      (*"Dico transitionem. Nam lætitia non est ipsa perfectio"*) and
      is carried by this primitive's name, not by a `Perfectio`-based
      def: a comparison-of-perfections operator over time does not
      exist at this layer (Pars II's `Perfectio` is a plain predicate,
      D6's reality synonym), so the transition is held primitive with
      the reading disclosed. Vocabulary, no constraint. Registry row
      ont3-transitioAdMajoremPerfectionem. -/
  transitioAdMajoremPerfectionem : Thing → Prop

  /-- `transitioAdMinoremPerfectionem t` : "`t` is a transition from a
      greater to a lesser perfection" — affect definition III
      (*"Tristitia est hominis transitio a majore ad minorem
      perfectionem"*). Same encoding note as the greater-direction
      field; kept a separate field because the text's two definitions
      are two definitions and the *contrarius* relation between the
      affects is exactly what the EXPLICATIO argues for, not assumes.
      Vocabulary, no constraint. Registry row
      ont3-transitioAdMinoremPerfectionem. -/
  transitioAdMinoremPerfectionem : Thing → Prop

  /-- `imaginatioDefixa x` : "`x` is an imagination on which the mind
      remains fixed" — affect definition IV's core (*"Admiratio est rei
      alicujus imaginatio in qua mens defixa propterea manet quia hæc
      singularis imaginatio nullam cum reliquis habet connexionem"*;
      Elwes: "Wonder is the conception (*imaginatio*) of anything,
      wherein the mind comes to a stand"). The *because*-clause (the
      singular imagination's lack of connection with the rest) is NOT
      encoded — the register has no imagination-connexion relation (the
      association machinery is 2p18's, priced at GAP-40's family) — and
      is disclosed here rather than faked. Vocabulary, no constraint.
      Registry row ont3-imaginatioDefixa. -/
  imaginatioDefixa : Thing → Prop

  /-- `determinat x y` : "`x` determines `y`" — P3p2's relation
      (*"Nec corpus mentem ad cogitandum nec mens corpus ad motum neque
      ad quietem nec ad aliquid (si quid est) aliud determinare
      potest"*). Encoding disclosure: the text's *ad cogitandum* /
      *ad motum neque ad quietem* object-slot is **folded** into the
      two-place relation — `determinat x y` reads "`x` determines `y`
      (to think, or to motion or rest, as the case may be)". The layer
      has no motion/rest vocabulary (GAP-41's physical machinery), so
      the state slot is not a separate argument; the proposition's
      content survives because P3p2 is about *no* determination at all,
      not about a particular target state. Vocabulary, no constraint.
      Registry row ont3-determinat. -/
  determinat : Thing → Thing → Prop

  /-- `oriturEx k i` : "`k` arises from / depends on `i`" — P3p3's
      relation in both directions of the text (*"Mentis actiones ex
      solis ideis adæquatis oriuntur, passiones autem a solis
      inadæquatis pendent"*): *oriri ex* and *pendere ab* are encoded
      as ONE dependence relation, disclosed — the demonstratio treats
      them as one move ("actiones … sequuntur / passiones … pendent"),
      and two relations with no encoded difference would be a fake
      distinction. Vocabulary, no constraint. Registry row
      ont3-oriturEx. -/
  oriturEx : Thing → Thing → Prop

  /-- `destruit e x` : "`e` destroys `x`" — the destroying relation of
      P3p4 (*"Nulla res nisi a causa externa potest destrui"*). Two
      fields, not one: `destruit` and `causaExterna` are kept apart
      precisely because P3p4's claim is the *link* between them — folding
      externality into a single `destruitExterne` relation would make the
      proposition true by abbreviation (the 2p49 rejected option (a)
      pattern). Vocabulary, no constraint. Registry row
      ont3-destruit. -/
  destruit : Thing → Thing → Prop

  /-- `causaExterna c x` : "`c` is a cause external to `x`" — P3p4's
      *causa externa* and P3p5's *in eodem subjecto* contrast. Named
      apart from Pars I's `Cause` (which lives on `CausalWorld`, not on
      this class chain) and read as "not internal to `x`": the register
      does not type internality either, so the reading is carried by the
      name (disclosed, GAP-46). Vocabulary, no constraint. Registry row
      ont3-causaExterna. -/
  causaExterna : Thing → Thing → Prop

  /-- `inEodemSubjecto a b` : "`a` and `b` are in the same subject" —
      P3p5's *"eatenus in eodem subjecto esse nequeunt"*. Kept apart from
      Pars II's `inEodemIndividuo` (A3'': same *individual*): the text's
      word here is *subjectum*, the bearer of inherence, and the two are
      related by nothing in the register (no claim that a subject is an
      individual or conversely). Vocabulary, no constraint. Registry row
      ont3-inEodemSubjecto. -/
  inEodemSubjecto : Thing → Thing → Prop

  /-- `conatus c x` : "`c` is the conatus (endeavour) of `x`" — P3p6's
      *"Unaquæque res quantum in se est, in suo esse perseverare
      conatur"* as the relation `x`-endeavours-`c`; P3p7 then says the
      conatus is the thing's actual essence (`estActualisEssentia`), and
      P3p8 that it involves indefinite time. Held as a relation rather
      than a one-place predicate so that P3p7's *"nihil est præter …
      essentiam"* can be stated as the identity of what the two
      relations pick out (the 2p7 biconditional-from-two-directional-
      bridges pattern). The *"quantum in se est"* hedge and the
      *perseverare* content are carried by the name — no degree-of-power
      measure exists at this layer (GAP-46). Vocabulary, no constraint.
      Registry row ont3-conatus. -/
  conatus : Thing → Thing → Prop

  /- Inventory note (D26): `perseverare` is HOMED here, not a second
      relation. The relation-inventory entry `perseverare` was an open
      hole only because no field carries that name; the clause
      *"in suo esse perseverare"* is the content clause of `conatus`
      above, whose anchor sentence is P3p6 and whose doc already records
      that the clause is carried by the name. There is no object slot to
      fill: *in suo esse* names the thing's own being, and essences are
      not Things in this universe (the GAP-30 machinery note). The
      stem's other occurrences are NOT this clause: 1p24c's *"ut in
      existendo perseverent"* and 2p45s's *"in existendo perseverat"*
      say a thing perseveres in existing (duration; GAP-25 family — no
      temporal layer here), and 3p59's *"perseverandi in ipsius
      præsentia"* is the lover's remaining in the beloved's presence.
      All three are disclosed as unencoded persistence, not as a missing
      relation. -/

  /-- `estActualisEssentia c x` : "`c` is the actual essence of `x`" —
      P3p7's *"nihil est præter ipsius rei actualem essentiam"*. Named
      apart from Pars II's `pertinetEssentiae i x` (essence-*belonging*
      for ideas, D2 of Pars II): P3p7 states an identity between what
      the conatus is and the thing's *actual* essence, which
      essence-belonging cannot express (the two are related by nothing in
      the register — GAP-46). Vocabulary, no constraint. Registry row
      ont3-estActualisEssentia. -/
  estActualisEssentia : Thing → Thing → Prop

  /-- `tempusFinitumInvolvit c` : "`c` involves a finite (limiting) time"
      — P3p8's *"nullum tempus finitum sed indefinitum involvit"*, held
      in the negative member of the pair because the text states the
      proposition in that direction (*"nullum … sed"*). The indefinite
      member is `tempusIndefinitumInvolvit` **by definition** (below):
      the *sed* pairing is the proposition's own equation, the `Volitio`
      / `Realitas` sive-pattern — free, not priced. Applies to the
      conatus (a thing), not to the thing's duration: `duratioIndefinita`
      (Pars II D5) is the *duration* predicate and P3p8 is explicitly not
      a claim about any thing's actual duration (P3p8's demonstratio:
      the conatus *would* extend indefinitely *if* nothing external
      destroyed the thing). Vocabulary, no constraint. Registry row
      ont3-tempusFinitumInvolvit. -/
  tempusFinitumInvolvit : Thing → Prop

  /-- `conscius m c` : "`m` is conscious of `c`" — P3p9's *"hujus sui
      conatus est conscia"*. No consciousness vocabulary exists in Pars
      II (2p23's *sui conscia* was never a field), so the relation is
      introduced here, unconstrained. Vocabulary, no constraint. Registry
      row ont3-conscius. -/
  conscius : Thing → Thing → Prop

  /-- `secluditExistentiam i c` : "`i` excludes the existence of `c`" —
      P3p10's *"Idea quæ corporis nostri existentiam secludit"* and
      P3p13's *"rerum … quæ horum existentiam secludunt"*. One relation
      for both occurrences (the `oriturEx` one-relation precedent: the
      text uses the same verb and the register has no ground for two).
      Vocabulary, no constraint. Registry row
      ont3-secluditExistentiam. -/
  secluditExistentiam : Thing → Thing → Prop

  /-- `conatusAdImaginandum k x` : "endeavour `k` is directed at
      imagining `x`" — P3p12's *"Mens quantum potest ea imaginari
      conatur"*. Blend of the conatus relation with an imagination
      target; the *quantum potest* hedge is carried by the name (no
      degree-of-power measure at this layer — GAP-46), and `imaginatio`
      itself has no relation in the register (only the D4-affect
      `imaginatioDefixa`), so the target relation is what P3p12 needs.
      Vocabulary, no constraint. Registry row
      ont3-conatusAdImaginandum. -/
  conatusAdImaginandum : Thing → Thing → Prop

  /-- `conatusAdRecordandum k y` : "endeavour `k` is directed at
      remembering `y`" — P3p13's *"conatur quantum potest rerum
      recordari quæ horum existentiam secludunt"*. Same shape as
      `conatusAdImaginandum`; the text's *recordari* and *imaginari* are
      kept as two targets because the proposition contrasts them
      (imagining the harmful thing vs. remembering what excludes it).
      Vocabulary, no constraint. Registry row ont3-conatusAdRecordandum. -/
  conatusAdRecordandum : Thing → Thing → Prop

  /-- `essentiaDeterminataAdAgendum e h` : "`e` is the essence of `h`
      determined (by some given affection) to act" — affect definition
      I's structure (*"Cupiditas est ipsa hominis essentia quatenus ex
      data quacunque ejus affectione determinata concipitur ad aliquid
      agendum"*). The *quatenus ex data affectione determinata* clause
      is what the primitive's name carries; the affection that does the
      determining is not a separate argument because D1's own
      EXPLICATIO generalises it (*"per affectionem humanæ essentiæ
      quamcunque ejusdem essentiæ constitutionem intelligimus"*) — the
      determination is part of the essence's constitution, not a
      relation to a further thing. Vocabulary, no constraint. Registry
      row ont3-essentiaDeterminataAdAgendum. -/
  essentiaDeterminataAdAgendum : Thing → Thing → Prop

  /-- `simulAffecta m a b` : "mind `m` was ONCE affected by affects `a` and `b`
      TOGETHER" — P3p14's antecedent (*"Si mens duobus affectibus simul
      affecta semel fuit"*, Elwes: "If the mind has once been affected by
      two emotions at the same time").

      **Temporal disclosure (the price this field carries).** The Latin
      carries three temporal markers: *simul* (at the same time), *semel*
      (once), and the *postea* of the consequent ("whenever it is
      afterwards affected"). The register has no temporal operator — no
      occurrence, no ordering, no instant (`tempusFinitumInvolvit` /
      `tempusIndefinitumInvolvit` are predicates on a conatus's time, not
      an ordering; a temporal layer is GAP-25's family and D5's duration
      predicates are not an order either). Rather than fake one, all three
      markers are carried by this relation's NAME: *simul … semel* is the
      "together, at one past occasion" of the first argument-pair, and
      *postea* is the fact that `afficiturMente m a` (the second
      occurrence) is a separate premise of `prop_314`. The relation is
      therefore not a formula over time; it is a primitive whose reading
      is the text's sentence. Vocabulary, no constraint. Registry row
      ont3-simulAffecta. -/
  simulAffecta : Thing → Thing → Thing → Prop

  /-- `afficiturMente m a` : "mind `m` is affected by affect `a`" — P3p14's
      consequent (*"afficietur etiam altero"*, Elwes: "it will be also
      affected by the other"). Named apart from Pars II's `afficitur`
      (body affected by a thing, A4''s *sentimus* shape) because the
      subject here is the MIND and the object an affect; the two are
      related by nothing in the register. This is the relation P3p14–P3p18
      turn on, and the one whose temporal index (`postea`) is disclosed on
      `simulAffecta`. Vocabulary, no constraint. Registry row
      ont3-afficiturMente. -/
  afficiturMente : Thing → Thing → Prop

  /-- `recordatur m b` : "mind `m` remembers (recalls) `b`" — P3p14's
      demonstratio: *"ubi mens postea eorum alterutrum imaginatur, statim
      et alterius recordabitur (per propositionem 18 partis II)"*. The
      *statim* (straightway) is 2p18's association, which the register
      lacks (GAP-34's imagination machinery), and *recordari* is kept apart
      from `imaginari` for the reason recorded at `conatusAdRecordandum`:
      the text contrasts them (P3p12 imagines, P3p13 remembers what
      excludes). Vocabulary, no constraint. Registry row ont3-recordatur.
      -/
  recordatur : Thing → Thing → Prop

  /-- `causaPerAccidens x a` : "`x` is the accidental (*per accidens*) cause
      of affect `a`" — P3p15: *"Res quæcunque potest esse per accidens causa
      lætitiæ, tristitiæ vel cupiditatis"*, and its demonstratio's
      *"non per se sed per accidens causa erit"*.

      NOT defined as "cause via association" — that would make P3p15 true by
      abbreviation (the 2p49 option-(a) refusal, renewed here): the
      proposition's content is precisely that association CONFERS accidental
      causality, so the conferring step is a named §5 hypothesis
      (`haccidentale`) on `prop_315`, not a definition. The *per se* /
      *per accidens* contrast is carried by two fields, not one, because the
      text's contrast (P3p15's *non per se*, P3p17's *per se tristitiæ
      causa*) is a distinction the affects' definitions (VIII/IX, *propensio*
      / *aversio*) later depend on. Vocabulary, no constraint. Registry row
      ont3-causaPerAccidens. -/
  causaPerAccidens : Thing → Thing → Prop

  /-- `causaPerSe x a` : "`x` is the cause through itself (*per se*) of
      affect `a`" — P3p17's *"hæc res per se tristitiæ causa"* (Elwes: "the
      given thing is (by hypothesis) in itself a cause of pain") and P3p15's
      explicit contrast *"non per se sed per accidens"*. Kept apart from
      `causaPerAccidens` with no relation committed between them: the text
      never says the two exhaust the causal field, and P3p15's POSTULATUM 1
      case (an affection that neither increases nor diminishes power) is a
      third possibility. Vocabulary, no constraint. Registry row
      ont3-causaPerSe. -/
  causaPerSe : Thing → Thing → Prop

  /-- `similis x o` : "`x` has something similar to `o`" — P3p16's
      *"rem aliquam aliquid habere imaginamur simile objecto"* (Elwes:
      "we conceive, that a given object has some point of resemblance with
      another object"). Deliberately NOT Pars I's `sameNature` (2p7's
      *eadem natura*): resemblance here is a partial, accidental likeness
      that need not be identity of nature, and the text's whole point is
      that the point of resemblance *"non sit horum affectuum efficiens
      causa"* — so no relation to `sameNature` is committed. Vocabulary, no
      constraint. Registry row ont3-similis. -/
  similis : Thing → Thing → Prop

  /-- `Amor m x` : "`m` loves `x`" / `m`'s love is directed at `x` — the
      affect P3p16, P3p19 and P3p21–P3p23 run on (*"eam tamen amabimus"*,
      *"id quod amat"*, *"amore ergo eum afficiemur"*).

      **Positional disclosure.** The text's DEFINITION of love stands in
      AFFECTUUM DEFINITIONES VI, *after* P3p59 (*"Amor est lætitia
      concomitante idea causæ externæ"*), and row 3p13n deferred it for
      that reason. But P3p16–P3p23 use love substantively, so it is
      introduced here as a primitive — exactly the positional jump
      `Laetitia`/`Tristitia` already make in this file (see the header's
      positional disclosure, rows 3ad2/3ad3). **Not defined as
      "laetitia + idea of an external cause"**: that abbreviation is the
      D18 refusal pattern, and the register has no idea-of-a-cause relation
      to build it from. The def-VI content is bought where it is used —
      `prop_322`'s `hamorExCausa` bridge — not assumed by the field.

      Binary, not unary: the text's uses here are relational (*id quod
      amat*), and a unary affect-predicate plus a separate directedness
      relation would double-count the same content. Vocabulary, no
      constraint. Registry row ont3-Amor. -/
  Amor : Thing → Thing → Prop

  /-- `Odium m x` : "`m` hates `x`" — the symmetric primitive to `Amor`,
      anchored on P3p20 (*"Qui id quod odio habet"*) and affect definition
      VII (*"Odium est tristitia concomitante idea causæ externæ"*, also
      after P3p59 — same positional disclosure as `Amor`). Two fields, not
      one with a sign: the D18 refusal of define-by-abbreviation (a single
      `Amor` with a polarity bit would make P3p17's *"eandem odio habebimus
      et simul amabimus"* unstatable). Vocabulary, no constraint. Registry
      row ont3-Odium. -/
  Odium : Thing → Thing → Prop

  /-- `imagoRei i x` : "`i` is an image of thing `x`" — P3p18's *"imago rei
      præteritæ aut futuræ"* and its demonstratio's *"rei imago in se sola
      considerata"*. The imagination itself is 2p17's (GAP-34); this field
      is only the image-to-thing arrow the proposition needs, and no
      relation to `imaginatur` or `affectusExImagine` is committed — the
      text supplies those links case by case. Vocabulary, no constraint.
      Registry row ont3-imagoRei. -/
  imagoRei : Thing → Thing → Prop

  /-- `junctaImaginiTemporis i` : "image `i` is JOINED to the image of past
      or future time" — P3p18's demonstratio, verbatim: *"nec ipsam ut
      præteritam aut futuram imaginatur nisi quatenus ejus imago juncta est
      imagini temporis præteriti aut futuri (vide scholium propositionis 44
      partis II)"*.

      **This is the disclosure the brief asked for, made explicit.** The
      field carries "past-or-future" as ONE unanalysed junction, so the
      register cannot say that hope is future-directed and fear
      future-directed-and-aversive in different ways: the two directions are
      not separable at this layer. **Superseded rationale**: that
      insufficiency is why AFFECTUUM DEFINITIONES XII–XV (*spes* / *metus* /
      *securitas* / *desperatio*) were once left as quoted-not-formalised
      rows (3p18n2); they are now encoded as rows 3ad12–3ad15 (GAP-55) with
      separate unconstrained fields for the degree/doubt clauses
      (`inconstans`, `dubitatDeEventu`, `causaDubitandiSublata`), NOT by
      abbreviation, so the junction alone still does not express a
      separable future direction or a degree of doubt (D16 deferred the
      modal hub; no time ordering either). Vocabulary, no constraint.
      Registry row ont3-junctaImaginiTemporis. -/
  junctaImaginiTemporis : Thing → Prop

  /-- `affectusExImagine m a i` : "affect `a` of mind `m` arises from image
      `i`" — P3p18's *"Homo ex imagine rei præteritæ aut futuræ eodem
      lætitiæ et tristitiæ affectu afficitur ac ex imagine rei præsentis"*,
      whose demonstratio compares the affect *ex imagine* in the two cases.
      Three places: the mind, the affect, the image — because the
      proposition's claim is that the same affect follows from either image,
      and folding any two of the three would state the conclusion in the
      field. Vocabulary, no constraint. Registry row
      ont3-affectusExImagine. -/
  affectusExImagine : Thing → Thing → Thing → Prop

  /-- `idemImagoEtConstitutio i j` : "images `i` and `j` are the same image
      and correspond to the same constitution of the body" — P3p18's
      demonstratio, which makes TWO identifications and needs both: the image
      *in se sola considerata* is identical whatever its time-reference
      (*"rei imago in se sola considerata eadem est"*, 2p44s), and by 2p16c2
      the bodily constitution or affection is therefore identical
      (*"corporis constitutio seu affectus idem est"*).

      Kept as ONE relation with the two layers disclosed in the name ("image
      and constitution"), not two, because the register has no separate
      vocabulary for a bodily constitution and inventing one would add a
      field that only ever appears in this pair. The two-layer reading is
      named here, and `prop_318` prices the identity step
      (`hidentitasImaginis`) and the affect step (`haedemAffectus`)
      separately. Vocabulary, no constraint. Registry row
      ont3-idemImagoEtConstitutio. -/
  idemImagoEtConstitutio : Thing → Thing → Prop

  /-- `imaginatur m x` : "`m` imagines `x`" — P3p19's *"Qui id quod amat
      destrui imaginatur"* and P3p20's *"Qui id quod odio habet, destrui
      imaginatur"*. The imagination is 2p17's; the register carries it only
      through `imaginatioDefixa` (D4's wonder) and the two conatus-target
      relations, none of which is "m imagines x". In P3p19/P3p20 `x` here is
      the image, not the imagined content: the destruction/preservation is
      carried by the image's relation to the loved thing
      (`secluditExistentiam` / `ponitExistentiam`), which is how the
      demonstrationes themselves put it.

      **Reconciled (L4) with the affect definitions V–XXIV — disclosed
      content shift, same field.** In `Commiseratio` (XVIII, row 3ad18) the
      same two-place field carries the imagined CONTENT, not an image:
      `imaginatur m y` is "m imagines another y" and `imaginatur m e` is "m
      imagines an evil e" (the Latin *alteri quem nobis similem esse
      imaginamur* / *mali quod … evenit*). No new field was added and no
      register statement equates the image-reading with the
      content-reading; the two readings are kept apart by this disclosure.
      Vocabulary, no constraint. Registry row ont3-imaginatur. -/
  imaginatur : Thing → Thing → Prop

  /-- `ponitExistentiam y x` : "`y` posits (affirms) the existence of `x`" —
      P3p19's demonstratio: *"imaginatio ab iis juvatur quæ rei existentiam
      ponunt et contra coercetur iis quæ rei existentiam secludunt"*. The
      complement of `secluditExistentiam` (P3p10/P3p13) and kept a separate
      field for the same reason that one is: the text names the two
      directions and the register commits no relation between them (a
      negation link would be a claim the text nowhere makes). Vocabulary, no
      constraint. Registry row ont3-ponitExistentiam. -/
  ponitExistentiam : Thing → Thing → Prop

  /-- `imaginaturAlterumAffectum m x a` : "`m` imagines `x` to be affected by
      affect `a`" — P3p21's *"Qui id quod amat lætitia vel tristitia affectum
      imaginatur"* and P3p23's *"Qui id quod odio habet, tristitia affectum
      imaginatur"*. Three places because the affect imagined belongs to
      ANOTHER thing than the imagining mind — which is the whole content of
      these propositions (the lover's affect follows the beloved's) and
      cannot be folded without losing it. Vocabulary, no constraint. Registry
      row ont3-imaginaturAlterumAffectum. -/
  imaginaturAlterumAffectum : Thing → Thing → Thing → Prop

  /-- `causaExternaAffectus y a` : "`y` is the external cause of affect `a`"
      — AFFECTUUM DEFINITIONES VI/VII's *"lætitia/tristitia concomitante idea
      causæ externæ"*, which P3p22's demonstratio invokes verbatim (*"hæc
      lætitia vel tristitia in nobis supponitur dari concomitante idea causæ
      externæ; ergo (per scholium propositionis 13 hujus) … amore vel odio
      afficiemur"*).

      **The price is stated here.** What the text has is an idea (of the
      cause) accompanying an affect; the register has no idea-of-a-cause
      relation and no accompaniment. So the def-VI structure is carried as
      *"y is the affect's external cause"* — the idea side is NOT encoded,
      and the step from it to love/hate travels as `prop_322`'s
      `hamorExCausa` bridge. Named apart from `causaExterna y x` (external
      to a THING, P3p4/P3p5): the second argument here is an affect.
      Vocabulary, no constraint. Registry row ont3-causaExternaAffectus. -/
  causaExternaAffectus : Thing → Thing → Prop

  /-- `opponitur x d` : "`x` is set against (opposes) `d`" — P3p6's
      demonstratio, verbatim: *"neque ulla res aliquid in se habet a quo
      possit destrui … sed contra ei omni quod ejusdem existentiam potest
      tollere, opponitur (per propositionem praecedentem)"*, with P3p5's
      *"Res eatenus contrariæ sunt naturæ … quatenus una alteram potest
      destruere"* as its anchor in the proposition immediately before.

      **Why this field exists (the GAP-46 process rule).** *Opponitur* is a
      word in P3p6's demonstratio that had no field: the first encoding of
      P3p6 therefore landed its conclusion on a §5 hypothesis whose
      antecedent restated P3p4's conclusion, and the theorem became a
      priced restatement rather than a derivation. That was a MISSING
      RELATION recorded as a missing commitment. With the relation present,
      the opposition step becomes a premise of the right shape
      (`∀ d, destruit d x → opponitur x d`) and P3p4 does the work of
      establishing which things could destroy `x`.

      The text does not derive opposition from destruction — it asserts the
      *sed contra* as the thing's stance toward everything that could take
      its existence away. So `hopponit` in `prop_36_unaquaequeResConatur`
      remains a premise; what changed is that it is now a premise about a
      RELATION the register has, not a hypothesis standing in for the
      relation. Vocabulary, no constraint. Registry row ont3-opponitur. -/
  opponitur : Thing → Thing → Prop

  /-- `exprimitPotentiam x` : "`x` expresses God's power in a certain and
      determinate way" — P3p6's demonstratio: *"Res enim singulares modi
      sunt quibus Dei attributa certo et determinato modo exprimuntur (per
      corollarium propositionis 25 partis I) hoc est (per propositionem 34
      partis I) res quæ Dei potentiam qua Deus est et agit, certo et
      determinato modo exprimunt"*.

      **Shape**: one-place, not a relation to God. The Latin's subject is
      the thing (*res … exprimunt*) and the object is the divine power
      (*Dei potentiam … exprimunt*); the relation to God is already carried
      by the register's `InGod` (Pars I/II), and re-encoding it here would
      duplicate it with no textual gain — so the predicate states what the
      thing does (expresses power, determinately) and leaves *whose* power
      to the name and the citation.

      **It IS the unary shadow of `exprimit x y`** (Pars I, row
      `ont-exprimit`), at `y` = God's power: *"res quæ Dei potentiam …
      exprimunt"* is that relation with its object slot fixed to the
      divine power. **Kept as a named special case, not replaced** (D20):
      the register has no term for God's power at this class chain's
      layer — 1p34 (*"Dei potentia est ipsa ipsius essentia"*) is
      mechanised on the Pars I causal layer, which `Pars3World` does not
      extend — so writing `exprimit x (potentiaDei)` would require
      inventing a term. The relation is therefore not silently dropped
      and not duplicated: the two names are related by the §5 bridge
      `hpotentiaExprimit` on the consuming theorem (GAP-48), which is
      where the 1p34 substitution is paid.

      **The bridge is an assertion, not a derivation.** `hpotentiaExprimit`
      is a HYPOTHESIS on `prop_36`; the register neither derives it nor
      could — with no term for the divine power at this layer, the
      identity of "the attribute expressed" with "the power expressed"
      is priced, not proved. It now also takes Def. VI's clause
      `expressesEternalEssence a` as an antecedent, so the 1p34
      substitution is stated over an attribute that expresses the
      eternal essence rather than over bare attributeship (1p34:
      *"Dei potentia est ipsa ipsius essentia"*). Asserted, not
      derived, at both places.

      **1p34 is NOT re-axiomatised.** *"Dei potentia est ipsa ipsius
      essentia"* is already mechanised on the Pars I layer
      (`prop_134`/`deiPotentiaEstEssentia` family), which this class chain
      does not extend; the cross-reference is named here and no axiom is
      added. What the register lacks is the step from "expresses the power
      determinately" to "endeavours" — that is
      `Ethica.Pars3.ConatusExOppositione`, given ONE home in
      `Propositions.lean`. Vocabulary, no constraint. Registry row
      ont3-exprimitPotentiam. -/
  exprimitPotentiam : Thing → Prop

  /-- `conatusAdAffirmandum k x` : "endeavour `k` is directed at affirming
      content `x`" — P3p25's *"Id omne de nobis deque re amata affirmare
      conamur quod nos vel rem amatam lætitia afficere imaginamur"* and
      P3p26's *"Id omne de re quam odio habemus, affirmare conamur …"*.
      Same conatus-target shape as `conatusAdImaginandum` /
      `conatusAdRecordandum`; a separate field because *affirmare* is not
      *imaginari* and the proposition names a distinct target. The content
      `x` is the "id omne" affirmed. **NOT the same primitive as Pars II's
      `Affirmatio`** (2p49 vocabulary, `Ethica/Pars2/Ontology.lean`,
      `Affirmatio : Thing → Prop`): `Affirmatio` is a unary property of a
      mode of thinking, whereas this is a two-place endeavour-target
      relation, and **no register statement ties the two** (no definition,
      no bridge) — the 2p48s *affirmandi/negandi* vocabulary and P3p25's
      *affirmare conamur* are left unreconciled beyond the name. Vocabulary,
      no constraint. Registry row ont3-conatusAdAffirmandum. -/
  conatusAdAffirmandum : Thing → Thing → Prop

  /-- `conatusAdNegandum k x` : "endeavour `k` is directed at denying
      content `x`" — P3p25's *"et contra id omne negare quod nos vel rem
      amatam tristitia afficere imaginamur"* and P3p26's *"id contra
      negare quod ipsam lætitia afficere imaginamur"*. Kept apart from
      `conatusAdAffirmandum` as the *contra* pair the text names (the
      `secluditExistentiam`/`ponitExistentiam` discipline: no relation
      between the two is committed). **NOT the same primitive as Pars II's
      `Negatio`** (2p49 vocabulary, `Ethica/Pars2/Ontology.lean`,
      `Negatio : Thing → Prop`): `Negatio` is a unary property of a mode of
      thinking, whereas this is a two-place endeavour-target relation, and
      **no register statement ties the two** (no definition, no bridge).
      Vocabulary, no constraint. Registry row ont3-conatusAdNegandum. -/
  conatusAdNegandum : Thing → Thing → Prop

  /-- `conducitAdLaetitiam x` : "`x` conduces to joy" — P3p28's *"Id omne
      quod ad lætitiam conducere imaginamur"*. One-place predicate because
      the text's *conducere* is directed at an affect (joy), not at a
      second thing; `Laetitia` is the affect vocabulary's primitive. The tie
      to `Laetitia` is NAME-ONLY — nothing in the register forces an `x`
      with `conducitAdLaetitiam x` to relate to any actual `Laetitia`
      (unlike `causaExternaAffectus y a` / `causaInternaAffectus x a`, which
      take the affect as an argument). The one-place form was kept because
      the proposition names joy as the target of *conducere* without
      quantifying an affect value and no affect-argument relation was
      invented; this is the `imaginatioDefixa` precedent (the name carries
      the textual linkage without a definitional or relational tie).
      Disclosed, not hidden. Vocabulary, no constraint. Registry row
      ont3-conducitAdLaetitiam. -/
  conducitAdLaetitiam : Thing → Prop

  /-- `conducitAdTristitiam x` : "`x` conduces to sadness" — P3p28's *"quod
      vero eidem repugnare sive ad tristitiam conducere imaginamur"*. The
      *repugnare* (be repugnant to joy) clause is FOLDED into this field by
      the text's own *sive* pairing (the `oriturEx` / `augetPotentiam`
      precedent): the register has no separate "repugnant to joy" field
      and the sentence treats the two as one reading. The tie to `Tristitia`
      is NAME-ONLY — nothing in the register forces an `x` with
      `conducitAdTristitiam x` to relate to any actual `Tristitia` (unlike
      `causaExternaAffectus y a` / `causaInternaAffectus x a`, which take
      the affect as an argument); the one-place form was kept because the
      proposition names sadness as the target of *conducere* without
      quantifying an affect value, and no affect-argument relation was
      invented (the `imaginatioDefixa` precedent). Disclosed, not hidden.
      Vocabulary, no constraint. Registry row
      ont3-conducitAdTristitiam. -/
  conducitAdTristitiam : Thing → Prop

  /-- `conatusAdPromovendum k x` : "endeavour `k` is directed at promoting
      `x` (that it come to be)" — P3p28's *"conamur promovere ut fiat"*.
      Sibling of `conatusAdImaginandum` / `conatusAdRecordandum`; the
      *ut fiat* (existence) clause is carried by the name (no existence
      event vocabulary at this layer — `ponitExistentiam` is an image's
      relation to a thing, not an action's). Vocabulary, no constraint.
      Registry row ont3-conatusAdPromovendum. -/
  conatusAdPromovendum : Thing → Thing → Prop

  /-- `conatusAdAmovendum k x` : "endeavour `k` is directed at removing
      (`x`)" — P3p28's *"amovere vel destruere conamur"*. The *vel
      destruere* limb is folded into the name's reading (the text's own
      *vel* pairs them; `destruit e x` is the destructive relation, not the
      conatus target). Vocabulary, no constraint. Registry row
      ont3-conatusAdAmovendum. -/
  conatusAdAmovendum : Thing → Thing → Prop

  /-- `aspicitCumLaetitia h x` : "`h` looks upon `x` with joy" — P3p29's
      *"id omne etiam agere conabimur quod homines cum lætitia aspicere
      imaginamur"*. Two-place (the one who regards, the thing regarded): the
      text's *cum laetitia* is folded into the relation because the
      proposition contrasts it with `aversatur` (existing Pars II–III
      field), not with a neutral looking. Vocabulary, no constraint.
      Registry row ont3-aspicitCumLaetitia. -/
  aspicitCumLaetitia : Thing → Thing → Prop

  /-- `conatusAdAgendum k x` : "endeavour `k` is directed at doing `x`" —
      P3p29's *"Nos id omne etiam agere conabimur"*. Named apart from D2's
      unary `Agit x` ("x acts", `∃ e, CausaAdequata x e`): here the target
      thing `x` is the deed or content, which `Agit` has no slot for.
      Vocabulary, no constraint. Registry row ont3-conatusAdAgendum. -/
  conatusAdAgendum : Thing → Thing → Prop

  /-- `causaInternaAffectus x a` : "`x` is the internal cause of affect
      `a`" — P3p30's *"lætitia concomitante idea sui tanquam causa
      afficietur"* and its scholium's *"lætitia concomitante idea causæ
      internæ"*. Mirror of `causaExternaAffectus` (defs VI/VII) and carrying
      the same price: the text has an IDEA of the internal cause
      accompanying the affect; the register has no idea-of-a-cause and no
      accompaniment relation, so the idea side is NOT encoded and the step
      to glory/shame is `prop_330`'s bridges. Vocabulary, no constraint.
      Registry row ont3-causaInternaAffectus. -/
  causaInternaAffectus : Thing → Thing → Prop

  /-- `potitur x y` : "`x` possesses/enjoys `y`" — P3p32's *\"re aliqua qua unus
      solus potiri potest\"* / *\"ne ille illa re potiatur\"*, P3p35's *\"quo ipse
      eadem solus potiebatur\"*, P3p36's *\"potiri circumstantiis\"*.
      A two-place possession/enjoyment relation, **distinct from** `Amor` and
      `aspicitCumLaetitia` (affective attitudes, not possession) and from
      `Laetitia` (a unary affect predication): the text says one can *potiri
      re* without naming an affect, and no register statement ties `potitur`
      to any affect. No same-stem field exists. The *unus solus* exclusivity
      of P3p32 and the *vinculo amicitiae* of P3p35 are not encoded —
      disclosed at those rows and GAP-52. Vocabulary, no constraint.
      Registry row ont3-potitur. -/
  potitur : Thing → Thing → Prop

  /-- `invidet x y` : "`x` envies `y`" — P3p35's *\"illi alteri invidebit\"*
      (and the scholium's *\"cui invidetur\"*, 3p32n's *\"invideant\"*).
      **Distinct from `Odium`** (hatred of a thing): P3p35 itself distinguishes
      the hatred toward the loved object from the envy toward the rival
      (*\"... odio erga ipsam rem amatam afficietur et illi alteri invidebit\"*),
      and the scholium joins them only as *zelotypia*. No register statement
      ties `invidet` to `Odium` or `Tristitia`; no same-stem field exists.
      Vocabulary, no constraint. Registry row ont3-invidet. -/
  invidet : Thing → Thing → Prop

  /-- `conatusAdPotiendum k x c` : "endeavour `k` is directed at possessing
      `x` under circumstance `c`" — P3p36's *\"cupit eadem cum iisdem potiri
      circumstantiis ac cum primo ipsa delectatus est\"*. Three-place because
      the text's *cum iisdem circumstantiis* is part of the target; the single
      circumstance `c` is one representative of the plurality (disclosed at
      the row). **Reconciled with the same-stem field `potitur`**: `potitur x y`
      is the possession state, `conatusAdPotiendum k x c` is an endeavour
      whose target is that state under `c`; the two are anchored on the same
      Latin verb *potiri* but are **related by nothing in the register** (no
      definition, no bridge — the `conatusAdImaginandum`/`imaginatur`
      precedent). It is also a separate conatus target from the sibling
      `conatusAd-*` fields (`conatusAdPromovendum`, `conatusAdAmovendum`,
      `conatusAdAgendum`, `conatusAdRecordandum`, `conatusAdAffirmandum`/
      `Negandum`): related by nothing to any of them. Vocabulary, no constraint. Registry row
      ont3-conatusAdPotiendum. -/
  conatusAdPotiendum : Thing → Thing → Thing → Prop

  /-- `eiusdemClassis y x` : "`y` is of the same class or nation as `x`" —
      P3p46's *"ejusdem classis vel nationis"* / *"sub nomine universali
      classis vel nationis tanquam causa"* / *"omnes ejusdem classis vel
      nationis"*. **Reconciled with `similis`**: P3p16/P3p27 similarity is a
      felt likeness of nature or affect; P3p46's class/nation is the generic
      universal *name* under which a cause is imagined, and the text uses it
      without any resemblance claim — no register statement ties the two.
      Distinct from `inEodemIndividuo` (same individual) and no same-stem
      field exists. Direction second-argument-is-the-class-member:
      `eiusdemClassis y x` reads "`y` is of `x`'s class/nation". Vocabulary,
      no constraint. Registry row ont3-eiusdemClassis. -/
  eiusdemClassis : Thing → Thing → Prop

  /-- `ponitPotentiam x m` : "`x` posits (affirms) mind `m`'s power of
      acting" — P3p54's *"Mens ea tantum imaginari conatur quæ ipsius agendi
      potentiam ponunt"* and its demonstratio's *"quod ipsius agendi
      potentiam affirmat sive ponit"*, with P3p55's *"quæ ipsius agendi
      potentiam ponit"*.

      **Reconciled (L4).** Same verb stem as `ponitExistentiam` (P3p19's
      *"quæ rei existentiam ponunt"*: an image's relation to a thing's
      EXISTENCE, not to a power), and same noun stem as `exprimitPotentiam`
      (unary: a thing expresses God's power), `augetPotentiam` /
      `minuitPotentiam` (an affection increases/diminishes a BODY's power,
      D3). All four are **distinct**: no register statement ties any of them
      to this field; no same-stem field for *potentiam ponere* existed.
      Two-place with the imagined content first (`ponitPotentiam x m` reads
      "`x` posits `m`'s power of acting"), the direction of P3p54's *quæ …
      ipsius agendi potentiam ponunt*. The *affirmare* of the demonstratio is
      folded into *ponere* by the text's own *affirmat sive ponit* (the
      `oriturEx` sive-precedent). **Reconciled (L4) with the other
      *affirmare* vocabulary it folds**: `conatusAdAffirmandum k x`
      (P3p25's *"affirmare conamur"*, a two-place endeavour-target
      relation) and Pars II's `Affirmatio` / `Negatio` (2p49's unary
      vocabulary of modes of thinking) share the *affirmare* stem with
      the demonstratio's *affirmat*, but this field is *potentiam ponere*
      — distinct from all three and related to none of them by any
      register statement (no definition, no bridge); the *affirmat* is
      read through *ponere* only, as the text's *sive* says. Vocabulary,
      no constraint. Registry row ont3-ponitPotentiam. -/
  ponitPotentiam : Thing → Thing → Prop

  /- ## Affect definitions V–XXIV — the *affectuum definitiones* vocabulary
      (rows `ont3-*`; reconciliation per the standing lesson L4, Latin anchor
      in every doc comment). The definitions themselves are at the end of the
      file; these are the primitives the register did not already have.
      `Amor` and `Odium` (VI/VII) and `Laetitia` / `Tristitia` (II/III) exist
      above and are NOT duplicated. -/

  /-- `imaginatioParumTangens x` : "`x` is an imagination of a thing that
      touches the mind so little that the mind, from the thing's presence, is
      more moved to imagine what is not in it than what is in it" — affect
      definition V's core (*"Contemptus est rei alicujus imaginatio quæ mentem
      adeo parum tangit ut ipsa mens ex rei præsentia magis moveatur ad ea
      imaginandum quæ in ipsa re non sunt quam quæ in ipsa sunt"*; Elwes: "the
      conception of anything which touches the mind so little").

      **Reconciled (L4) with `imaginatioDefixa`** (affect def. IV, `Admiratio`):
      both are predicates of an imagination, but the text sets wonder and
      contempt opposed (3p52s *"Admirationi opponitur contemptus"*), and no
      register statement ties the two fields; no same-stem field existed.
      **Disclosed, not encoded**: the comparison *magis … quam* and the
      *in ipsa re non sunt / in ipsa sunt* contrast are carried by the name
      (no degree or content-of-imagination relation at this layer, GAP-46).
      Vocabulary, no constraint. Registry row ont3-imaginatioParumTangens. -/
  imaginatioParumTangens : Thing → Prop

  /-- `imaginaturInesse m q x` : "mind `m` imagines quality `q` to be in thing
      `x`" — affect definition XI's clause (*"aliquid quod contemnimus in re
      quam odimus inesse imaginamur"*).

      **Reconciled (L4)**: distinct from `imaginatur m x` (two-place: `m`
      imagines image `x`) and from `imaginaturAlterumAffectum m x a` (`m`
      imagines `x` affected by affect `a`); the *inesse* (to be in) construction
      has no three-place field, and no register statement ties the three.
      Vocabulary, no constraint. Registry row ont3-imaginaturInesse. -/
  imaginaturInesse : Thing → Thing → Thing → Prop

  /-- `inconstans a` : "affect `a` is inconstant" — affect definitions XII and
      XIII (*"Spes est inconstans lætitia orta ex idea rei futuræ vel
      præteritæ de cujus eventu aliquatenus dubitamus"*, *"Metus est inconstans
      tristitia …"*).

      **Reconciled (L4)**: no same-stem field existed; distinct from the
      transition and power-change primitives (an affect's constancy is not its
      direction or degree). **Not derived**: the EXPLICATIO's *"non dari spem
      sine metu neque metum sine spe"* is not a consequence of this predicate
      — nothing in the register ties an `inconstans` joy to an `inconstans`
      sadness. Vocabulary, no constraint. Registry row ont3-inconstans. -/
  inconstans : Thing → Prop

  /-- `dubitatDeEventu m x` : "mind `m` doubts the outcome (*eventus*) of `x`"
      — affect definitions XII and XIII (*"de cujus eventu aliquatenus
      dubitamus"*).

      **Disclosed**: the degree hedge *aliquatenus* is carried by the name —
      no degree/measure vocabulary exists at this layer (GAP-46 / GAP-47
      families). **Reconciled (L4) with `causaDubitandiSublata`**: distinct
      fields, no register statement ties them; the XIV/XV EXPLICATIO itself
      distinguishes *de re non dubitare* from *certitudinem habere* (*"Aliud
      enim esse ostendimus … de re non dubitare, aliud rei certitudinem
      habere"*). No same-stem field existed. Vocabulary, no constraint.
      Registry row ont3-dubitatDeEventu. -/
  dubitatDeEventu : Thing → Thing → Prop

  /-- `causaDubitandiSublata m x` : "the cause of mind `m`'s doubting the
      outcome of `x` has been removed" — affect definitions XIV and XV (*"de
      qua dubitandi causa sublata est"*).

      **Reconciled (L4) with `dubitatDeEventu`**: distinct fields, related by
      nothing in the register (the XV EXPLICATIO's own *"aliud … de re non
      dubitare, aliud rei certitudinem habere"* is why the two are not one
      predicative negation); no same-stem field existed. Vocabulary, no
      constraint. Registry row ont3-causaDubitandiSublata. -/
  causaDubitandiSublata : Thing → Thing → Prop

  /-- `imagoReiPraeteritae i` : "image `i` is an image of a past thing" —
      affect definitions XVI and XVII (*"concomitante idea rei præteritæ"*),
      anchored on P3p18's *"imago rei præteritæ aut futuræ"*. **Anchor
      mapping**: the Latin says *idea rei præteritæ*; *idea* is read as image
      per P3p18 (*"imago rei præteritæ aut futuræ"*, 2p44s). The anchor is
      for the clause, not for the field name.

      **Reconciled (L4) with `junctaImaginiTemporis` and `imagoRei`**:
      `junctaImaginiTemporis i` (P3p18) holds past-or-future as ONE
      unanalysed junction (its doc), so it cannot state XVI/XVII's
      *præteritæ*; `imagoRei i x` is the image-to-thing arrow. This field is
      the past-specific image predicate those two definitions need; no
      register statement ties it to either; no same-stem field existed.
      Vocabulary, no constraint. Registry row ont3-imagoReiPraeteritae. -/
  imagoReiPraeteritae : Thing → Prop

  /-- `praeterSpemEvenit x` : "`x` turns out beyond hope" (*præter spem
      evenit*) — affect definitions XVI and XVII (*"lætitia / tristitia
      concomitante idea rei præteritæ quæ præter spem evenit"*).

      **Reconciled (L4)**: distinct from `evenit e y` (XVIII: an evil befalls
      another — a different valency and construction), from the affect
      definition `Spes` (whose *spem* is only the stem), and from
      `imaginatur` / `affectusExImagine`; no register statement ties any of
      them; no same-stem field existed. Vocabulary, no constraint. Registry
      row ont3-praeterSpemEvenit. -/
  praeterSpemEvenit : Thing → Prop

  /-- `Malum e` : "`e` is an evil (*malum*)" — affect definition XVIII
      (*"idea mali quod alteri quem nobis similem esse imaginamur, evenit"*),
      and the *malo* of XXIII/XXIV (*"ex alterius malo"*).

      **Reconciled (L4)**: the Pars I–II register has no good/evil predicate
      (checked), so no same-stem field existed; distinct from `destruit` and
      from the affect predicates (an evil is not itself an affect).
      Vocabulary, no constraint. Registry row ont3-Malum. -/
  Malum : Thing → Prop

  /-- `evenit e y` : "evil `e` befalls `y`" — affect definition XVIII (*"mali
      … quod alteri quem nobis similem esse imaginamur, evenit"*, the dative
      *alteri* is the second argument).

      **Reconciled (L4)**: distinct from `oriturEx k i` (P3p3's dependence
      relation: arises from, not happens to) and from `praeterSpemEvenit`
      (XVI/XVII, same verb, different valency); no register statement ties
      them; no same-stem field existed. Vocabulary, no constraint. Registry
      row ont3-evenit. -/
  evenit : Thing → Thing → Prop

  /-- `benefecit x y` : "`x` has done good (*beneficium*) to `y`" — affect
      definition XIX (*"amor erga aliquem qui alteri benefecit"*); the stem of
      P3p42's *"beneficium contulit"* and P3p43's *beneficium*.

      **Reconciled (L4)**: distinct from `malefecit x y` (XX), from `destruit
      e x` (destruction), and from `augetPotentiam f c` (an affection's power
      increase, not a person's deed); no register statement ties them; no
      same-stem field existed (P3p42's *beneficium* was priced in the
      `hcontristatur` bridge, GAP-52, precisely because the register had no
      benefit field). Vocabulary, no constraint. Registry row
      ont3-benefecit. -/
  benefecit : Thing → Thing → Prop

  /-- `malefecit x y` : "`x` has done evil to `y`" — affect definition XX
      (*"odium erga aliquem qui alteri malefecit"*).

      **Reconciled (L4)**: distinct from `benefecit x y` (XIX), `destruit e x`
      and `minuitPotentiam f c`; no register statement ties them (the *contra*
      of the two deeds is the text's, not the register's); no same-stem field
      existed. Vocabulary, no constraint. Registry row ont3-malefecit. -/
  malefecit : Thing → Thing → Prop

  /-- `plusJustoSentit m x` : "mind `m` thinks too highly of `x`" (*de aliquo
      plus justo sentire*) — affect definition XXI (*"Existimatio est de
      aliquo præ amore plus justo sentire"*); also XXVIII's *superbia* (*"de se
      præ amore sui plus justo sentire"*).

      **Reconciled (L4)**: distinct from `minusJustoSentit m x` (XXII) — the
      text contrasts the two and no register statement ties them — and from
      `Existimatio` (the affect definition built on it); no same-stem field
      existed. Vocabulary, no constraint. Registry row ont3-plusJustoSentit. -/
  plusJustoSentit : Thing → Thing → Prop

  /-- `minusJustoSentit m x` : "mind `m` thinks too meanly of `x`" (*de aliquo
      minus justo sentire*) — affect definition XXII (*"Despectus est de
      aliquo præ odio minus justo sentire"*); also XXIX's *abjectio* (*"de se
      præ tristitia minus justo sentire"*).

      **Reconciled (L4)**: distinct from `plusJustoSentit m x` (XXI) and from
      `Despectus` (the affect definition built on it); no register statement
      ties them; no same-stem field existed. Vocabulary, no constraint.
      Registry row ont3-minusJustoSentit. -/
  minusJustoSentit : Thing → Thing → Prop

  /-- `contristaturExAlteriusFelicitate m x` : "mind `m` is saddened by another
      `x`'s good fortune (*felicitas*)" — affect definition XXIII (*"odium
      quatenus hominem ita afficit ut ex alterius felicitate contristetur"*).

      **Reconciled (L4)**: distinct from `Tristitia a` (the unary affect
      predicate), from the other three reaction fields
      (`gaudetExAlteriusMalo`, `gaudetExAlteriusBono`,
      `contristaturExAlteriusMalo`), and from the P3p35 field `invidet m x`;
      no register statement ties any of them; no same-stem field existed.
      Vocabulary, no constraint. Registry row
      ont3-contristaturExAlteriusFelicitate. -/
  contristaturExAlteriusFelicitate : Thing → Thing → Prop

  /-- `gaudetExAlteriusMalo m x` : "mind `m` rejoices at another `x`'s evil" —
      affect definition XXIII (*"et contra ut ex alterius malo gaudeat"*).

      **Reconciled (L4)**: distinct from `Laetitia a`, from the other reaction
      fields and from `invidet m x`; no register statement ties them; no
      same-stem field existed. Vocabulary, no constraint. Registry row
      ont3-gaudetExAlteriusMalo. -/
  gaudetExAlteriusMalo : Thing → Thing → Prop

  /-- `gaudetExAlteriusBono m x` : "mind `m` rejoices at another `x`'s good" —
      affect definition XXIV (*"amor quatenus hominem ita afficit ut ex bono
      alterius gaudeat"*).

      **Reconciled (L4)**: distinct from `Laetitia a`, from the other reaction
      fields and from `Amor m x`; no register statement ties them; no
      same-stem field existed. Vocabulary, no constraint. Registry row
      ont3-gaudetExAlteriusBono. -/
  gaudetExAlteriusBono : Thing → Thing → Prop

  /-- `contristaturExAlteriusMalo m x` : "mind `m` is saddened by another `x`'s
      evil" — affect definition XXIV (*"et contra ut ex alterius malo
      contristetur"*).

      **Reconciled (L4)**: distinct from `Tristitia a`, from the other reaction
      fields and from `Amor m x`; no register statement ties them; no
      same-stem field existed. Vocabulary, no constraint. Registry row
      ont3-contristaturExAlteriusMalo. -/
  contristaturExAlteriusMalo : Thing → Thing → Prop

open EthicaWorld Pars2World Pars3World

variable {Thing : Type u} [Pars3World Thing]

/-! ## The conatus pair — P3p8's *"nullum … sed"* read as a definition -/

/-- `tempusIndefinitumInvolvit c` : "`c` involves indefinite time" — P3p8's
    *"Conatus … nullum tempus finitum sed indefinitum involvit"*. **By
    definition** `¬ tempusFinitumInvolvit c`: the text pairs the two
    members in this very proposition, so the equation is the statement's
    own (the `Volitio` "sive" and `Realitas`/`Perfectio` sive precedents —
    free, not priced). What remains priced is that the conatus is on the
    indefinite side at all: `prop_38_conatusTempusIndefinitum` derives
    that from P3p4, and the *how* (finite time ⇒ destruction from the
    thing's own power alone) travels as a §5 hypothesis (GAP-46). -/
def tempusIndefinitumInvolvit (c : Thing) : Prop :=
  ¬ tempusFinitumInvolvit c

/-! ## Pars III, Definitiones I–III — the opening definitions -/

/-- **Pars III, Definition II (left half) — we act.** *"Nos tum agere
    dico cum aliquid in nobis aut extra nos fit cujus adæquata sumus
    causa"* (Elwes: "I say that we act when anything takes place,
    either within us or externally to us, whereof we are the adequate
    cause").

    `Agit x` is *by definition* "there is something of which `x` is the
    adequate cause" — the definition's own existential shape. The
    in-us/extra-nos scope distinction is not encoded (no
    inside/outside-the-thing relation at this layer); the existential
    over both ranges is the definitional core. Registry row 3d2. -/
def Agit (x : Thing) : Prop :=
  ∃ e : Thing, CausaAdequata x e

/-- **Pars III, Definition II (right half) — we are passive.** *"At
    contra nos pati dico cum in nobis aliquid fit vel ex nostra natura
    aliquid sequitur cujus nos non nisi partialis sumus causa"* (Elwes:
    "I say that we are passive as regards something when that something
    takes place within us … we being only the partial cause").

    `Patitur x` is *by definition* "there is something of which `x` is
    the inadequate (partial) cause" — D2's *non nisi partialis* is
    `CausaInadaequata`'s content. Registry row 3d2. -/
def Patitur (x : Thing) : Prop :=
  ∃ e : Thing, CausaInadaequata x e

/-- **Pars III, Definition III — *affectus* (the affect-proper).**
    *"Per affectum intelligo corporis affectiones quibus ipsius corporis
    agendi potentia augetur vel minuitur, juvatur vel coercetur et simul
    harum affectionum ideas"* (Elwes: "By emotion I mean the
    modifications of the body, whereby the active power of the said body
    is increased or diminished, aided or constrained, and also the ideas
    of such modifications").

    `AffectusCorporis x c` : `x` is an affect of body `c` — the Pars II
    `Affectus` predicate (the register's "is an affect" vocabulary, its
    D3-anchor on A3'') conjoined with the affection-of-`c` relation and
    the power-change disjunction. **Not encoded**: the *et simul harum
    affectionum ideas* clause — the affect's idea-side is precisely the
    "affect as confused idea" question the affect-vocabulary note
    (`docs/pars3-affect-note.md`) defers, since tying an affect to its
    idea is GAP-34's involvement family and would beg Part III's general
    definition; disclosed at GAP-45. Registry row 3d3. -/
def AffectusCorporis (x c : Thing) : Prop :=
  Affectus x ∧ affectioCorporis x c ∧ (augetPotentiam x c ∨ minuitPotentiam x c)

/-- **Pars III, Definition III, EXPLICATIO — an action.** *"Si itaque
    alicujus harum affectionum adæquata possimus esse causa, tum per
    affectum actionem intelligo"* (Elwes: "If we can be the adequate
    cause of any of these modifications, I then call the emotion an
    activity").

    `Actio m x` : `x` is an action of `m` — an affect of which `m` is
    the adequate cause. Relative to the subject `m` because D3's
    EXPLICATIO is (*poss**imus** esse causa*): the same affection is an
    action for the one who is its adequate cause and a passion for the
    one who is only a partial cause, so the definition cannot be unary.

    Fixity note: this conj joins `Affectus x`, NOT `AffectusCorporis x c`
    — D3's *"harum affectionum"* is a body-affection conjunct
    (`affectioCorporis x c` plus a power change of that body), and
    carrying it here would put a free body-argument in the action's
    subject slot. The body-side conjunct is deferred exactly as D3's
    idea-side conjunct is (the `AffectusCorporis` precedent): the
    two-place `Actio`/`Passio` keep the text's *poss**imus*** relativity
    and leave the affection-of-which-body question to the consumer.
    Registry row 3d3. -/
def Actio (m x : Thing) : Prop :=
  Affectus x ∧ CausaAdequata m x

/-- **Pars III, Definition III, EXPLICATIO — a passion.** *"alias
    passionem"* (Elwes: "otherwise I call it a passion, or state wherein
    the mind is passive"). `Passio m x` : `x` is a passion of `m` — an
    affect of which `m` is only the partial (inadequate) cause. Same
    affect conjunct as `Actio` (`Affectus x`, not `AffectusCorporis x c`
    — the body-side conjunct is deferred; see its note on `Actio`).
    Registry row 3d3. -/
def Passio (m x : Thing) : Prop :=
  Affectus x ∧ CausaInadaequata m x

/-! ## Pars III, affect definitions I–IV (*affectuum definitiones*) -/

/-- **Pars III, affect definition I — *Cupiditas* (desire).**
    *"Cupiditas est ipsa hominis essentia quatenus ex data quacunque
    ejus affectione determinata concipitur ad aliquid agendum"* (Elwes:
    "*Desire* is the actual essence of man, in so far as it is
    conceived, as determined to a particular activity by some given
    modification of itself").

    `Cupiditas x` : `x` is some man's essence as determined to act —
    the text's *ipsa hominis essentia quatenus … determinata*. The
    D1-EXPLICATIO's *"cupiditatis nomine intelligo hominis quoscunque
    conatus, impetus, appetitus et volitiones"* is why the definition is
    one-place over the essence-so-determined rather than a relation to a
    particular appetite: the name covers all of them.

    Name-only essence tie: `essentiaDeterminataAdAgendum x h` does NOT
    assert that `x` is `h`'s essence — the essence-identity is carried by
    the primitive's name and its exact text anchor, and the *"ex data
    quacunque affectione"* clause lives in the name too (there is no
    affection argument, per the field's doc). Nothing in the register
    relates `x` to `h`'s essence beyond the name. Registry row 3ad1. -/
def Cupiditas (x : Thing) : Prop :=
  ∃ h : Thing, Homo h ∧ essentiaDeterminataAdAgendum x h

/-- **Pars III, affect definition II — *Lætitia* (pleasure).**
    *"Lætitia est hominis transitio a minore ad majorem perfectionem"*
    (Elwes: "*Pleasure* is the transition of a man from a less to a
    greater perfection"). Thin over the primitive of the same reading —
    the GAP-9 `Free`/`freelyExistent` precedent: the definition's one
    substantive word (*transitio*, argued for in the EXPLICATIO) is
    carried by the primitive, and no further clause is added. Registry
    row 3ad2. -/
def Laetitia (x : Thing) : Prop :=
  transitioAdMajoremPerfectionem x

/-- **Pars III, affect definition III — *Tristitia* (pain).**
    *"Tristitia est hominis transitio a majore ad minorem
    perfectionem"* (Elwes: "*Pain* is the transition of a man from a
    greater to a less perfection"). Same thin-alias note as `Laetitia`;
    the two are separate primitives so that the EXPLICATIO's
    contrariety argument is not assumed. Registry row 3ad3. -/
def Tristitia (x : Thing) : Prop :=
  transitioAdMinoremPerfectionem x

/-- **Pars III, affect definition IV — *Admiratio* (wonder).**
    *"Admiratio est rei alicujus imaginatio in qua mens defixa propterea
    manet quia hæc singularis imaginatio nullam cum reliquis habet
    connexionem"* (Elwes: "*Wonder* is the conception (*imaginatio*) of
    anything, wherein the mind comes to a stand, because the particular
    concept in question has no connection with other concepts").

    Thin over `imaginatioDefixa`; the *quia*-clause (the lack of
    connexion) is not encoded — disclosed on the field. Spinoza's own
    EXPLICATIO denies wonder the status of an affect proper (*"ego
    admirationem inter affectus non numero"*), which is why this
    definition is registered as an affect definition of the text while
    `Admiratio` carries no `Affectus` conjunct: the register follows the
    text's own demotion. Registry row 3ad4. -/
def Admiratio (x : Thing) : Prop :=
  imaginatioDefixa x

/-! ## Pars III, affect definitions V–XXIV (*affectuum definitiones*)

  VI *Amor* and VII *Odium* are not redefined: the words are the primitives
  `Amor` / `Odium` above (positional disclosure on those fields); rows 3ad6 /
  3ad7 point at them. The remaining definitions are `def`s over the existing
  vocabulary where it suffices and over the new unconstrained fields added to
  `Pars3World` above where the text's own words had no field (reconciled per
  L4 in each field's doc; Latin anchor in each def's doc). -/

/-- **Pars III, affect definition V — *Contemptus* (contempt).**
    *"Contemptus est rei alicujus imaginatio quæ mentem adeo parum tangit ut
    ipsa mens ex rei præsentia magis moveatur ad ea imaginandum quæ in ipsa re
    non sunt quam quæ in ipsa sunt"* (Elwes: "''Contempt'' is the conception of
    anything which touches the mind so little, that its presence leads the
    mind to imagine those qualities which are not in it rather than such as
    are in it").

    `Contemptus x` := `imaginatioParumTangens x` — thin alias over the
    primitive of the same reading (the `Admiratio` precedent, 3ad4). The
    *imaginatio* genus and the *mentem adeo parum tangit* differentia are
    carried by the field's name and doc; the comparison *magis … quam* and the
    *in ipsa re non sunt / in ipsa sunt* contrast are not separately encoded
    (disclosed at the field). The text's own passing-over of *veneratio* and
    *dedignatio* (*"Definitiones venerationis et dedignationis missas hic
    facio"*) is recorded, not a row. Registry row 3ad5. -/
def Contemptus (x : Thing) : Prop :=
  imaginatioParumTangens x

/-- **Pars III, affect definition VIII — *Propensio* (inclination).**
    *"Propensio est lætitia concomitante idea alicujus rei quæ per accidens
    causa est lætitiæ"* (Elwes: "''Inclination'' is pleasure, accompanied by
    the idea of something which is accidentally a cause of pleasure").

    `Propensio a` := `Laetitia a ∧ ∃ y : Thing, causaPerAccidens y a` — the
    genus (*lætitia*) is the register's joy predicate and the differentia's
    *alicujus rei quæ per accidens causa est lætitiæ* is P3p15's
    `causaPerAccidens y a` with the thing existential. **NOT encoded**: the
    *concomitante idea* clause — no accompaniment / idea-of-a-cause relation
    exists at this layer (the same price paid at `causaExternaAffectus` for
    VI/VII and disclosed there). Registry row 3ad8. -/
def Propensio (a : Thing) : Prop :=
  Laetitia a ∧ ∃ y : Thing, causaPerAccidens y a

/-- **Pars III, affect definition IX — *Aversio* (aversion).**
    *"Aversio est tristitia concomitante idea alicujus rei quæ per accidens
    causa est tristitiæ"* (Elwes: "''Aversion'' is pain, accompanied by the
    idea of something which is accidentally the cause of pain").

    `Aversio a` := `Tristitia a ∧ ∃ y : Thing, causaPerAccidens y a` — same
    shape as `Propensio` with the sadness genus. **NOT encoded**: the
    *concomitante idea* clause. **Reconciled (L4) with `aversatur m x`**
    (Pars II–III field, row `ont-aversatur`, P3p13c's "the mind shrinks from
    `x`"): same stem, DIFFERENT vocabulary — `aversatur` is a mind-to-thing
    relation, `Aversio` is this affect definition over an affect-instance; no
    register statement ties them (no definition, no bridge). Registry row
    3ad9. -/
def Aversio (a : Thing) : Prop :=
  Tristitia a ∧ ∃ y : Thing, causaPerAccidens y a

/-- **Pars III, affect definition X — *Devotio* (devotion).**
    *"Devotio est amor erga eum quem admiramur"* (Elwes: "''Devotion'' is love
    towards one whom we admire").

    `Devotio m x` := `Amor m x ∧ Admiratio x` — a genus + differentia def over
    two existing fields: love (`Amor`, VI's field) toward the admired one
    (`Admiratio`, IV's def, itself `imaginatioDefixa`). Binary (lover, object)
    because `Amor` is. Disclosed: the Latin's *admiramus* (we admire) is the
    same mind as the lover, but `Admiratio` is the register's unary
    object-predicate. Registry row 3ad10. -/
def Devotio (m x : Thing) : Prop :=
  Amor m x ∧ Admiratio x

/-- **Pars III, affect definition XI — *Irrisio* (derision).**
    *"Irrisio est lætitia orta ex eo quod aliquid quod contemnimus in re quam
    odimus inesse imaginamur"* (Elwes: "''Derision'' is pleasure arising from
    our conceiving the presence of a quality, which we despise, in an object
    which we hate").

    `Irrisio a` := `Laetitia a ∧ ∃ (m x q : Thing), afficiturMente m a ∧
    Odium m x ∧ Contemptus q ∧ imaginaturInesse m q x` — the genus (*lætitia*)
    is the register's joy; the differentia is spelled out with the mind `m`
    whose joy `a` is (`afficiturMente`), the hated thing `x` (`Odium`, VII),
    the despised quality `q` (`Contemptus`, V) and the inesse-imagination
    (`imaginaturInesse`, XI's new field). *orta ex eo quod* is the existential
    conjunction.

    **Disclosed type shift**: `Contemptus q` uses Def. V's affect/imagination
    predicate (`Contemptus x` := `imaginatioParumTangens x`, where the
    argument is the contemptuous imagination, not a quality) for the Latin's
    *aliquid quod contemnimus* — the despised thing/quality `q` that is
    imagined to inhere in `x`. No separate "contemned/despicable" predicate
    exists; the type shift is named here rather than silently left in place.
    Registry row 3ad11. -/
def Irrisio (a : Thing) : Prop :=
  Laetitia a ∧ ∃ (m x q : Thing),
    afficiturMente m a ∧ Odium m x ∧ Contemptus q ∧ imaginaturInesse m q x

/-- **Pars III, affect definition XII — *Spes* (hope).**
    *"Spes est inconstans lætitia orta ex idea rei futuræ vel præteritæ de
    cujus eventu aliquatenus dubitamus"* (Elwes: "''Hope'' is an inconstant
    pleasure, arising from the idea of something past or future, whereof we to
    a certain extent doubt the issue").

    `Spes a` := `Laetitia a ∧ inconstans a ∧ ∃ (m x i : Thing),
    afficiturMente m a ∧ affectusExImagine m a i ∧ imagoRei i x ∧
    junctaImaginiTemporis i ∧ dubitatDeEventu m x`.

    Encoding notes. (i) The genus *inconstans lætitia* is `Laetitia a ∧
    inconstans a` (XII's own *inconstans*, new field). (ii) *orta ex idea rei
    futuræ vel præteritæ*: `affectusExImagine m a i` (the register's
    affect-from-image relation, 3p18) + `imagoRei i x` + `junctaImaginiTemporis
    i`; the last holds past-or-future as ONE junction (its doc), which is
    exactly the Latin's *futuræ vel præteritæ* here — the definition does not
    distinguish the two directions. (iii) *de cujus eventu aliquatenus
    dubitamus* is `dubitatDeEventu m x`; the degree *aliquatenus* is carried
    by the name. **Not abbreviation**: with `inconstans` and
    `dubitatDeEventu` unconstrained, the EXPLICATIO's *"non dari spem sine
    metu neque metum sine spe"* follows from nothing here. Registry row 3ad12.
    -/
def Spes (a : Thing) : Prop :=
  Laetitia a ∧ inconstans a ∧
    ∃ (m x i : Thing), afficiturMente m a ∧ affectusExImagine m a i ∧
      imagoRei i x ∧ junctaImaginiTemporis i ∧ dubitatDeEventu m x

/-- **Pars III, affect definition XIII — *Metus* (fear).**
    *"Metus est inconstans tristitia orta ex idea rei futuræ vel præteritæ de
    cujus eventu aliquatenus dubitamus"* (Elwes: "''Fear'' is an inconstant
    pain arising from the idea of something past or future, whereof we to a
    certain extent doubt the issue").

    `Metus a` := `Tristitia a ∧ inconstans a ∧ ∃ (m x i : Thing),
    afficiturMente m a ∧ affectusExImagine m a i ∧ imagoRei i x ∧
    junctaImaginiTemporis i ∧ dubitatDeEventu m x`. Same encoding notes as
    `Spes`, with the sadness genus; kept a separate def (not a sign) as
    `Laetitia`/`Tristitia` are kept separate primitives. Registry row 3ad13.
    -/
def Metus (a : Thing) : Prop :=
  Tristitia a ∧ inconstans a ∧
    ∃ (m x i : Thing), afficiturMente m a ∧ affectusExImagine m a i ∧
      imagoRei i x ∧ junctaImaginiTemporis i ∧ dubitatDeEventu m x

/-- **Pars III, affect definition XIV — *Securitas* (confidence).**
    *"Securitas est lætitia orta ex idea rei futuræ vel præteritæ de qua
    dubitandi causa sublata est"* (Elwes: "''Confidence'' is pleasure arising
    from the idea of something past or future, wherefrom all cause of doubt
    has been removed").

    `Securitas a` := `Laetitia a ∧ ∃ (m x i : Thing), afficiturMente m a ∧
    affectusExImagine m a i ∧ imagoRei i x ∧ junctaImaginiTemporis i ∧
    causaDubitandiSublata m x`. The year marks: the Latin does **not** say
    *inconstans* here (nor at XV) — no `inconstans` conjunct is added (L7).
    *dubitandi causa sublata est* is `causaDubitandiSublata m x` (new field;
    reconciled with `dubitatDeEventu` at the field). Registry row 3ad14. -/
def Securitas (a : Thing) : Prop :=
  Laetitia a ∧
    ∃ (m x i : Thing), afficiturMente m a ∧ affectusExImagine m a i ∧
      imagoRei i x ∧ junctaImaginiTemporis i ∧ causaDubitandiSublata m x

/-- **Pars III, affect definition XV — *Desperatio* (despair).**
    *"Desperatio est tristitia orta ex idea rei futuræ vel præteritæ de qua
    dubitandi causa sublata est"* (Elwes: "''Despair'' is pain arising from
    the idea of something past or future, wherefrom all cause of doubt has
    been removed").

    `Desperatio a` := `Tristitia a ∧ ∃ (m x i : Thing), afficiturMente m a ∧
    affectusExImagine m a i ∧ imagoRei i x ∧ junctaImaginiTemporis i ∧
    causaDubitandiSublata m x`. Same notes as `Securitas` with the sadness
    genus; no *inconstans* conjunct (L7). Registry row 3ad15. -/
def Desperatio (a : Thing) : Prop :=
  Tristitia a ∧
    ∃ (m x i : Thing), afficiturMente m a ∧ affectusExImagine m a i ∧
      imagoRei i x ∧ junctaImaginiTemporis i ∧ causaDubitandiSublata m x

/-- **Pars III, affect definition XVI — *Gaudium* (joy).**
    *"Gaudium est lætitia concomitante idea rei præteritæ quæ præter spem
    evenit"* (Elwes: "''Joy'' is pleasure accompanied by the idea of something
    past, which has had an issue beyond our hope").

    `Gaudium a` := `Laetitia a ∧ ∃ (m x i : Thing), afficiturMente m a ∧
    affectusExImagine m a i ∧ imagoRei i x ∧ imagoReiPraeteritae i ∧
    praeterSpemEvenit x`. The past-specific *rei præteritæ* is
    `imagoReiPraeteritae i` (new field; `junctaImaginiTemporis` cannot state
    *præteritæ*, disclosed at the field) and *præter spem evenit* is
    `praeterSpemEvenit x`. **Not derived**: the EXPLICATIO's *non dubitare* /
    *certitudinem habere* contrast is not encoded. Registry row 3ad16. -/
def Gaudium (a : Thing) : Prop :=
  Laetitia a ∧
    ∃ (m x i : Thing), afficiturMente m a ∧ affectusExImagine m a i ∧
      imagoRei i x ∧ imagoReiPraeteritae i ∧ praeterSpemEvenit x

/-- **Pars III, affect definition XVII — *Conscientiæ morsus* (remorse).**
    *"Conscientiæ morsus est tristitia concomitante idea rei præteritæ quæ
    præter spem evenit"* (Elwes: "''Disappointment'' is pain accompanied by
    the idea of something past, which has had an issue contrary to our
    hope").

    Elwes renders *conscientiæ morsus* "Disappointment"; the Latin's *morsus*
    is literally the bite/pang of conscience. `ConscientiaeMorsus a` :=
    `Tristitia a ∧ ∃ (m x i : Thing), afficiturMente m a ∧ affectusExImagine
    m a i ∧ imagoRei i x ∧ imagoReiPraeteritae i ∧ praeterSpemEvenit x`.
    Same encoding notes as `Gaudium` with the sadness genus. Registry row
    3ad17. -/
def ConscientiaeMorsus (a : Thing) : Prop :=
  Tristitia a ∧
    ∃ (m x i : Thing), afficiturMente m a ∧ affectusExImagine m a i ∧
      imagoRei i x ∧ imagoReiPraeteritae i ∧ praeterSpemEvenit x

/-- **Pars III, affect definition XVIII — *Commiseratio* (pity).**
    *"Commiseratio est tristitia concomitante idea mali quod alteri quem nobis
    similem esse imaginamur, evenit"* (Elwes: "''Pity'' is pain accompanied by
    the idea of evil, which has befallen someone else whom we conceive to be
    like ourselves").

    `Commiseratio a` := `Tristitia a ∧ ∃ (m y e : Thing), afficiturMente m a ∧
    imaginatur m y ∧ similis y m ∧ imaginatur m e ∧ Malum e ∧ evenit e y` —
    the other `y` is imagined (`imaginatur m y`), imagined like us
    (`similis y m`, P3p16's partial resemblance), and the evil `e` (`Malum e`)
    is imagined (`imaginatur m e`) and befalls `y` (`evenit e y`).

    **Disclosed encoding shifts.** (i) The Latin *quem nobis similem esse
    imaginamur* imagines the resemblance; the def **asserts** it as
    `similis y m` alongside `imaginatur m y` — the resemblance is asserted,
    not imagined. (ii) `imaginatur m y` and `imaginatur m e` use the
    two-place `imaginatur` field's slot for the imagined CONTENT (the person
    and the evil), contrary to that field's P3p19/P3p20 doc; the shift is
    disclosed at the field too. **NOT encoded**: the *alteri*'s non-identity
    with the pitying mind (no
    distinctness constraint is added); the EXPLICATIO's *commiseratio*
    (singular affect) vs *misericordia* (habit) distinction is recorded, and
    XXIV's def is a separate def with no register statement tying the two.
    Registry row 3ad18. -/
def Commiseratio (a : Thing) : Prop :=
  Tristitia a ∧
    ∃ (m y e : Thing), afficiturMente m a ∧ imaginatur m y ∧ similis y m ∧
      imaginatur m e ∧ Malum e ∧ evenit e y

/-- **Pars III, affect definition XIX — *Favor* (approval).**
    *"Favor est amor erga aliquem qui alteri benefecit"* (Elwes:
    "''Approval'' is love towards one who has done good to another").

    `Favor m x` := `Amor m x ∧ ∃ y : Thing, benefecit x y` — love toward `x`
    who did good to `y`. **Disclosed**: *alteri* (to another) is the
    existential witness `y`; no non-identity constraint is imposed (the
    register does not type "another"). `benefecit` is a new field (no benefit
    field existed; P3p42's *beneficium* had been priced in a §5 bridge).
    Registry row 3ad19. -/
def Favor (m x : Thing) : Prop :=
  Amor m x ∧ ∃ y : Thing, benefecit x y

/-- **Pars III, affect definition XX — *Indignatio* (indignation).**
    *"Indignatio est odium erga aliquem qui alteri malefecit"* (Elwes:
    "''Indignation'' is hatred towards one who has done evil to another").

    `Indignatio m x` := `Odium m x ∧ ∃ y : Thing, malefecit x y` — same shape
    as `Favor` with the hatred genus and `malefecit`. Disclosed: *alteri* is
    the existential witness, no non-identity constraint. Registry row 3ad20.
    -/
def Indignatio (m x : Thing) : Prop :=
  Odium m x ∧ ∃ y : Thing, malefecit x y

/-- **Pars III, affect definition XXI — *Existimatio* (partiality).**
    *"Existimatio est de aliquo præ amore plus justo sentire"* (Elwes:
    "''Partiality'' is thinking too highly of anyone because of the love we
    bear him").

    `Existimatio m x` := `Amor m x ∧ plusJustoSentit m x` — a genus +
    differentia def: love (`Amor`) and the *de aliquo … plus justo sentire*
    (new field). This is the EXPLICATIO's own alternative wording
    (*"sit amor quatenus hominem ita afficit ut de re amata plus justo
    sentiat"*). Registry row 3ad21. -/
def Existimatio (m x : Thing) : Prop :=
  Amor m x ∧ plusJustoSentit m x

/-- **Pars III, affect definition XXII — *Despectus* (disparagement).**
    *"Despectus est de aliquo præ odio minus justo sentire"* (Elwes:
    "''Disparagement'' is thinking too meanly of anyone because we hate him").

    `Despectus m x` := `Odium m x ∧ minusJustoSentit m x` — love's counterpart
    with hatred and *minus justo sentire* (new field). Registry row 3ad22. -/
def Despectus (m x : Thing) : Prop :=
  Odium m x ∧ minusJustoSentit m x

/-- **Pars III, affect definition XXIII — *Invidia* (envy).**
    *"Invidia est odium quatenus hominem ita afficit ut ex alterius felicitate
    contristetur et contra ut ex alterius malo gaudeat"* (Elwes: "''Envy'' is
    hatred, in so far as it induces a man to be pained by another's good
    fortune, and to rejoice in another's evil fortune").

    `Invidia m x` := `Odium m x ∧ contristaturExAlteriusFelicitate m x ∧
    gaudetExAlteriusMalo m x` — the genus *odium* is `Odium`, the differentia
    the two reaction fields; the *et contra* is the conjunction (L7).
    **Reconciled (L4) with `invidet m x`** (P3p35's field, row `ont3-invidet`):
    same stem, DIFFERENT vocabulary — `invidet` is the primitive "m envies x"
    consumed by P3p35, `Invidia` is this affect definition; no register
    statement ties them (no definition, no bridge). XXIV's *misericordia* is
    said by XXIII's EXPLICATIO to be opposed to envy; no register statement
    ties the defs. Registry row 3ad23. -/
def Invidia (m x : Thing) : Prop :=
  Odium m x ∧ contristaturExAlteriusFelicitate m x ∧ gaudetExAlteriusMalo m x

/-- **Pars III, affect definition XXIV — *Misericordia* (sympathy).**
    *"Misericordia est amor quatenus hominem ita afficit ut ex bono alterius
    gaudeat et contra ut ex alterius malo contristetur"* (Elwes:
    "''Sympathy'' (''misericordia'') is love, in so far as it induces a man to
    feel pleasure at another's good fortune, and pain at another's evil
    fortune").

    `Misericordia m x` := `Amor m x ∧ gaudetExAlteriusBono m x ∧
    contristaturExAlteriusMalo m x` — the genus *amor* is `Amor`, the
    differentia the two reaction fields; the *et contra* is the conjunction
    (L7). **Reconciled (L4)**: a separate def from XVIII's `Commiseratio`
    (whose EXPLICATIO says *commiseratio* is the singular affect,
    *misericordia* its habit) — no register statement ties the two; distinct
    from the four reaction fields and from `Amor`. Registry row 3ad24. -/
def Misericordia (m x : Thing) : Prop :=
  Amor m x ∧ gaudetExAlteriusBono m x ∧ contristaturExAlteriusMalo m x

end Ethica.Pars3
