/-
  Spinoza, *Ethica Ordine Geometrico Demonstrata*
  Pars III — De origine et natura affectuum
  Definitiones (the opening D1–D3, D3's action/passion note, and the
  affect definitions I–IV: Cupiditas, Lætitia, Tristitia, Admiratio)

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
    setting all eleven fields to `False` — nothing here can make the
    register inconsistent, and no model migration is needed (the
    Pars II models instantiate `Pars2World`, which is unchanged). -/
class Pars3World (Thing : Type u) extends Pars2World Thing where
  /-- `CausaAdequata c e` : "`c` is the adequate cause of `e`" — Pars
      III Definition I's primary term (*"Causam adæquatam appello eam
      cujus effectus potest clare et distincte per eandem percipi"*;
      Elwes: "By an adequate cause, I mean a cause through which its
      effect can be clearly and distinctly perceived"). Held as a
      primitive, not a def over a clarity predicate: the register has
      no "clearly and distinctly perceived through" relation (Pars II's
      `percipitur` is unary and carries A4''s *sentimus*, not D1's
      through-cause clarity), so D1's content is carried by the
      relation's name and reading — disclosed at GAP-45. Vocabulary,
      no constraint. Registry row ont3-CausaAdequata. -/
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

open EthicaWorld Pars2World Pars3World

variable {Thing : Type u} [Pars3World Thing]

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
    Registry row 3d3. -/
def Actio (m x : Thing) : Prop :=
  Affectus x ∧ CausaAdequata m x

/-- **Pars III, Definition III, EXPLICATIO — a passion.** *"alias
    passionem"* (Elwes: "otherwise I call it a passion, or state wherein
    the mind is passive"). `Passio m x` : `x` is a passion of `m` — an
    affect of which `m` is only the partial (inadequate) cause. Registry
    row 3d3. -/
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
    particular appetite: the name covers all of them. Registry row 3ad1. -/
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

end Ethica.Pars3
