/-
  Spinoza, *Ethica Ordine Geometrico Demonstrata*
  Pars III — De origine et natura affectuum
  Propositions P3p1–P3p3 (the opening of Part III)

  Sources: texts/ethica3_la.txt (Latin Library, public domain);
  texts/en_part3_elwes.txt (Elwes 1883, public domain). Citation
  discipline as in Pars I/II: exact quotes from those files only.

  Pricing discipline (docs/TRANSPARENCY.md): every step the committed
  register cannot derive travels as a NAMED §5 hypothesis on the
  consuming theorem, carries its GAP id (GAP-45), and is repeated at
  its registry row. No Section III commitment is added by this file —
  the affect vocabulary is `Pars3World` vocabulary (D18, the 2p49
  pattern; see `docs/pars3-affect-note.md` for the decision record).
-/

import Ethica.Pars3.Definitions

namespace Ethica.Pars3

open Ethica.Pars1 Ethica.Pars2 EthicaWorld Pars2World Pars3World

universe u

variable {Thing : Type u} [Pars3World Thing]

/-- **Prop. III.1** — our mind is in certain cases active, and in
    certain cases passive; in so far as it has adequate ideas it is
    necessarily active, and in so far as it has inadequate ideas, it is
    necessarily passive (registry row 3p1).

    LA: *Mens nostra quædam agit, quædam vero patitur nempe quatenus
    adæquatas habet ideas eatenus quædam necessario agit et quatenus
    ideas habet inadæquatas eatenus necessario quædam patitur.*
    EN (Elwes): "Our mind is in certain cases active, and in certain
    cases passive. In so far as it has adequate ideas it is necessarily
    active, and in so far as it has inadequate ideas, it is necessarily
    passive."

    Demonstratio (quoted, close): *Cujuscunque humanæ mentis ideæ aliæ
    adæquatæ sunt, aliæ autem mutilatæ et confusæ (per scholia
    propositionis 40 partis II). Ideæ autem quæ in alicujus mente sunt
    adæquatæ, sunt in Deo adæquatæ quatenus ejusdem mentis essentiam
    constituit (per corollarium propositionis 11 partis II) … Ergo mens
    nostra (per definitionem 2 hujus) quatenus ideas habet adæquatas,
    quædam necessario agit … ac proinde (per definitionem 2 hujus) mens
    quatenus ideas inadæquatas habet, quædam necessario patitur.*

    Mechanisation — the demonstratio's own three moves:
    - the PARTITION of the mind's ideas into adequate and inadequate
      is the 2p40s import (*aliæ adæquatæ … aliæ mutilatæ et confusæ*),
      carried as the two existence hypotheses `hadeq` / `hinadeq`;
    - the step from an adequate idea of the mind to the mind's ACTING
      is D2 read at the idea-level (the 2p11c route: an adequate idea in
      the mind is adequate in God *quatenus ejusdem mentis essentiam
      constituit*, so the mind is the adequate cause of what follows
      from it) — priced as ONE §5 bridge `hagit` (GAP-45);
    - the converse step, inadequate idea → passion
      (*quatenus ideas habet inadæquatas eatenus necessario patitur*),
      is the parallel bridge `hpatitur`, kept SEPARATE (the
      `hpersist`/`hpersistMed` precedent: the text states the two
      *eatenus* clauses separately and the 2p11c partial-cause route is
      a distinct move, so the two directions are not fused into one
      biconditional).

    NOT faked (disclosed): the *quatenus … eatenus* scope restriction.
    `Agit` / `Patitur` are unary predicates ("there is something of
    which `x` is the adequate / partial cause", D2's def), so "in so
    far as it has adequate ideas" is carried by the bridges' shape —
    each adequate idea licenses an action of the mind, each inadequate
    idea a passion — not by a scope-restricted reading of `Agit`. A
    scope-restricted encoding would need the ideas-as-parts machinery
    of the 2p11c arc (GAP-40's family).

    Scope, stated exactly: the proposition's *quatenus … eatenus* claim
    is NOT in the conclusion. It lives entirely in the two §5
    hypotheses `hagit` and `hpatitur` (each a one-way implication from
    an idea's adequacy to the mind's acting/passivity, i.e. the
    *eatenus* clause read as a scope-limited licence); the conclusion is
    only `Agit m ∧ Patitur m`. **Priced, not derived** — the scope is
    bought with GAP-45, not recovered from the register. -/
theorem prop_31_mensAgitEtPatitur
    (m : Thing) (_hm : Mens m)
    (hadeq : ∃ i : Thing, Idea i ∧ pertinetEssentiae i m ∧ IdeaAdequata i)
    (hinadeq : ∃ i : Thing, Idea i ∧ pertinetEssentiae i m ∧ ¬ IdeaAdequata i)
    (hagit : ∀ i : Thing, Idea i → pertinetEssentiae i m → IdeaAdequata i →
      Agit m)
    (hpatitur : ∀ i : Thing, Idea i → pertinetEssentiae i m →
      ¬ IdeaAdequata i → Patitur m) :
    Agit m ∧ Patitur m := by
  obtain ⟨i, hi, hper, had⟩ := hadeq
  obtain ⟨i', hi', hper', hinad⟩ := hinadeq
  exact ⟨hagit i hi hper had, hpatitur i' hi' hper' hinad⟩

/-- **Prop. III.2** — neither can body determine mind to think, nor
    mind determine body to motion or rest or any other state (registry
    row 3p2).

    LA: *Nec corpus mentem ad cogitandum nec mens corpus ad motum neque
    ad quietem nec ad aliquid (si quid est) aliud determinare potest.*
    EN (Elwes): "Body cannot determine mind to think, neither can mind
    determine body to motion or rest or any state different from these,
    if such there be."

    Demonstratio (quoted, close): *Omnes cogitandi modi Deum quatenus
    res est cogitans et non quatenus alio attributo explicatur, pro
    causa habent (per propositionem 6 partis II); id ergo quod mentem ad
    cogitandum determinat, modus cogitandi est et non extensionis hoc
    est (per definitionem 1 partis II) non est corpus … Corporis deinde
    motus et quies ab alio oriri debet corpore … hoc est a mente quæ
    (per propositionem 11 partis II) modus cogitandi est, oriri non
    potest.*

    Mechanisation — the demonstratio's two applications of 2p6's
    attribute-separation, one per direction:
    - whatever determines the mind is a mode of THINKING
      (`hmentisDeterminans`, the 2p6 consequence *quatenus res est
      cogitans … non quatenus alio attributo*); a body is not a mode of
      thinking (`hcorpusNonCogitatio`, D1-of-Pars-II's mode-of-extension
      reading of a body — a named premise, not derived, because the
      register does not type `Corpus` as "extension-mode" — GAP-41's
      family); hence no body determines the mind;
    - whatever determines a body is NOT a mode of thinking
      (`hcorporisDeterminans`, the symmetric 2p6 consequence: motion and
      rest arise from body, *a mente … oriri non potest*); the mind IS a
      mode of thinking (`hmensCogitatio`, the 2p11 *certus et
      determinatus modus cogitandi* step, GAP-40's named reading);
      hence no mind determines the body.

    Encoding disclosure: `determinat` is two-place (see its field doc) —
    the *ad motum neque ad quietem* target-slot is folded in, since the
    layer has no motion/rest vocabulary (GAP-41). The proposition's
    force is unaffected: it denies determination outright, not
    determination-to-a-particular-state. The *si quid est* hedge ("if
    such there be") is Spinoza's own modesty about further states and
    needs no encoding. -/
theorem prop_32_necCorpusNecMens
    (m c : Thing) (_hm : Mens m) (_hc : Corpus c)
    (hmentisDeterminans : ∀ x : Thing, determinat x m → ModusCogitandi x)
    (hcorpusNonCogitatio : ¬ ModusCogitandi c)
    (hcorporisDeterminans : ∀ x : Thing, determinat x c → ¬ ModusCogitandi x)
    (hmensCogitatio : ModusCogitandi m) :
    ¬ determinat c m ∧ ¬ determinat m c :=
  ⟨fun h => hcorpusNonCogitatio (hmentisDeterminans c h),
   fun h => hcorporisDeterminans m h hmensCogitatio⟩

/-- **Prop. III.3** — the activities of the mind arise solely from
    adequate ideas; the passive states of the mind depend solely on
    inadequate ideas (registry row 3p3).

    LA: *Mentis actiones ex solis ideis adæquatis oriuntur, passiones
    autem a solis inadæquatis pendent.*
    EN (Elwes): "The activities of the mind arise solely from adequate
    ideas ; the passive states of the mind depend solely on inadequate
    ideas."

    Demonstratio (quoted, close): *Primum quod mentis essentiam
    constituit, nihil aliud est quam idea corporis actu existentis (per
    propositiones 11 et 13 partis II) quæ (per propositionem 15 partis
    II) ex multis aliis componitur quarum quædam (per corollarium
    propositionis 38 partis II) sunt adæquatæ, quædam autem inadæquatæ
    (per corollarium propositionis 29 partis II). Quicquid ergo ex
    mentis natura sequitur et cujus mens causa est proxima per quam id
    debet intelligi, necessario ex idea adæquata vel inadæquata sequi
    debet. At quatenus mens (per propositionem 1 hujus) ideas habet
    inadæquatas eatenus necessario patitur; ergo mentis actiones ex
    solis ideis adæquatis sequuntur.*

    Mechanisation — the demonstratio's *quicquid … sequi debet* step and
    its *solis* exclusivity, one bridge each per direction (all §5,
    GAP-45; the *per propositionem 1 hujus* link is P3p1's own priced
    bridge, not re-derived):
    - every action of the mind (an affect of which the mind is the
      adequate cause, `Actio`) arises from some idea of the mind
      (`horigo`) — the "proximate cause ⇒ idea of the mind" step;
    - no action arises from an inadequate idea (`hsolaAdequata`) — the
      *solis* half; combined with `horigo` it yields the statement's
      existential WITH the adequacy conjunct, so the conclusion is not a
      restatement of either hypothesis alone;
    - the parallel pair for passions (`hpendet`, `hsolaInadaequata`),
      kept separate per the hpersist precedent (the text's two *solis*
      clauses are two claims).

    NOT faked (disclosed): the *proximus* qualifier (*cujus mens causa
    est proxima*) is not encoded — the register has no proximate/distant
    distinction (GAP-45); `oriturEx` carries the dependence relation
    only. The composite-idea structure of the mind (`ex multis aliis
    componitur`, 2p15 + the 2p29c/2p38c corollaries) is not re-derived
    here either: it is exactly the 2p40s partition P3p1 already prices
    (`hadeq`/`hinadeq`). -/
theorem prop_33_actionesExIdeisAdequatis
    (m : Thing) (_hm : Mens m)
    (horigo : ∀ a : Thing, Actio m a → pertinetEssentiae a m →
      ∃ i : Thing, Idea i ∧ pertinetEssentiae i m ∧ oriturEx a i)
    (hsolaAdequata : ∀ a i : Thing, Actio m a → oriturEx a i → IdeaAdequata i)
    (hpendet : ∀ p : Thing, Passio m p → pertinetEssentiae p m →
      ∃ i : Thing, Idea i ∧ pertinetEssentiae i m ∧ oriturEx p i)
    (hsolaInadaequata : ∀ p i : Thing, Passio m p → oriturEx p i →
      ¬ IdeaAdequata i) :
    (∀ a : Thing, Actio m a → pertinetEssentiae a m →
      ∃ i : Thing, Idea i ∧ pertinetEssentiae i m ∧ IdeaAdequata i ∧
        oriturEx a i) ∧
    (∀ p : Thing, Passio m p → pertinetEssentiae p m →
      ∃ i : Thing, Idea i ∧ pertinetEssentiae i m ∧ ¬ IdeaAdequata i ∧
        oriturEx p i) := by
  refine ⟨?_, ?_⟩
  · intro a ha hper
    obtain ⟨i, hi, hperi, hor⟩ := horigo a ha hper
    exact ⟨i, hi, hperi, hsolaAdequata a i ha hor, hor⟩
  · intro p hp hper
    obtain ⟨i, hi, hperi, hor⟩ := hpendet p hp hper
    exact ⟨i, hi, hperi, hsolaInadaequata p i hp hor, hor⟩

/-! ## P3p4–P3p13 — external destruction, the conatus doctrine, the
    imagination propositions

  The block's spine: P3p4/P3p5 give destruction-only-from-outside, P3p6–P3p8
  the *conatus* doctrine (the hinge of Part III), P3p9 the mind's conatus,
  P3p10 the exclusion claim, P3p11 the idea/body power parallel, and
  P3p12/P3p13 the two directed endeavours of the imagination. Every priced
  step is GAP-46 (the sibling of GAP-45, which covers P3p1–P3p3).

  Textual verification note (the brief-vs-text discipline): the working
  brief oriented P3p4–P3p5 as "the body's aptitude to be affected in many
  ways" and P3p12–P3p13 as "the imagination of absent things". The text
  wins, and the markers are unambiguous: P3p4 is *Nulla res nisi a causa
  externa potest destrui*, P3p5 the contrariety claim (*eatenus in eodem
  subjecto esse nequeunt quatenus una alteram potest destruere*), and
  P3p12/P3p13 are the *quantum potest* endeavour claims (imagine what
  augments / remember what excludes). The body's multi-way affectability
  is Part III's POSTULATUM 1 (not one of P3p4–P3p13); the absent-thing
  imagination is P3p18's territory. Encoding follows the text. -/

/-- **Prop. III.4** — nothing can be destroyed except by an external
    cause (registry row 3p4).

    LA: *Nulla res nisi a causa externa potest destrui.*
    EN (Elwes): "Nothing can be destroyed, except by a cause external to
    itself."

    Demonstratio (whole): *Hæc propositio per se patet; definitio enim
    cujuscunque rei ipsius rei essentiam affirmat sed non negat sive rei
    essentiam ponit sed non tollit. Dum itaque ad rem ipsam tantum, non
    autem ad causas externas attendimus, nihil in eadem poterimus
    invenire quod ipsam possit destruere. Q.E.D.*

    Mechanisation — the demonstratio's two halves, both priced (§5,
    GAP-46), because P3p4 is *"per se patet"* and its content is the
    link between two vocabulary relations, not a derivable theorem:
    - `hessentia` : `¬ destruit x x` — *"definitio … essentiam affirmat
      sed non negat"* read in the register's only available form: nothing
      in the thing is its own destroyer;
    - `hinternus` : any destroyer is an external cause **or** the thing
      itself — the layer has no other internal candidate (no
      part-of-the-thing relation).
    The conclusion (`¬ ∃ e, destruit e x ∧ ¬ causaExterna e x`) is
    neither premise: it is the composition that says a non-external
    destroyer cannot exist.

    Priced options considered and refused: (a) a single field
    `destruiturExterne` — refused, the proposition would be true by
    abbreviation (the 2p49 option-(a) pattern); (b) `∀ e, destruit e x →
    causaExterna e x` from one hypothesis of the same shape — refused,
    a restatement of the hypothesis; (c) a Section III axiom — refused on
    the A27-precedent test (a disclosed def plus a priced tie is weaker
    and discloses more).

    NOT claimed (disclosed): P3p4 does not say things are never
    destroyed — the existential over external causes stays open. The
    definitional argument (*essentia ponit, non tollit*) is Pars II
    `pertinetEssentiae` territory and is not re-derived; `hessentia` is
    where its operative half sits. Registry row 3p4. -/
theorem prop_34_nullaResNisiExterne (x : Thing)
    (hessentia : ¬ destruit x x)
    (hinternus : ∀ e : Thing, destruit e x → causaExterna e x ∨ e = x) :
    ¬ ∃ e : Thing, destruit e x ∧ ¬ causaExterna e x := by
  rintro ⟨e, hd, hne⟩
  rcases hinternus e hd with h | rfl
  · exact hne h
  · exact hessentia hd

/-- **Prop. III.5** — things are contrary, i.e. cannot exist in the same
    subject, in so far as one can destroy the other (registry row 3p5).

    LA: *Res eatenus contrariæ sunt naturæ hoc est eatenus in eodem
    subjecto esse nequeunt quatenus una alteram potest destruere.*
    EN (Elwes): "Things are naturally contrary, that is, cannot exist in
    the same object, in so far as one is capable of destroying the
    other."

    Demonstratio (whole): *Si enim inter se convenire vel in eodem
    subjecto simul esse possent, posset ergo in eodem subjecto aliquid
    dari quod ipsum posset destruere, quod (per propositionem præcedentem)
    est absurdum. Ergo res etc. Q.E.D.*

    Mechanisation — `inEodemSubjecto` is P3p5's own subject relation
    (new vocabulary: the text's *subjectum* is not Pars II's
    *individuum*, and nothing in the register relates them):
    - `hinterior` : what is in the same subject as `x` and destroys `x`
      is not an *external* cause of `x` — the demonstratio's *"in eodem
      subjecto aliquid … quod ipsum posset destruere"*;
    - `hexterne` : P3p4's CONCLUSION consumed as a premise — the
      *"per propositionem præcedentem"*. This is the
      `prop_249`-consumes-2p48 pattern: the proved theorem's conclusion
      is reused, not re-priced;
    - `hsubjectoSymm` : same-subject is symmetric — *"in eodem subjecto
      esse"* is a claim about the pair, and the singular direction cannot
      be assumed (the relation is new vocabulary, so nothing in the
      register gives either orientation).
    Conclusion: `(destruit a b ∨ destruit b a) → ¬ inEodemSubjecto a b`,
    i.e. the destructive direction is what makes co-existence
    impossible.

    NOT encoded (disclosed): the *eatenus … quatenus* phrasing is a
    biconditional in surface grammar (*"are contrary exactly in so far
    as"*), encoded as the one-way implication the demonstratio actually
    uses; *naturaliter contraria* is not a register predicate. Registry
    row 3p5. -/
theorem prop_35_contrariaNonInEodemSubjecto (a b : Thing)
    (hinterior : ∀ x y : Thing, inEodemSubjecto x y → destruit x y →
      ¬ causaExterna x y)
    (hsubjectoSymm : ∀ x y : Thing, inEodemSubjecto x y → inEodemSubjecto y x)
    (hexterne : ∀ e y : Thing, destruit e y → causaExterna e y) :
    (destruit a b ∨ destruit b a) → ¬ inEodemSubjecto a b := by
  rintro (hd | hd) hsub
  · exact hinterior a b hsub hd (hexterne a b hd)
  · exact hinterior b a (hsubjectoSymm a b hsub) hd (hexterne b a hd)

/-- **Prop. III.6** — everything, in so far as in it lies, endeavours to
    persist in its own being. **The hinge of Part III** (registry row
    3p6).

    LA: *Unaquæque res quantum in se est, in suo esse perseverare
    conatur.*
    EN (Elwes): "Everything, in so far as it is in itself, endeavours to
    persist in its own being."

    Demonstratio (close): *Res enim singulares modi sunt quibus Dei
    attributa certo et determinato modo exprimuntur (per corollarium
    propositionis 25 partis I) … neque ulla res aliquid in se habet a quo
    possit destrui sive quod ejus existentiam tollat (per propositionem 4
    hujus) sed contra ei omni quod ejusdem existentiam potest tollere,
    opponitur (per propositionem præcedentem) adeoque quantum potest et
    in se est, in suo esse perseverare conatur. Q.E.D.*

    Mechanisation — and the price is stated at the signature rather than
    hidden:
    - `hexterne` : P3p4's conclusion consumed (*"per propositionem 4
      hujus"*), as in P3p5;
    - `hconatus` : the ONE §5 bridge (GAP-46), whose antecedent is P3p4's
      conclusion shape: **if** a thing can be destroyed only from
      outside, **then** it has a conatus. The move from "nothing internal
      destroys it" to "it *endeavours*" is not derivable — *conatus* is
      new vocabulary and this bridge is exactly what it costs. That is
      the honest content of the hinge: P3p6 is not a consequence of the
      causal layer, it is the causal layer read through an added
      primitive.
    Conclusion: `∃ c, conatus c x`.

    NOT encoded (disclosed): *"quantum in se est"* — the register has no
    degree-of-power quantifier, so the conatus is ungraded (the field doc
    on `conatus` carries this; row ont3-conatus). *"in suo esse"* ("in
    its own being") has no being-relation: the phrase is the primitive's
    name. P3p26's *"conatur … in suo esse perseverare"* as appetitus and
    P3p9's scholium (*voluntas* / *appetitus*) are downstream and are not
    priced here. Registry row 3p6. -/
theorem prop_36_unaquaequeResConatur (x : Thing)
    (hexterne : ∀ e y : Thing, destruit e y → causaExterna e y)
    (hconatus : ∀ y : Thing,
      (∀ e : Thing, destruit e y → causaExterna e y) → ∃ c : Thing, conatus c y) :
    ∃ c : Thing, conatus c x :=
  hconatus x (fun e => hexterne e x)

/-- **Prop. III.7** — the conatus is nothing else but the thing's actual
    essence (registry row 3p7).

    LA: *Conatus quo unaquæque res in suo esse perseverare conatur, nihil
    est præter ipsius rei actualem essentiam.*
    EN (Elwes): "The endeavour, wherewith everything endeavours to
    persist in its own being, is nothing else but the actual essence of
    the thing in question."

    Demonstratio (close): *Ex data cujuscunque rei essentia quædam
    necessario sequuntur (per propositionem 36 partis I) nec res aliud
    possunt quam id quod ex determinata earum natura necessario sequitur
    (per propositionem 29 partis I); quare cujuscunque rei potentia sive
    conatus quo ipsa vel sola vel cum aliis quidquam agit vel agere
    conatur hoc est (per propositionem 6 hujus) potentia sive conatus quo
    in suo esse perseverare conatur, nihil est præter ipsius rei datam
    sive actualem essentiam. Q.E.D.*

    Mechanisation — *"nihil est præter"* is an IDENTITY, and the register
    states identities as biconditionals composed of two directional
    bridges (the `prop_27_parallelism` pattern, where `↔` is derived from
    two separately-priced implications, so the conclusion is not a
    restatement of either):
    - `hconatusEssentia` : what is a thing's conatus is its actual
      essence (nothing *more* than the essence — the *præter* half);
    - `hessentiaConatus` : what is its actual essence is its conatus
      (nothing *less* — the direction 1p36/1p29 supply).
    Conclusion: `conatus c x ↔ estActualisEssentia c x`.

    NOT consumed (disclosed): 1p36 and 1p29 (*ex data essentia quædam
    necessario sequuntur*) are not invoked — their register form
    (`sequiturAbsolutaNatura`) lives on the Pars I causal layer, which
    this class chain does not extend, and as in the 2p7c corollary the
    derivation holds without them. *"potentia sive conatus"* is the
    text's own sive-identity and is carried by the two names, not by a
    third relation. Registry row 3p7. -/
theorem prop_37_conatusEstEssentia (x c : Thing)
    (hconatusEssentia : ∀ y k : Thing, conatus k y → estActualisEssentia k y)
    (hessentiaConatus : ∀ y k : Thing, estActualisEssentia k y → conatus k y) :
    conatus c x ↔ estActualisEssentia c x :=
  ⟨hconatusEssentia x c, hessentiaConatus x c⟩

/-- **Prop. III.8** — the conatus involves no finite time, but an
    indefinite time (registry row 3p8).

    LA: *Conatus quo unaquæque res in suo esse perseverare conatur, nullum
    tempus finitum sed indefinitum involvit.*
    EN (Elwes): "The endeavour, whereby a thing endeavours to persist in
    its own being, involves no finite time, but an indefinite time."

    Demonstratio (close): *Si enim tempus limitatum involveret quod rei
    durationem determinaret, tum ex sola ipsa potentia qua res existit,
    sequeretur quod res post limitatum illud tempus non posset existere
    sed quod deberet destrui; atqui hoc (per propositionem 4 hujus) est
    absurdum : ergo conatus quo res existit, nullum tempus definitum
    involvit …*

    Mechanisation — the *"nullum … sed"* is the statement's own
    equation, so `tempusIndefinitumInvolvit c` is **by definition**
    `¬ tempusFinitumInvolvit c` (the sive/Volitio pattern; free, not
    priced). What is priced (GAP-46) is the demonstratio's
    reductio premise:
    - `hfinitumDestruit` : a conatus that involved a *finite* time would
      mean the thing is destroyed with **no external cause** — the text's
      *"ex sola ipsa potentia qua res existit … deberet destrui"*;
    - `hexterne` : P3p4's conclusion consumed for the *"atqui hoc (per
      propositionem 4) est absurdum"*.
    Conclusion: `conatus c x → ¬ tempusFinitumInvolvit c`.

    NOT encoded (disclosed): time itself is not modelled — `tempusFinitum
    Involvit` is vocabulary whose content is its name, and no ordering,
    interval or infinity operator exists at this layer. The second half
    of the demonstratio (*"si a nulla externa causa destruatur, eadem
    potentia … existere perget semper"*) is a counterfactual about
    unending existence: **not** encoded, and deliberately **not** stated
    over Pars II's `duratioIndefinita` (D5's *indefinite continuance* is a
    predicate of a thing's duration; P3p8 is a claim about the conatus,
    and equating the two would assert that things actually endure
    indefinitely — which the text denies for modes). Registry row 3p8. -/
theorem prop_38_conatusTempusIndefinitum (x c : Thing)
    (hfinitumDestruit : ∀ y k : Thing, conatus k y → tempusFinitumInvolvit k →
      ∃ e : Thing, destruit e y ∧ ¬ causaExterna e y)
    (hexterne : ∀ e y : Thing, destruit e y → causaExterna e y) :
    conatus c x → tempusIndefinitumInvolvit c := by
  intro hc hf
  obtain ⟨e, hd, hne⟩ := hfinitumDestruit x c hc hf
  exact hne (hexterne e x hd)

/-- **Prop. III.9** — the mind, both in so far as it has clear and
    distinct ideas and in so far as it has confused ideas, endeavours to
    persist in its being for an indefinite period, and is conscious of
    this endeavour (registry row 3p9).

    LA: *Mens tam quatenus claras et distinctas quam quatenus confusas
    habet ideas, conatur in suo esse perseverare indefinita quadam
    duratione et hujus sui conatus est conscia.*
    EN (Elwes): "The mind, both in so far as it has clear and distinct
    ideas, and also in so far as it has confused ideas, endeavours to
    persist in its being for an indefinite period, and of this endeavour
    it is conscious."

    Demonstratio (close): *Mentis essentia ex ideis adæquatis et
    inadæquatis constituitur (ut in propositione 3 hujus ostendimus)
    adeoque (per propositionem 7 hujus) tam quatenus has quam quatenus
    illas habet, in suo esse perseverare conatur idque (per propositionem
    8 hujus) indefinita quadam duratione. Cum autem mens (per
    propositionem 23 partis II) per ideas affectionum corporis necessario
    sui sit conscia, est ergo (per propositionem 7 hujus) mens sui
    conatus conscia. Q.E.D.*

    Mechanisation — three premises, one conclusion:
    - `hconatus` : the mind has a conatus (the P3p3 + P3p7 route: its
      essence is constituted by adequate *and* inadequate ideas);
    - `hindefinitum` : P3p8 consumed (*"per propositionem 8 hujus"*);
    - `hconscius` : 2p23's self-consciousness (*"per ideas affectionum
      corporis necessario sui sit conscia"*) — priced, GAP-40/34's
      family, since no consciousness vocabulary exists below this row.
    Conclusion: `∃ c, conatus c m ∧ tempusIndefinitumInvolvit c ∧
    conscius m c`.

    Scope, stated exactly: the *"tam … quam"* — "both in so far as clear
    and distinct and in so far as confused" — is **not** in the
    conclusion; the conclusion carries only existence, indefiniteness and
    consciousness. The scope lives in `hconatus`, which asserts the
    conatus with no mode qualification, and in the 2p40s partition P3p1
    already prices. **Priced, not derived** (the P3p1 fold-in precedent).
    Textual note: the Latin is *tam … quam*, not *tum … tum* (a brief
    paraphrase had the latter). Registry row 3p9. -/
theorem prop_39_mensConaturIndefinite (m : Thing) (_hm : Mens m)
    (hconatus : ∃ c : Thing, conatus c m)
    (hindefinitum : ∀ c : Thing, conatus c m → tempusIndefinitumInvolvit c)
    (hconscius : ∀ c : Thing, conatus c m → conscius m c) :
    ∃ c : Thing, conatus c m ∧ tempusIndefinitumInvolvit c ∧ conscius m c := by
  obtain ⟨c, hc⟩ := hconatus
  exact ⟨c, hc, hindefinitum c hc, hconscius c hc⟩

/-- **Prop. III.10** — an idea which excludes our body's existence cannot
    be given in our mind, but is contrary thereto (registry row 3p10).

    LA: *Idea quæ corporis nostri existentiam secludit in nostra mente
    dari nequit sed eidem est contraria.*
    EN (Elwes): "An idea, which excludes the existence of our body,
    cannot be postulated in our mind, but is contrary thereto."

    Demonstratio (close): *Quicquid corpus nostrum potest destruere, in
    eodem dari nequit (per propositionem 5 hujus) adeoque neque ejus rei
    idea potest in Deo dari quatenus nostri corporis ideam habet (per
    corollarium propositionis 9 partis II) hoc est (per propositiones 11
    et 13 partis II) ejus rei idea in nostra mente dari nequit … primum
    et præcipuum nostræ mentis conatus est (per propositionem 7 hujus)
    corporis nostri existentiam affirmare atque adeo idea quæ corporis
    nostri existentiam negat, nostræ menti est contraria.*

    Mechanisation — the chain from "an idea in the mind" to "a destroyer
    of the body" is not derivable (it is 2p9c + 2p5, neither mechanised),
    so it travels as one priced premise, and P3p4 supplies the exclusion:
    - `hsecludens` : an idea of the mind that excludes the body's
      existence stands to the body as a destroyer (2p9c/2p5's route);
    - `hexterne` : P3p4 consumed (see the *"per propositionem præcedentem"*
      citation, via P3p5);
    - `hinternum` : an idea belonging to the mind is not an external cause
      of its body — the price that lets the contradiction fire.
    Conclusion: `∀ i, Idea i → pertinetEssentiae i m →
    ¬ secluditExistentiam i c`.

    NOT encoded (disclosed): the *"sed eidem est contraria"* half —
    idea-contrariety. The register has no idea-contrariety relation; the
    account of how one idea is contrary to another is P3p11's scholium
    (quoted row 3p11n), imagination territory of GAP-34/40. Which idea is
    "ours" (2p11/2p13's idea of the body) is not derived either: the body
    is a parameter and the two bridges are relative to it. Registry row
    3p10. -/
theorem prop_310_ideaSecludensCorpus (m c : Thing) (_hm : Mens m) (_hc : Corpus c)
    (hsecludens : ∀ i : Thing, Idea i → pertinetEssentiae i m →
      secluditExistentiam i c → destruit i c)
    (hexterne : ∀ e y : Thing, destruit e y → causaExterna e y)
    (hinternum : ∀ i : Thing, Idea i → pertinetEssentiae i m → ¬ causaExterna i c) :
    ∀ i : Thing, Idea i → pertinetEssentiae i m → ¬ secluditExistentiam i c := by
  intro i hi hper hs
  exact hinternum i hi hper (hexterne i c (hsecludens i hi hper hs))

/-- **Prop. III.11** — whatsoever increases or diminishes, helps or
    hinders the body's power of acting, its idea increases or diminishes,
    helps or hinders the mind's power of thinking (registry row 3p11).

    LA: *Quicquid corporis nostri agendi potentiam auget vel minuit, juvat
    vel coercet, ejusdem rei idea mentis nostræ cogitandi potentiam auget
    vel minuit, juvat vel coercet.*
    EN (Elwes): "Whatsoever increases or diminishes, helps or hinders the
    power of activity in our body, the idea thereof increases or
    diminishes, helps or hinders the power of thought in our mind."

    Demonstratio (whole): *Hæc propositio patet ex propositione 7 partis
    II vel etiam ex propositione 14 partis II.*

    Mechanisation — **near-trivial packaging, labelled as such**
    (TRANSPARENCY rule 8): the demonstratio is a bare citation, so the
    theorem packages ONE §5 bridge (GAP-46) and extracts the statement's
    two directions:
    - `hparallelismus` : for the idea of a thing, the body-side
      power-change and the mind-side power-change are equivalent — the
      power-level reading of 2p7's order-identity, stated as an iff. It
      is strictly stronger than either direction of the conclusion, which
      is why the packaging is not circular; but the statement's content
      is bought, not derived, and the label says so.

    NOT re-derived (disclosed): `prop_27_parallelism` mechanises 2p7 on
    the `CausalWorld` layer (`intelligibleThrough` / `Cause`), which this
    class chain does not extend — so the parallel is priced again here
    rather than imported. `augetPotentiam` / `minuitPotentiam` are D3's
    body-affection power-changes; applying them to an idea and a mind
    folds the text's *"idem de idea et mente"* parallel into one relation
    (disclosed on the field, rows ont3-augetPotentiam /
    ont3-minuitPotentiam). Registry row 3p11. -/
theorem prop_311_potentiaIdea (m c : Thing) (_hm : Mens m) (_hc : Corpus c)
    (hparallelismus : ∀ r i : Thing, Idea i → ideaOf i r →
      (augetPotentiam r c ↔ augetPotentiam i m) ∧
      (minuitPotentiam r c ↔ minuitPotentiam i m)) :
    (∀ r i : Thing, Idea i → ideaOf i r → augetPotentiam r c → augetPotentiam i m) ∧
    (∀ r i : Thing, Idea i → ideaOf i r → minuitPotentiam r c →
      minuitPotentiam i m) := by
  refine ⟨?_, ?_⟩
  · intro r i hi hof hp
    exact (hparallelismus r i hi hof).1.mp hp
  · intro r i hi hof hp
    exact (hparallelismus r i hi hof).2.mp hp

/-- **Prop. III.12** — the mind, as far as it can, endeavours to imagine
    those things which increase or help the body's power of acting
    (registry row 3p12).

    LA: *Mens quantum potest ea imaginari conatur quæ corporis agendi
    potentiam augent vel juvant.*
    EN (Elwes): "The mind, as far as it can, endeavours to conceive those
    things, which increase or help the power of activity in the body."

    Demonstratio (close): *Quamdiu humanum corpus affectum est modo qui
    naturam corporis alicujus externi involvit tamdiu mens humana idem
    corpus ut præsens contemplabitur (per propositionem 17 partis II) …
    atque adeo quamdiu mens ea imaginatur quæ corporis nostri agendi
    potentiam augent vel juvant tamdiu corpus affectum est modis qui
    ejusdem agendi potentiam augent vel juvant (vide postulatum 1 hujus)
    et consequenter (per propositionem 11 hujus) tamdiu mentis cogitandi
    potentia augetur vel juvatur ac proinde (per propositionem 6 vel 9
    hujus) mens quantum potest eadem imaginari conatur. Q.E.D.*

    Mechanisation — the demonstratio's long chain (2p17 + POSTULATUM 1 +
    P3p11 + P3p6/9) is compressed into one priced premise, because none
    of its links is in the register:
    - `hconatus` : the mind has a conatus — P3p6/P3p9 consumed (the
      demonstratio's own *"per propositionem 6 vel 9 hujus"*);
    - `hdirectio` : that conatus is directed at imagining each
      power-increasing affection — the priced bridge (GAP-46), carrying
      the 2p17/Post. 1/3p11 content.
    Conclusion: `∃ k, conatus k m ∧ ∀ x, augetPotentiam x c →
    conatusAdImaginandum k x`.

    NOT encoded (disclosed): *"quantum potest"* is ungraded (as in P3p6).
    POSTULATUM 1 (the body is affectable in ways that raise or lower its
    power) is not in the register — GAP-41's physical machinery — so
    `augetPotentiam x c` is a free antecedent; 2p17's imagination
    machinery is GAP-34/40's. Registry row 3p12. -/
theorem prop_312_mensImaginariConatur (m c : Thing) (_hm : Mens m) (_hc : Corpus c)
    (hconatus : ∃ k : Thing, conatus k m)
    (hdirectio : ∀ k : Thing, conatus k m → ∀ x : Thing, augetPotentiam x c →
      conatusAdImaginandum k x) :
    ∃ k : Thing, conatus k m ∧ ∀ x : Thing, augetPotentiam x c →
      conatusAdImaginandum k x := by
  obtain ⟨k, hk⟩ := hconatus
  exact ⟨k, hk, fun x hx => hdirectio k hk x hx⟩

/-- **Prop. III.13** — when the mind imagines things that diminish or
    hinder the body's power of acting, it endeavours as far as it can to
    remember things which exclude the existence of those things
    (registry row 3p13).

    LA: *Cum mens ea imaginatur quæ corporis agendi potentiam minuunt vel
    coercent, conatur quantum potest rerum recordari quæ horum
    existentiam secludunt.*
    EN (Elwes): "When the mind conceives things which diminish or hinder
    the body's power of activity, it endeavours, as far as possible, to
    remember things which exclude the existence of the first-named
    things."

    Demonstratio (close): *Quamdiu mens quicquam tale imaginatur tamdiu
    mentis et corporis potentia minuitur vel coercetur (ut in præcedenti
    propositione demonstravimus) et nihilominus id tamdiu imaginabitur
    donec mens aliud imaginetur quod hujus præsentem existentiam secludat
    (per propositionem 17 partis II) … quodque adeo mens (per
    propositionem 9 hujus) quantum potest imaginari vel recordari
    conabitur. Q.E.D.*

    Mechanisation — same shape as P3p12, mirrored on the diminishing side:
    - `hconatus` : P3p9 consumed (*"per propositionem 9 hujus"*);
    - `hdirectio` : the priced bridge (GAP-46): for each
      power-diminishing affection the mind's conatus targets some thing
      whose existence excludes it — carrying 2p17's *donec* step.
    Conclusion: `∃ k, conatus k m ∧ ∀ x, minuitPotentiam x c →
    ∃ y, secluditExistentiam y x ∧ conatusAdRecordandum k y`.

    NOT encoded (disclosed): the *"donec"* — "until the mind imagines
    something else" — is a temporal/until structure the register does not
    have (the same family as P3p8's unmodelled time); `recordari` and
    `imaginari` are two target relations with no stated interrelation.
    The corollary (*"mens ea imaginari aversatur quæ … potentiam
    minuunt"*, row 3p13c) and the scholium (love/hate as
    *lætitia/tristitia concomitante idea causæ externæ*, row 3p13n) are
    registered as quoted-not-formalised rows — the affects they name are
    defined in the text's own definitions, after P3p59. Registry row
    3p13. -/
theorem prop_313_mensRecordariConatur (m c : Thing) (_hm : Mens m) (_hc : Corpus c)
    (hconatus : ∃ k : Thing, conatus k m)
    (hdirectio : ∀ k : Thing, conatus k m → ∀ x : Thing, minuitPotentiam x c →
      ∃ y : Thing, secluditExistentiam y x ∧ conatusAdRecordandum k y) :
    ∃ k : Thing, conatus k m ∧
      ∀ x : Thing, minuitPotentiam x c →
        ∃ y : Thing, secluditExistentiam y x ∧ conatusAdRecordandum k y := by
  obtain ⟨k, hk⟩ := hconatus
  exact ⟨k, hk, fun x hx => hdirectio k hk x hx⟩

end Ethica.Pars3
