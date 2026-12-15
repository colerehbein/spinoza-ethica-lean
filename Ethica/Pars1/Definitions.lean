/-
  Spinoza, *Ethica Ordine Geometrico Demonstrata*
  Pars I — De Deo
  Definitiones (Definitions)

  Public-domain sources used throughout this project:
    Latin   : The Latin Library (cltk/lat_text_latin_library, public domain)
    English : Elwes 1883 translation (en.wikisource, public domain)

  The Curley 1985 translation is consulted for interpretive cross-check
  but never copied — references only by section and footnote when
  diverging from Elwes is significant.

  -- Methodological note ----------------------------------------------
  Spinoza's geometric form fixes the *form* of demonstration; it does
  not by itself fix the *underlying logic*. Several formalisations are
  possible:
    (a) classical first-order with primitive predicates Substance/
        Attribute/Mode/etc. and explicit existence claims;
    (b) categorical / topos-theoretic, treating the universe of
        existents as objects in a closed monoidal category;
    (c) modal S5 with `□` for "necessary by virtue of essence" and
        explicit possible-world semantics for *causa sui* etc.

  We adopt (a) as the *base layer*: it is the most legible to readers
  trained in modern analytic philosophy and is what Curley, Garrett,
  and Della Rocca implicitly assume in their commentaries. The modal
  reformulation is implemented as the sibling file `ModalForm.lean`
  (the demote experiments of the irreducibility paper run on it); the
  categorical reformulation (`CategoryForm.lean`) is planned but not
  yet implemented — see `docs/coverage.md` for current status.
-/

namespace Ethica.Pars1

universe u

/-- The universe of `things` (`res`) over which Pars I quantifies.

    Spinoza's "id" / "ea res" / "quod" all refer to elements of this
    universe. We keep it as a `Type u` parameter to avoid baking in any
    cardinality assumption ("there is exactly one substance" is to be
    *proved* (Prop. XIV), not assumed). -/
class EthicaWorld (Thing : Type u) where
  /-- "in se est" : in itself.
      A thing is `inItself` iff it depends on no other thing for its
      conception. The two clauses of Def. III ("in se est" + "per se
      concipitur") are merged here because Spinoza uses them as a
      conjunction throughout the Demonstrationes; we recover the
      separation in `inItself_iff_perSeConceived` below. -/
  inItself : Thing → Prop

  /-- "per se concipitur" : conceived through itself.
      Defn-3 right conjunct, separated for tactic use. -/
  perSeConceived : Thing → Prop

  /-- "involvit existentiam" : involves existence.
      Used in Def. I and recurring in Props. VII, XI. -/
  involvesExistence : Thing → Prop

  /-- "natura non potest concipi nisi existens" : nature cannot be
      conceived except as existent. Def. I right conjunct. -/
  natureRequiresExistence : Thing → Prop

  /-- "in alio est" : exists in another. Def. V left conjunct. -/
  inAnother : Thing → Prop

  /-- "per quod etiam concipitur" : conceived through another.
      Def. V right conjunct. -/
  conceivedThroughAnother : Thing → Prop

  /-- "limitatur" : is limited (by another, of the same kind).
      Def. II — the relation `limitedBy x y` reads "x is limited by y". -/
  limitedBy : Thing → Thing → Prop

  /-- The intellect's apprehension that `a` constitutes the essence of
      `s`. Def. IV: "id quod intellectus de substantia percipit
      tanquam ejusdem essentiam constituens". -/
  intellectPerceivesAsEssence : Thing → Thing → Prop

  /-- "absolute infinitum" : absolutely infinite, in the sense of
      Def. VI ("infinitum simpliciter"). Distinguished from "infinitum
      in suo genere". -/
  absolutelyInfinite : Thing → Prop

  /-- "expressing reality" / "exprimens essentiam aeternam et
      infinitam". Used in Def. VI explanation.

      **Unary, and kept so — see the reconciliation note on `exprimit`
      below**: this predicate abbreviates *"expresses the eternal and
      infinite essence [of God]"* with the OBJECT SLOT DROPPED. Def. VI's
      own words are *"quorum unumquodque aeternam et infinitam essentiam
      exprimit"* — the object is *essentia*, not *Deus*, and the register
      has no term for God's essence as distinct from God. Defining
      `expressesEternalEssence a` as `exprimit a <god>` is therefore not
      available (no `god` in scope at this layer without an existence
      premise, and the object is the wrong one), and defining it as
      `∀ g, IsGod g → Attribute a g` would make P32's `exprimens` step true
      by abbreviation. Registry row `ont-expressesEternalEssence`. -/
  expressesEternalEssence : Thing → Prop

  /-- `exprimit x y` : "`x` expresses `y`" — the RELATION the Part I
      demonstrations actually use, as against the unary abbreviation
      above.

      **1p25c** (verbatim, `texts/ethica1_la.txt`): *"Res particulares
      nihil sunt nisi Dei attributorum affectiones sive modi quibus Dei
      attributa certo et determinato modo exprimuntur."*

      **P3p6, step 2** (verbatim, `texts/ethica3_la.txt`): *"res quæ Dei
      potentiam qua Deus est et agit, certo et determinato modo
      exprimunt"*.

      **Argument order — a SEMANTIC choice, not the surface order.** P3p6
      is the active voice (*res … potentiam … exprimunt*) and reads
      expresser-first. 1p25c is NOT expresser-first on the surface: its
      finite verb *exprimuntur* is PASSIVE and its grammatical subject is
      *attributa* — "modes **by which** the attributes of God **are
      expressed**" — so the expressed term comes first there and the
      modes arrive as the ablative agent. The two sentences therefore do
      NOT share a surface order, and 1p25c's is expressed-first. The
      ordering adopted is the SEMANTIC one: the logical subject of the
      relation (what does the expressing — the *modi* in 1p25c's
      relative clause, the *res* in P3p6) first, the object (the
      attribute or power expressed) second, which is the order P3p6's
      active voice states directly and 1p25c states through its
      relative. So `exprimit x y` reads "`x` expresses `y`" with `x` the
      mode/thing and `y` the attribute or power expressed, and a reader
      coming from 1p25c's surface should expect the terms swapped.

      **Vocabulary, not an axiom**: nothing constrains the relation here;
      a world may make it empty or total (the D18/2p49 pattern). What the
      register could not previously state: that a mode expresses
      *something* — 1p25c's own clause, which is P3p6's step 1. The
      bridges from `Mode` to "expresses some attribute" and from
      attribute-expression to `exprimitPotentiam` are §5 hypotheses on the
      consuming theorems (GAP-48), NOT fields, so no proposition is true
      here by abbreviation.

      **Reconciliation of the two unary stand-ins** (decision D20):
      `expressesEternalEssence a` is NOT defined as `exprimit a ·` — Def.
      VI's object is God's *essence*, this relation's object slot is a
      thing, and the abbreviation is kept and disclosed rather than
      rewritten (defining it would make Def. VI's fourth conjunct
      analytic). `exprimitPotentiam x` (Pars III) IS the unary shadow of
      this relation at `y` = God's power, kept as a named special case
      because the register has no term for the divine power at this class
      chain's layer (1p34's identity lives on the Pars I causal layer).

      Registry row `ont-exprimit`. -/
  exprimit : Thing → Thing → Prop

  /-- "liberum" : free in Def. VII's strict sense — exists from the
      necessity of its own nature alone. -/
  freelyExistent : Thing → Prop

  /-- "coactum" : constrained — determined by another to exist or act
      in a fixed way. Def. VII right disjunct (the contrast term). -/
  constrained : Thing → Prop

  /-- "aeternitas" : eternity (Def. VIII), as the "very existence which
      follows necessarily from the definition of an eternal thing". -/
  eternal : Thing → Prop

  /-- `objContinetur i x` : "idea `i` objectively contains `x`" — `x`
      is (part of) the objective content of the idea `i`, the ideatum
      side A6 names (*"idea vera debet cum suo ideato convenire"*).
      Argument order follows the text's asymmetry (the idea is what
      contains; the ideatum what is contained).

      Base-layer placement: A6 is a stated axiom of **Pars I**
      (registry row `1a6`), so its vocabulary lives with Pars I's
      other primitives (`involvesExistence`, `eternal`), not behind
      the `Pars2World` hub — Pars I's own P30 demonstration is a
      comprehension argument and must be able to name the relation
      without the Pars II vocabulary. The idea-side typing (`Idea`,
      `ideaOf`) enters where the A6 *commitment* is stated:
      `Pars2Comprehension.ax6_ideaAgreesWithIdeatum`
      (`Ethica/Pars2/Ontology.lean`; auxiliary axiom A45,
      `docs/auxiliary_axioms.md` §III.E).

      **Vocabulary, not an axiom**: nothing is constrained on the
      relation by this field — a world may make it empty or total.
      Registry row `ont-objContinetur`. -/
  objContinetur : Thing → Thing → Prop

  /-- `refertur x y` : "`x` is referred to `y`" — the *quatenus* relation
      the demonstrationes of Parts I–III use ("ad Deum refertur", "ad
      mentem refertur"). **Base-layer `EthicaWorld` field**, vocabulary
      with no constraint (the field is unconstrained: a world may make it
      empty or total).

      **Where the word occurs.** All three Parts: Pars I twice, in 1p31
      and its *demonstratio* — *"Intellectus actu sive is finitus sit
      sive infinitus, ut et voluntas, cupiditas, amor etc. ad Naturam
      naturatam, non vero ad naturantem referri debent."* — so a
      `Pars2World`-only home would leave 1p31's occurrence unstatable at
      the layer where 1p31 is mechanised; Pars II (2p20, 2p22, 2p23,
      2p28, 2p32, 2p43); Pars III (the affect attributions: *"passiones
      ad mentem non referri nisi quatenus …"*, *"conatus cum ad mentem
      solam refertur"*). A word occurring in every Part gets a
      base-layer field (the `exprimit` precedent, D20). Registry row
      `ont-refertur`.

      **Argument order — subject-first, and the Latin surface order
      here.** 2p32 (verbatim, `texts/ethica2_la.txt`): *"Omnes ideæ
      quatenus ad Deum referuntur, veræ sunt."* The verb is passive with
      `ad` + accusative, so the grammatical subject is what is referred
      (`ideae`) and the target is the prepositional phrase (`ad Deum`).
      `refertur x y` therefore reads "**x** is referred to **y**": `x`
      the thing referred, `y` the term it is referred to — God in 2p32,
      a mind in 2p28 (*"quatenus ad humanam mentem tantum referuntur"*)
      and 2p40's scholium. Unlike `exprimit`, whose 1p25c surface is
      expressed-first, the surface order and the semantic order coincide
      here. The target slot is NOT God-only: that is why the field is a
      two-place relation and NOT a `def` over `InGod` — defining it
      would collapse 2p28's mind-reference into in-God, and would make
      2p32's restriction true by abbreviation (the D18 refusal).

      **What "referred to God" means here — the reading chosen, and the
      one disclosed.** 2p32's *demonstratio* (verbatim): *"Omnes enim
      ideæ quæ in Deo sunt, cum suis ideatis omnino conveniunt (per
      corollarium propositionis 7 hujus) adeoque (per axioma 6 partis I)
      omnes veræ sunt."* The proof itself **replaces** the clause *"omnes
      ideæ quatenus ad Deum referuntur"* with *"omnes ideæ quæ in Deo
      sunt"*: on the text's own use the reference-to-God IS being-in-God
      — the idea's being referred to the divine intellect, the
      "intellect-of-God" reading. That is the reading this field serves:
      `refertur i g` with `IsGod g` is read `InGod i`, and the bridge
      `refertur i g → InGod i` is NOT a field but a §5 hypothesis on the
      consuming theorem (`hrefertur`, `prop_232_omnesIdeaeVerae`), so
      nothing is true here by abbreviation.

      The alternative reading — the *quatenus restriction*, where the
      clause names the *respect* under which the reference holds — is
      **disclosed as not encodable in this field**. 2p11c (verbatim):
      *"Deus non quatenus infinitus est sed quatenus per naturam humanæ
      mentis explicatur sive quatenus humanæ mentis essentiam constituit,
      hanc vel illam habet ideam"*; 2p43: *"At idea A ad Deum referri
      supponitur quatenus per naturam mentis humanæ explicatur"*. The
      respect is a THIRD parameter (which attribute; "per naturam …
      explicatur"), and a binary `Thing → Thing → Prop` cannot carry it;
      the register has no vocabulary for the respects either (attributes
      as mode-typing: GAP-16's `hasAttribute`; "per naturam … explicari":
      nothing at all). Likewise 2p20/2p22/2p43's *"eodem modo refertur"*
      (referred in the SAME MANNER) asks for a comparison of modes of
      reference that the relation has no slot for. Both are GAP-18(b)
      territory and stay open; see GAP-18's M3 note and
      `docs/relation-inventory.md`. -/
  refertur : Thing → Thing → Prop

  /-- `aversatur m x` : "`m` shrinks from `x`" — aversion, `m` what
      recoils and `x` what is recoiled from.

      **A MISSING RELATION, added (D26) as the last hole of the relation
      inventory.** The verb is attested three times, in two Parts:
        1. 2p48s (verbatim, `texts/ethica2_la.txt`): *"facultatem inquam
           intelligo qua mens quid verum quidve falsum sit, affirmat vel
           negat et non cupiditatem qua mens res appetit vel aversatur"*;
        2. 3p13c (verbatim): *"Hinc sequitur quod mens ea imaginari
           aversatur quæ ipsius et corporis potentiam minuunt vel
           coercent"*;
        3. 3p35s (verbatim): *"… rei amatæ imaginem pudendis et
           excrementis alterius jungere cogitur, eandem aversatur"*.
      The noun's own definition stands later in the text, AFFECTUUM
      DEFINITIONES IX: *"Aversio est tristitia concomitante idea alicujus
      rei quæ per accidens causa est tristitiæ"* — a sadness-species
      distinguished from *odium* (def. VII: *"tristitia concomitante
      idea causæ externæ"*) by *per accidens* versus *causa externa*.
      So it is NOT a synonym of `Odium` (the D19 synonym-pair route is
      closed here by the text's own two definitions), and it is not
      definable from the register: the definition's ingredients — a
      sadness, an accompanying idea, the idea's cause — have no
      composable relation at this layer (the `Amor`/`Odium` precedent,
      whose definitions stand after 3p59 in the same list; the same
      positional disclosure). Row 3p13c had been left quoted-not-
      formalised for exactly this want.

      **Base-layer placement.** The word occurs in Pars II (2p48s) as
      well as Pars III (3p13c, 3p35s); a word occurring in more than one
      Part gets the base-layer field (the `exprimit`/D20 and
      `refertur`/D24 precedent). Pars I never uses it and no Pars I
      theorem consumes it — the field is here so that 2p48s's occurrence
      is statable at Pars II's layer, not only at Pars III's.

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


variable {Thing : Type u} [EthicaWorld Thing]
open EthicaWorld

/-! ## Definition I — *Causa sui*

  Latin: *Per causam sui intelligo id cujus essentia involvit
         existentiam, sive id cujus natura non potest concipi nisi
         existens.*

  Elwes EN: "By that which is *self-caused*, I mean that of which the
            essence involves existence, or that of which the nature is
            only conceivable as existent."

  Curley 1985 differs only stylistically. The disjunction `sive` is
  best read as identifying two equivalent formulations rather than
  introducing a second class — both clauses pick out the same things.
-/

/-- A thing `x` is *causa sui* iff its essence involves existence.

    Spinoza's "sive" between the two clauses of Def. I is read here
    as "id est" (Curley 1985 p. 408): the second clause re-expresses
    the first. We define `causaSui` via the first clause only and
    recover the second via `Pars1Axioms.ax_causaSui_iff` (A11) when
    needed. Defining it via the first clause alone avoids mixing
    definitional conjunction with material biconditional. -/
def causaSui (x : Thing) : Prop :=
  involvesExistence x

/-! ## Definition III — *Substantia*

  Latin: *Per substantiam intelligo id quod in se est et per se
         concipitur, hoc est id cujus conceptus non indiget conceptu
         alterius rei a quo formari debeat.*

  Note on textual order: Spinoza presents Def. II (`finitum in suo
  genere`) before Def. III. We retain his ordering in the source
  comments but place the Lean definitions in *logical* order —
  `Substance` and `Attribute` first, then `sameNature` (derived from
  `Attribute`, per Della Rocca's reading; closes GAP-2), then
  `finitumInSuoGenere` which depends on `sameNature`. -/

/-- `Substance x` : `x` is in itself and conceived through itself. -/
def Substance (x : Thing) : Prop :=
  inItself x ∧ perSeConceived x

/-! ## Definition IV — *Attributum*

  Latin: *Per attributum intelligo id quod intellectus de substantia
         percipit tanquam ejusdem essentiam constituens.*

  We model attributes as relations between things and substances —
  `Attribute a s` reads "a is an attribute of substance s". Spinoza
  treats attributes as themselves things (Prop. X scholium), so they
  inhabit the same universe `Thing`. -/

/-- `Attribute a s` : the intellect perceives `a` as constituting the
    essence of substance `s`. -/
def Attribute (a s : Thing) : Prop :=
  Substance s ∧ intellectPerceivesAsEssence s a

/-! ## *Sameness of nature* (derived; closes GAP-2)

  Della Rocca (*Spinoza* 2008, ch. 2): "same nature" is *constituted*
  by sharing an attribute, not a further primitive relation. We
  adopt that reading: `sameNature x y` ≝ `∃ a, Attribute a x ∧
  Attribute a y`. The bridge from Prop. II's "different attributes"
  hypothesis to "no shared nature" thus becomes analytic. -/

/-- `sameNature x y` : `x` and `y` share at least one attribute.
    Note this implicitly requires both `x` and `y` to be substances
    (since `Attribute a _` carries `Substance _`). For inter-mode
    or mode-vs-substance "same kind" comparisons (Def. II's bodily
    examples), a separate `hasAttribute` relation will be added at
    the modal layer. -/
def sameNature (x y : Thing) : Prop :=
  ∃ a, Attribute a x ∧ Attribute a y

/-! ## Definition II — *Finitum in suo genere*

  Latin: *Ea res dicitur in suo genere finita quae ab alia ejusdem
         naturae terminari potest…*

  Defined here (after `sameNature`) for elaboration order; reads as
  in Spinoza. -/

/-- Finite-after-its-kind : capable of being limited by *another*
    thing of the same nature.

    The `x ≠ y` clause encodes Spinoza's "ab **alia** ejusdem
    naturae" (Def. II: "*by another* of the same nature"). The
    pre-Prop.-VIII draft omitted this clause; it is required for
    the demonstration of Prop. VIII to go through, since A12
    collapses any pair of same-nature substances to identity. -/
def finitumInSuoGenere (x : Thing) : Prop :=
  ∃ y, x ≠ y ∧ sameNature x y ∧ limitedBy x y

/-! ## Definition V — *Modus*

  Latin: *Per modum intelligo substantiae affectiones, sive id quod in
         alio est, per quod etiam concipitur.*
-/

/-- `Mode x` : exists in another and is conceived through another.
    Equivalent to "an affection of substance" via Prop. XIV (after
    we prove there is only one substance). -/
def Mode (x : Thing) : Prop :=
  inAnother x ∧ conceivedThroughAnother x

/-! ## Definition VI — *Deus*

  Latin: *Per Deum intelligo ens absolute infinitum, hoc est
         substantiam constantem infinitis attributis, quorum
         unumquodque aeternam et infinitam essentiam exprimit.*

  This is the structural keystone of Pars I. We do *not* assert God's
  existence here — that is the content of Prop. XI. We only define
  what "God" *means*. -/

/-- `IsGod g` : `g` is a substance that is absolutely infinite, has
    *at least one* attribute, and every attribute it has expresses
    eternal and infinite essence.

    The `∃ a, Attribute a g` clause is required: a bare `∀` would be
    vacuously satisfiable by an attribute-free entity. This still
    falls short of Spinoza's "constantem *infinitis* attributis":
    encoding the infinite-cardinality claim requires a counting
    framework not yet introduced. Tracked as GAP-8. -/
def IsGod (g : Thing) : Prop :=
  Substance g
  ∧ absolutelyInfinite g
  ∧ (∃ a, Attribute a g)
  ∧ (∀ a, Attribute a g → expressesEternalEssence a)

/-! ## Definition VII — *Liberum / Coactum*

  Latin: *Ea res libera dicetur quae ex sola suae naturae necessitate
         existit et a se sola ad agendum determinatur. Necessaria
         autem, vel potius coacta, quae ab alio determinatur ad
         existendum et operandum certa ac determinata ratione.* -/

/-- A thing is *free* in Spinoza's strict sense iff it exists from the
    necessity of its own nature and is determined to act by itself
    alone.

    Currently a thin alias over the `freelyExistent` primitive; the
    second clause of Def. VII ("ad agendum determinatur") requires
    action machinery introduced only in Pars II, so the present
    encoding captures only the existence-clause. Tracked as GAP-9. -/
def Free (x : Thing) : Prop := freelyExistent x

/-- A thing is *constrained* iff some other thing determines it.
    Same caveat as `Free`: thin alias pending Pars II. GAP-9. -/
def Constrained (x : Thing) : Prop := constrained x

/-! ## Definition VIII — *Aeternitas*

  Latin: *Per aeternitatem intelligo ipsam existentiam, quatenus ex
         sola rei aeternae definitione necessario sequi concipitur.* -/

/-- A thing is *eternal* iff its existence follows necessarily from
    its definition alone. We treat `eternal` as primitive at this
    layer; a fuller modal reconstruction is developed in the sibling
    `ModalForm.lean`. -/
def Eternal (x : Thing) : Prop := eternal x

end Ethica.Pars1
