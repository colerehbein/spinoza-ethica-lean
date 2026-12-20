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

/-! ## The P3p6 commitment — given ONE home

  P3p6's demonstratio moves from *"neque ulla res aliquid in se habet a quo
  possit destrui"* through *"contra ei omni quod ejusdem existentiam potest
  tollere, opponitur"* to *"adeoque quantum potest et in se est, in suo esse
  perseverare conatur"*. The step that no register at this class chain's
  layer supplies is the last: that a mode's determinate expression of the
  divine power IS a striving. `prop_34_potentiaEssentia` (1p34) is mechanised
  in Pars I and says it of GOD; extending it to modes is the irreducibly new
  commitment of Part III.

  It is stated ONCE, here, as a named predicate — not copied into each
  consumer's signature as a private hypothesis. `prop_36` consumes `hcomm : ∀ y, ∃ c, ConatusExOppositione y c` and
  `prop_37` consumes the same predicate at the specific `c`, so there is one
  statement of the price in the file and one row (3p6c) in the register.
  `docs/auxiliary_axioms.md` carries it as a **candidate** (§III.F), not as
  an axiom: promoting it to a `Pars3World` field would be a Section III
  addition riding along inside a feature commit, which TRANSPARENCY rule 2
  forbids, and its antecedent assembly (opposition from P3p4) is still being
  narrowed. -/

/-- `ConatusExOppositione x` : "`x`'s determinate expression of the divine
    power, together with its being set against everything that could destroy
    it, is its striving" — **the P3p6 commitment, one home**. P3p6's
    *"adeoque quantum potest et in se est, in suo esse perseverare conatur"*
    read as an implication whose antecedents are the two clauses the
    demonstratio actually establishes (*exprimunt* per 1p25c/1p34, and
    *opponitur* per the *sed contra* clause).

    Kept a `def` over the vocabulary rather than a class field so that no
    constraint is committed on `Pars3World` (the D18 pattern holds) and so
    that the commitment is VISIBLE as an antecedent-shaped price rather than
    invisible as a field reading. The measure *"quantum potest et in se
    est"* is not in this antecedent: it lives in `conatus`'s name, ungraded,
    exactly as before (row ont3-conatus) — this fix changes the derivation
    shape, not the measure. Registry row 3p6c. -/
def ConatusExOppositione (x c : Thing) : Prop :=
  exprimitPotentiam x → (∀ d : Thing, destruit d x → opponitur x d) →
    conatus c x

/-- **Prop. III.6** — everything, in so far as in it lies, endeavours to
    persist in its own being. **The hinge of Part III** (registry row
    3p6).

    LA: *Unaquæque res quantum in se est, in suo esse perseverare
    conatur.*
    EN (Elwes): "Everything, in so far as it is in itself, endeavours to
    persist in its own being."

    Demonstratio (whole, the arc this encoding follows): *Res enim
    singulares modi sunt quibus Dei attributa certo et determinato modo
    exprimuntur (per corollarium propositionis 25 partis I) hoc est (per
    propositionem 34 partis I) res quæ Dei potentiam qua Deus est et agit,
    certo et determinato modo exprimunt neque ulla res aliquid in se habet
    a quo possit destrui sive quod ejus existentiam tollat (per
    propositionem 4 hujus) sed contra ei omni quod ejusdem existentiam
    potest tollere, opponitur (per propositionem praecedentem) adeoque
    quantum potest et in se est, in suo esse perseverare conatur. Q.E.D.*

    Mechanisation — the demonstratio's own clauses, term by term (the
    GAP-46 process rule: inventory the relational vocabulary BEFORE pricing
    a leap):

    | demonstratio clause | Lean | status |
    |---|---|---|
    | *res singulares modi sunt … exprimuntur* | `hres : ResSingularis x` + `hexprAttributi : ∃ a, Attribute a g ∧ exprimit x a` | premise (1p25c, now stated with the RELATION `exprimit`, row `ont-exprimit`/`1p25c-exprimit`) |
    | *exprimunt* (1p34 applied to modes) | `hpotentiaExprimit` | §5 bridge (GAP-48): what the thing expresses is the divine power; consumes `expressesEternalEssence a` (Def. VI's leg — 1p34 substitutes the divine ESSENCE for the power) |
    | *exprimunt* → `exprimitPotentiam x` | **DERIVED** | the unary predicate is now a conclusion, not a premise |
    | *neque ulla res … a quo possit destrui* | `hessentia : ¬ destruit x x` | P3p4's premise, reused |
    | *per propositionem 4 hujus* | `hexterne` | **P3p4 CONSUMED** |
    | *sed contra ei omni … opponitur* | `opponitur` + `hopponit` | new field, ont3-opponitur; the step is a premise (see below) |
    | *adeoque … perseverare conatur* | `hcomm : ConatusExOppositione x c` | THE commitment, one home |

    **Change in commit 3 — steps 1–2 re-attempted with the relation in
    hand.** Before, `hexprimit : ∀ y, ResSingularis y → exprimitPotentiam
    y` asserted of *every* singular thing that it expresses the divine
    power: a universal factual premise standing in for 1p25c + 1p34. Now
    step 1 is stated with the relation the corollary actually uses
    (`exprimit x a` for an attribute `a` of God) and step 2 is the 1p34
    substitution at `x`, and `exprimitPotentiam x` is DERIVED between
    them. No premise of the signature any more quantifies a power claim
    over all singular things; the only universally quantified premises
    left are laws the demonstratio itself cites (`hexterne` = P3p4,
    `hopponit` = the *sed contra*, `hcomm` = the one commitment).

    **Net premise count across that change: 6 → 7** (the one universal
    `hexprimit` retired; `hexprAttributi` and `hpotentiaExprimit` added),
    and **strength at `x` unchanged** — both new premises are stated at
    `x` alone, exactly where the old universal was instantiated. The
    review fix then adds `hg`, taking the count 7 → 8; `hg` is the
    God-typing premise (1p14 discharges it), not a demonstratio step.

    What is DERIVED and what is not — stated exactly. The antecedent
    `∀ d, destruit d x → opponitur x d` is ASSEMBLED here from three
    independent premises: that `x` is a singular thing (`hres`, P3p6's *res
    singulares*), that nothing
    destroys itself (`hessentia`), and that every destroyer of a mode is
    external (`hexterne`, i.e. P3p4's conclusion consumed). Before this fix
    the antecedent was a bare restatement of P3p4 and the theorem was a
    single instantiation of `hconatus` with nothing in between
    (`prop_36`'s earlier review note said so; that note is superseded by
    this one). Now the assembled antecedent is fed to ONE principled
    commitment whose antecedent mentions *opposition* and *power* — the two
    words the demonstratio actually uses.

    **What still fails, precisely.** Two things, neither dressed up:
    (1) `hopponit` — the step from "every possible destroyer is external"
    to "`x` is set against every such destroyer" — is NOT derivable and is
    not claimed to be. The text does not derive it either: *"sed contra ei
    omni … opponitur"* is the demonstratio's own asserted contrast, and
    *opponitur* has no definition anywhere in Part III. It travels as a
    premise about the register's relation rather than as a hypothesis
    standing in for a missing relation. (2) `quantum potest et in se est`
    remains UNGRADED: no degree-of-power measure exists at this layer, so
    the conclusion is `∃ c, conatus c x` and the measure lives in the
    primitive's name (ont3-conatus). It is not dropped — it was never
    formalised, and this fix does not pretend otherwise.

    Satisfiability note: `ConatusExOppositione` is a `def`, not a field, so
    the witness world is unaffected by it (all 48 fields `False`); a world
    where it fails is a world with `exprimitPotentiam` true and `conatus`
    everywhere false, which the witness already is. **Instantiated
    non-vacuously** in `Ethica/Pars3/Models/ExpressionWitness`
    (`witness_3p6`), on a world where `exprimit` is inhabited.

    **`hg : IsGod g` — the fidelity fix (review of `eafd37c`).** The
    premise `hexprAttributi : ∃ a, Attribute a g ∧ exprimit x a` took an
    ARBITRARY `g`, and `Attribute a s := Substance s ∧
    intellectPerceivesAsEssence s a` — so as encoded, the step said
    "modes express SOME SUBSTANCE's attributes", not God's. 1p25c is
    about *Dei attributa*; the demonstratio's *per corollarium
    propositionis 25 partis I* cites exactly that corollary. `hg` now
    constrains `g` to God. It is discharged in the intended setting by
    1p14 (`prop_14_onlyGodIsSubstance` / `god_unique`: any `IsGod` IS
    God), so it adds no new demonstratio step — it forbids the
    any-substance reading that was previously admissible.

    `hg` is also LOAD-BEARING in the proof, not decoration: it supplies
    the Def. VI clause `expressesEternalEssence a` that the step-2
    bridge consumes (`hg.2.2.2 a hattr`), which is why
    `hpotentiaExprimit` now takes that clause as an antecedent. 1p34
    (*"Dei potentia est ipsa ipsius essentia"*) substitutes the divine
    ESSENCE for the divine power, so the bridge should be stated over
    an attribute that expresses the eternal essence, not over bare
    attributeship. The added antecedent is automatically discharged
    when `hg` holds, so the theorem's strength at `x` is UNCHANGED.
    Registry row 3p6; commitment row 3p6c. -/
theorem prop_36_unaquaequeResConatur (x g : Thing)
    (hres : ResSingularis x)
    (hessentia : ¬ destruit x x)
    (hexterne : ∀ e y : Thing, destruit e y → causaExterna e y)
    (hopponit : ∀ y : Thing, ResSingularis y →
      (∀ e : Thing, destruit e y → causaExterna e y) → ¬ destruit y y →
      ∀ d : Thing, destruit d y → opponitur y d)
    (hg : IsGod g)
    (hexprAttributi : ∃ a : Thing, Attribute a g ∧ exprimit x a)
    (hpotentiaExprimit : ∀ a : Thing, Attribute a g →
      expressesEternalEssence a → exprimit x a → exprimitPotentiam x)
    (hcomm : ∀ y : Thing, ∃ c : Thing, ConatusExOppositione y c) :
    ∃ c : Thing, conatus c x := by
  obtain ⟨c, hc⟩ := hcomm x
  obtain ⟨a, hattr, hexpr⟩ := hexprAttributi
  exact ⟨c, hc (hpotentiaExprimit a hattr (hg.2.2.2 a hattr) hexpr)
    (hopponit x hres (fun e => hexterne e x) hessentia)⟩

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
    states identities as biconditionals. **Re-attempted on review so that
    the two directions are no longer bare converses** — the earlier version
    took `hconatusEssentia` and `hessentiaConatus` as exact converses, i.e.
    as a premise-pair that WAS the conclusion, and said so:

    - **`←` (essence ⇒ conatus) is now DERIVED**, from P3p6's one
      commitment (`hcomm : ConatusExOppositione x c`, the same predicate
      `prop_36` consumes — not a private copy) plus two premises the
      demonstratio supplies: an actual essence expresses the divine power
      determinately (*"ex data cujuscunque rei essentia quædam necessario
      sequuntur"*, 1p36, read through 1p34 — `hessentiaExprimit`) and the
      thing is set against whatever could destroy it (`hopponit`, P3p6's
      own clause). So: actual essence ⇒ expresses power ⇒ (P3p6's
      commitment) a conatus.
    - **`→` (conatus ⇒ actual essence) remains ONE hypothesis**
      (`hconatusEssentia`) — the *"nihil est præter"* direction, "nothing
      more than the essence". It is still assumed, and the honest
      formulation the reviewer asked for applies to it alone: this
      direction is a premise whose content is that half of the quantified
      claim. It is NOT the converse of the derived direction any more: the
      derived direction goes through `exprimitPotentiam` and `opponitur`
      and does not mention `estActualisEssentia`'s converse.

    So the biconditional is half derived, half assumed, and which half is
    which is visible in the signature. A fully derived `→` would need 1p29's
    *"res … aliud non possunt quam id quod ex determinata earum natura
    necessario sequitur"* in the register at this class chain's layer, which
    it is not (GAP-46).

    NOT consumed (disclosed): 1p36 and 1p29 (*ex data essentia quædam
    necessario sequuntur*) are not invoked — their register form
    (`sequiturAbsolutaNatura`) lives on the Pars I causal layer, which
    this class chain does not extend, and as in the 2p7c corollary the
    derivation holds without them. *"potentia sive conatus"* is the
    text's own sive-identity and is carried by the two names, not by a
    third relation. Registry row 3p7. -/
theorem prop_37_conatusEstEssentia (x c : Thing)
    (hcomm : ConatusExOppositione x c)
    (hopponit : ∀ y : Thing, ∀ d : Thing, destruit d y → opponitur y d)
    (hessentiaExprimit : ∀ y k : Thing, estActualisEssentia k y →
      exprimitPotentiam y)
    (hconatusEssentia : ∀ y k : Thing, conatus k y → estActualisEssentia k y) :
    conatus c x ↔ estActualisEssentia c x :=
  ⟨hconatusEssentia x c, fun he => hcomm (hessentiaExprimit x c he) (hopponit x)⟩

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
    minuunt"*, row 3p13c) is now mechanised as
    `prop_313c_mensAversatur` below (the missing relation `aversatur`
    was added, D26); the scholium (love/hate as
    *lætitia/tristitia concomitante idea causæ externæ*, row 3p13n) is
    registered as a quoted-not-formalised row — the affects it names are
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

/-- **Prop. III.13, Corollary** — the mind shrinks from imagining those
    things which diminish or constrain its own and the body's power of
    acting (registry row 3p13c).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is a three-line application of the §5 bridge `haversio`:
    `prop_313_mensRecordariConatur` yields `k` with `conatus k m` and, for
    each power-diminishing `x`, an excluder `y` with
    `conatusAdRecordandum k y`; `haversio` then gives `aversatur m x`
    directly. `haversio` is strictly STRONGER than the corollary needs: its
    signature yields `aversatur m x` for ANY `x` once some excluder `y` and
    recall-conatus `k` exist, independently of `minuitPotentiam`. The
    conclusion is therefore a near-immediate instance of the bridge, not a
    derivation from the register.

    LA: *Hinc sequitur quod mens ea imaginari aversatur quæ ipsius et
    corporis potentiam minuunt vel coercent.*
    EN (Elwes): "Hence it follows that the mind shrinks from conceiving
    those things, which diminish or hinder the power of acting of the
    body."

    Demonstratio: none — the text says *"Hinc sequitur"*, a corollary of
    P3p13.

    Mechanisation: the corollary CONSUMES `prop_313_mensRecordariConatur`
    (P3p13's conclusion: for each power-diminishing affection, the mind's
    conatus is directed at recalling some thing that excludes its
    existence) and adds ONE priced bridge (GAP-46):
    - `haversio` : the mind's endeavour to recall what excludes `x` IS its
      shrinking from `x` — the from-side of the same conatus. P3p13
      states the recall side (`conatusAdRecordandum`), the corollary the
      aversion side (`aversatur m x`); the register relates the two by
      nothing, and the text's *"hinc sequitur"* is the inference that
      makes them faces of one endeavour. Priced, not derived.
    Conclusion: `∀ x, minuitPotentiam x c → aversatur m x`.

    NOT encoded (disclosed): the *imaginari* complement — the mind
    shrinks from IMAGINING those things, not from the things; the
    `aversatur` field folds the infinitive into its reading (see the
    field's disclosure in `Ethica/Pars1/Definitions.lean`). The
    corollary's *vel coercent* half is `minuitPotentiam`'s own reading
    (D3: *"minuitur … coercetur"*), not a second predicate. The text's
    own definition of the noun (AFFECTUUM DEFINITIONES IX, *"Aversio est
    tristitia concomitante idea alicujus rei quæ per accidens causa est
    tristitiæ"*) is now encoded as `Aversio a := Tristitia a ∧ ∃ y,
    causaPerAccidens y a` (row 3ad9) — an affect-instance predicate, NOT
    the relation `aversatur m x`, and no register statement ties the two
    (the *concomitante idea* side is not encoded; disclosed at GAP-55).
    Registry row 3p13c. -/
theorem prop_313c_mensAversatur (m c : Thing) (_hm : Mens m) (_hc : Corpus c)
    (hconatus : ∃ k : Thing, conatus k m)
    (hdirectio : ∀ k : Thing, conatus k m → ∀ x : Thing, minuitPotentiam x c →
      ∃ y : Thing, secluditExistentiam y x ∧ conatusAdRecordandum k y)
    (haversio : ∀ k x y : Thing, conatus k m → secluditExistentiam y x →
      conatusAdRecordandum k y → aversatur m x) :
    ∀ x : Thing, minuitPotentiam x c → aversatur m x := by
  intro x hx
  obtain ⟨k, hk, h⟩ := prop_313_mensRecordariConatur m c _hm _hc hconatus hdirectio
  obtain ⟨y, hy, hr⟩ := h x hx
  exact haversio k x y hk hy hr

/-! ## P3p14–P3p23 — the affect-mechanics arc: association, accidental
    causes, resemblance, past/future imagination, and the affects that
    follow another's

  Textual verification (the brief-vs-text discipline, applied before
  encoding). The markers were read off `texts/ethica3_la.txt` directly;
  the arc P3p14–P3p23 is TEN propositions, and the standard reading's
  "ambition and envy" do **not** belong to it — *invidia* is affect
  definition XXIII and P3p24's scholium territory (row 3p24n), *ambitio* is
  definition XLIV and P3p29s/P3p31c territory. The brief also omitted
  P3p17 (ambivalence, *"eandem odio habebimus et simul amabimus"*), which
  IS in the run. Encoding follows the text.

  Structure of the run: P3p14 gives association (two affects once felt
  together); P3p15 the accidental cause; P3p16 resemblance as a route to
  love/hate; P3p17 the two together (vacillation); P3p18 the past/future
  image; P3p19–P3p20 the love/hate pair on imagining destruction or
  preservation; P3p21–P3p23 the affects of imagined others (the beloved's
  joy/pain, the cause of the beloved's joy, the hated one's pain).

  Every priced step is GAP-47 (the sibling of GAP-45/46). Sixteen new
  `Pars3World` fields carry the arc's relational vocabulary — each one a
  word in the demonstrationes with no field before this block, which is
  precisely the GAP-46 process rule added after `opponitur` went missing
  (a cited step that will not mechanise is EITHER a missing commitment OR
  a missing relation; only the first is a §5 hypothesis). No Section III
  entry is added: the fields are unconstrained vocabulary, the ties are
  §5 hypotheses. -/

/-- **Prop. III.14** — if the mind has once been affected by two affects
    at the same time, it will, whenever it is afterwards affected by one
    of them, be also affected by the other (registry row 3p14).

    LA: *Si mens duobus affectibus simul affecta semel fuit, ubi postea
    eorum alterutro afficietur, afficietur etiam altero.*
    EN (Elwes): "If the mind has once been affected by two emotions at the
    same time, it will, whenever it is afterwards affected by one of
    these two, be also affected by the other."

    Demonstratio (whole): *Si corpus humanum a duobus corporibus simul
    affectum semel fuit, ubi mens postea eorum alterutrum imaginatur,
    statim et alterius recordabitur (per propositionem 18 partis II). At
    mentis imaginationes magis nostri corporis affectus quam corporum
    externorum naturam indicant (per corollarium II propositionis 16
    partis II) : ergo si corpus et consequenter mens (vide definitionem 3
    hujus) duobus affectibus semel affecta fuit, ubi postea eorum
    alterutro afficietur, afficietur etiam altero. Q.E.D.*

    Mechanisation — the demonstratio's two moves, one bridge each, in the
    order the text makes them:
    - `hrecordatio` : 2p18's association (*"statim et alterius
      recordabitur"*) — being affected by one, the mind recalls the other.
      The *statim* is the association machinery the register does not have
      (GAP-34), so the step is bought;
    - `haffectusExRecordatione` : 2p16c2 + D3 (*"mentis imaginationes
      magis nostri corporis affectus … indicant"*) — recalling is a bodily
      affection, hence the mind is affected by the recalled thing.
    Conclusion: `afficiturMente m b`.

    Honest strength note: the conclusion is one step from each bridge; the
    theorem's content IS their composition, and it is not derived from the
    causal layer. What is NOT done, deliberately: the temporal structure
    (*simul*, *semel*, *postea*) is not faked with a fake operator. It is
    carried by `simulAffecta`'s name (see the field doc, which discloses
    all three markers), and *postea* enters the theorem as the separate
    premise that the second affection has already occurred.

    Not encoded (disclosed): *duobus corporibus simul affectum* — the
    body-side of 2p18's association. The theorem is stated at the mind's
    level (D3's *consequenter mens*), because the register's body-side
    machinery is GAP-41's and the proposition's claim is about affects.
    No corollary or scholium at P3p14 (verified in the text). Registry row
    3p14. -/
theorem prop_314_associatioAffectuum (m a b : Thing)
    (hsimul : simulAffecta m a b)
    (hafficitur : afficiturMente m a)
    (hrecordatio : ∀ (m' a' b' : Thing), simulAffecta m' a' b' →
      afficiturMente m' a' → recordatur m' b')
    (haffectusExRecordatione : ∀ (m' b' : Thing), recordatur m' b' →
      afficiturMente m' b') :
    afficiturMente m b :=
  haffectusExRecordatione m b (hrecordatio m a b hsimul hafficitur)

/-- **Prop. III.15** — anything can be the accidental cause of pleasure,
    pain, or desire (registry row 3p15).

    LA: *Res quæcunque potest esse per accidens causa lætitiæ, tristitiæ
    vel cupiditatis.*
    EN (Elwes): "Anything can, accidentally, be the cause of pleasure,
    pain, or desire."

    Demonstratio (whole): *Ponatur mens duobus affectibus simul affici,
    uno scilicet qui ejus agendi potentiam neque auget neque minuit et
    altero qui eandem vel auget vel minuit (vide postulatum 1 hujus). Ex
    præcedenti propositione patet quod ubi mens postea illo a sua vera
    causa quæ (per hypothesin) per se ejus cogitandi potentiam nec auget
    nec minuit, afficietur, statim et hoc altero qui ipsius cogitandi
    potentiam auget vel minuit hoc est (per scholium propositionis 11
    hujus) lætitia vel tristitia afficietur atque adeo illa res non per se
    sed per accidens causa erit lætitiæ vel tristitiæ. Atque hac eadem via
    facile ostendi potest rem illam posse per accidens causam esse
    cupiditatis. Q.E.D.*

    Mechanisation — the demonstratio's *Ponatur* (POSTULATUM 1 supplies
    the neutral affection, the text's own citation) plus three priced
    steps, no one of which is the conclusion:
    - `htranslatio` : P3p14 CONSUMED as a premise (*"ex præcedenti
      propositione patet"*) — the proved theorem's conclusion reused, the
      `prop_249`/`prop_35` pattern, not re-priced;
    - `haffectusExPotentia` : the P3p11s step (*"hoc est per scholium
      propositionis 11 hujus lætitia vel tristitia afficietur"*) — a
      mind-affection that raises or lowers power IS a joy or a sadness;
    - `haccidentale` : the *"non per se sed per accidens causa erit"*
      inference — a neutral, associationally linked thing is an accidental
      cause. This is the proposition's distinctive conferral and is BOUGHT,
      not defined: `causaPerAccidens` is a bare field with no constraint
      tying it to association (the 2p49 option-(a) refusal), so if the
      field were defined as "neutral and once conjoined", P3p15 would be
      true by abbreviation.
    Conclusion: `∃ a, (Laetitia a ∨ Tristitia a) ∧ causaPerAccidens x a`.

    Not encoded (disclosed): the *cupiditatis* limb. The text derives it
    with *"hac eadem via facile ostendi potest"* — an asserted parallel,
    no argument given; `Cupiditas` is D1's essence-determined-to-act
    (row 3ad1), whose link to a neutral accidental cause is not in the
    register. The *lætitiæ vel tristitiæ* limb is mechanised and the third
    is registered as unformalised at row 3p15 rather than silently dropped.

    Corollary and scholium (verified present at P3p15): rows 3p15c and
    3p15n, deferred with verbatim anchors. 3p15c (love/hate a thing merely
    contemplated with joy/pain) is the step `prop_316` consumes as
    `htranslatioSimilitudinis`' tail; 3p15n (*sympathia*/*antipathia*) is
    quoted. Registry row 3p15. -/
theorem prop_315_resPerAccidensCausa (m x y : Thing)
    (hsimul : simulAffecta m x y)
    (hneutra : ¬ augetPotentiam x m ∧ ¬ minuitPotentiam x m)
    (haugmentum : augetPotentiam y m ∨ minuitPotentiam y m)
    (hafficitur : afficiturMente m x)
    (htranslatio : ∀ (m' x' y' : Thing), simulAffecta m' x' y' →
      afficiturMente m' x' → afficiturMente m' y')
    (haffectusExPotentia : ∀ (m' y' : Thing), afficiturMente m' y' →
      (augetPotentiam y' m' ∨ minuitPotentiam y' m') →
      ∃ a : Thing, Laetitia a ∨ Tristitia a)
    (haccidentale : ∀ (x' a : Thing), (¬ augetPotentiam x' m ∧
      ¬ minuitPotentiam x' m) → (Laetitia a ∨ Tristitia a) →
      causaPerAccidens x' a) :
    ∃ a : Thing, (Laetitia a ∨ Tristitia a) ∧ causaPerAccidens x a := by
  obtain ⟨a, ha⟩ := haffectusExPotentia m y
    (htranslatio m x y hsimul hafficitur) haugmentum
  exact ⟨a, ha, haccidentale x a hneutra ha⟩

/-- **Prop. III.16** — solely from the fact that we imagine a thing to have
    something similar to an object that is wont to affect the mind
    pleasurably or painfully, we shall love or hate it, even though the
    point of resemblance be not the efficient cause of the affect
    (registry row 3p16).

    LA: *Ex eo solo quod rem aliquam aliquid habere imaginamur simile
    objecto quod mentem lætitia vel tristitia afficere solet, quamvis id
    in quo res objecto est similis, non sit horum affectuum efficiens
    causa, eam tamen amabimus vel odio habebimus.*
    EN (Elwes): "Simply from the fact that we conceive, that a given
    object has some point of resemblance with another object which is wont
    to affect the mind pleasurably or painfully, although the point of
    resemblance be not the efficient cause of the said emotions, we shall
    still regard the first-named object with love or hate."

    Demonstratio (whole): *Id quod simile est objecto, in ipso objecto
    (per hypothesin) cum affectu lætitiæ vel tristitiæ contemplati sumus
    atque adeo (per propositionem 14 hujus) cum mens ejus imagine
    afficietur, statim etiam hoc vel illo afficietur affectu et
    consequenter res quam hoc idem habere percipimus, erit (per
    propositionem 15 hujus) per accidens lætitiæ vel tristitiæ causa
    adeoque (per præcedens corollarium) quamvis id in quo objecto est
    similis, non sit horum affectuum causa efficiens, eam tamen amabimus
    vel odio habebimus. Q.E.D.*

    Mechanisation — the chain the text spells out (3p14 → 3p15 → 3p15c),
    as one bridge for the transfer plus the corollary's own step:
    - `htranslatioSimilitudinis` : resemblance transfers the accidental
      causality from the resembled object to the resembling thing. This
      compresses P3p14's association (via the resemblance, the mind is
      affected by the same affect) and P3p15's conferral; both are priced
      at their own rows (3p14, 3p15) and neither is derivable from the
      register's imagination vocabulary (GAP-34);
    - `hamor` / `hodium` : 3p15c consumed — an accidental cause of joy is
      loved, of pain is hated. Two hypotheses, not one, because the text's
      corollary names the two directions and the affects are distinct
      primitives (`Amor`/`Odium`, no sign relation).
    Conclusion: `Amor m x ∨ Odium m x` — a disjunction the premises do not
    individually give.

    Honest strength note: the *"ex eo solo"* is what the theorem buys. The
    resemblance route is the ONLY antecedent in the statement (there is no
    further premise about `o` beyond the affect it is wont to carry), so
    the proposition's contingency claim—that *anything* can be so
    transferred—rests on `htranslatioSimilitudinis`, quoted with its GAP-33
    neighbour disclosed below.

    Not encoded (disclosed): *"quod mentem lætitia vel tristitia afficere
    solet"* — the *solet* (is wont to) is a habitual/iterated modality with
    no field; the theorem takes the affect as given. Which aspect the
    resemblance consists in is not modelled (`similis` is one unanalysed
    relation, disclosed on the field). This is the imagination's
    contingency without a contingency operator: GAP-33's vocabulary is
    world-indexed and unavailable under the D10/Pars3 hub (D16 deferred
    the modal hub) — the route is priced, not built. Registry row 3p16. -/
theorem prop_316_similitudoAmorOdium (m x o : Thing)
    (hsimilis : similis x o)
    (haffectusObjecti : ∃ a : Thing, (Laetitia a ∨ Tristitia a) ∧
      causaPerAccidens o a)
    (htranslatioSimilitudinis : ∀ (x' o' : Thing), similis x' o' →
      (∃ a : Thing, (Laetitia a ∨ Tristitia a) ∧ causaPerAccidens o' a) →
      ∃ b : Thing, (Laetitia b ∨ Tristitia b) ∧ causaPerAccidens x' b)
    (hamor : ∀ (m' x' : Thing) (a : Thing), causaPerAccidens x' a →
      Laetitia a → Amor m' x')
    (hodium : ∀ (m' x' : Thing) (a : Thing), causaPerAccidens x' a →
      Tristitia a → Odium m' x') :
    Amor m x ∨ Odium m x := by
  obtain ⟨b, hb, hc⟩ := htranslatioSimilitudinis x o hsimilis haffectusObjecti
  rcases hb with hl | ht
  · exact Or.inl (hamor m x b hc hl)
  · exact Or.inr (hodium m x b hc ht)

/-- **Prop. III.17** — if we imagine a thing that is wont to affect us
    painfully to have something similar to another thing that is wont to
    affect us with an equally great joy, we shall hate and at the same time
    love it (registry row 3p17).

    LA: *Si rem quæ nos tristitiæ affectu afficere solet, aliquid habere
    imaginamur simile alteri quæ nos æque magno lætitiæ affectu solet
    afficere, eandem odio habebimus et simul amabimus.*
    EN (Elwes): "If we conceive that a thing, which is wont to affect us
    painfully, has any point of resemblance with another thing which is
    wont to affect us with an equally strong emotion of pleasure, we shall
    hate the first-named thing, and at the same time we shall love it."

    Demonstratio (whole): *Est enim (per hypothesin) hæc res per se
    tristitiæ causa et (per scholium propositionis 13 hujus) quatenus
    eandem hoc affectu imaginamur, eandem odio habemus et quatenus
    præterea aliquid habere imaginamur simile alteri quæ nos æque magno
    lætitiæ affectu afficere solet, æque magno lætitiæ conamine amabimus
    (per propositionem præcedentem) atque adeo eandem odio habebimus et
    simul amabimus. Q.E.D.*

    Mechanisation — the two routes are DIFFERENT routes, which is why the
    conjunction is not a restatement of either:
    - `hodiumPerSe` : the thing is a *per se* cause of sadness, and 3p13s's
      naming gives hate (*"quatenus eandem hoc affectu imaginamur, eandem
      odio habemus"*);
    - `hamorPerSimilitudinem` : P3p16 CONSUMED for the resemblance route
      (*"per propositionem præcedentem"*), which yields love of the same
      thing.
    Conclusion: `Amor m x ∧ Odium m x` — the same `x` on both sides.

    Not encoded (disclosed): *"æque magno … affectu"* — the EQUALITY of
    intensity. The register has no affect-magnitude measure; the theorem
    takes the resemblance-route affect as given and drops the quantitative
    comparison (the same ungraded family as *quantum in se est* /
    *quantum potest*, disclosed at GAP-46 and carried to GAP-47). *solet*
    again unencoded.

    Scholium (verified): row 3p17n, deferred — *animi fluctuatio*, whose
    text explicitly links it to *dubitatio* (*"nec animi fluctuatio et
    dubitatio inter se differunt nisi secundum majus et minus"*), needing
    both a vacillation relation and the doubt machinery P3p18's note also
    wants. Registry row 3p17. -/
theorem prop_317_amorEtOdiumSimul (m x o : Thing)
    (htristitia : ∃ a : Thing, Tristitia a ∧ causaPerSe x a)
    (hsimilis : similis x o)
    (hlaetitiaObjecti : ∃ b : Thing, Laetitia b ∧ causaPerAccidens o b)
    (hodiumPerSe : ∀ (m' x' : Thing) (a : Thing), Tristitia a →
      causaPerSe x' a → Odium m' x')
    (hamorPerSimilitudinem : ∀ (m' x' o' : Thing), similis x' o' →
      (∃ b : Thing, Laetitia b ∧ causaPerAccidens o' b) → Amor m' x') :
    Amor m x ∧ Odium m x := by
  refine ⟨hamorPerSimilitudinem m x o hsimilis hlaetitiaObjecti, ?_⟩
  obtain ⟨a, ht, hc⟩ := htristitia
  exact hodiumPerSe m x a ht hc

/-- **Prop. III.18** — a man is as much affected pleasurably or painfully
    by the image of a thing past or future as by the image of a thing
    present (registry row 3p18).

    LA: *Homo ex imagine rei præteritæ aut futuræ eodem lætitiæ et
    tristitiæ affectu afficitur ac ex imagine rei præsentis.*
    EN (Elwes): "A man is as much affected pleasurably or painfully by the
    image of a thing past or future as by the image of a thing present."

    Demonstratio (close): *Quamdiu homo rei alicujus imagine affectus est,
    rem ut præsentem tametsi non existat, contemplabitur (per
    propositionem 17 partis II cum ejusdem corollario) nec ipsam ut
    præteritam aut futuram imaginatur nisi quatenus ejus imago juncta est
    imagini temporis præteriti aut futuri (vide scholium propositionis 44
    partis II). Quare rei imago in se sola considerata eadem est sive ad
    tempus futurum vel præteritum sive ad præsens referatur hoc est (per
    corollarium II propositionis 16 partis II) corporis constitutio seu
    affectus idem est … atque adeo affectus lætitiæ et tristitiæ idem est
    sive imago sit rei præteritæ aut futuræ sive præsentis. Q.E.D.*

    Mechanisation — the demonstratio's two identifications, priced one
    each, in its own order:
    - `hidentitasImaginis` : 2p44s — the image *in se sola considerata* is
      the same whatever its time-reference. This is the proposition's real
      premise and the register has nothing like it: `idemImagoEtConstitutio`
      is a bare relation;
    - `haedemAffectus` : 2p16c2 + D3 (*"corporis constitutio seu affectus
      idem est"* ⇒ the affect is the same) — same image-and-constitution,
      hence joy iff joy and sadness iff sadness.
    Conclusion: `(Laetitia a ↔ Laetitia b) ∧ (Tristitia a ↔ Tristitia b)`.

    The two temporal markers are the statement's antecedent conditions and
    are deliberately NOT consumed by either bridge: `_hjuncta` (*"ejus
    imago juncta est imagini temporis præteriti aut futuri"*) and
    `_hPraesentis` (the comparison image's lack of that junction). That is
    exactly the proposition — the time-reference makes NO difference — so
    a proof that used them would be proving something else. Both are named
    with a leading underscore to make the non-consumption visible.

    THE DISCLOSURE THE BRIEF ASKED FOR, stated plainly: this is where
    temporal structure enters naive cognition, and the layer's time
    vocabulary is **not** sufficient for what P3p18's scholium II then
    does with it. `junctaImaginiTemporis` holds past-and-future as ONE
    unanalysed junction (see its field doc). P3p18 itself needs only that
    unity, so the proposition goes through; HOPE and FEAR do not need it
    alone, because they need a *future* direction separable from the past
    one plus a degree of doubt (*"de cujus eventu aliquatenus dubitamus"*).
    No such separable relation is invented here; **superseded** — the
    affects were once left as quoted rows (3p18n2) with the price named.
    Affect definitions XII–XV are now encoded as rows 3ad12–3ad15
    (GAP-55) over separate unconstrained fields (`inconstans`,
    `dubitatDeEventu`, `causaDubitandiSublata`), and NOT as abbreviations
    of each other (the D18 refusal — hope is not "fear with a sign", and
    the text's own EXPLICATIO derives their interderivability from
    definition rather than identifying them).

    Not encoded (disclosed): the *"tametsi non existat"* of the
    demonstratio (2p17's non-existent object of imagination, GAP-34); that
    the image is *"ut præsens"* contemplated — no presence predicate.

    Scholia (verified: two): 3p18n1 (the definition of past/future as
    "that by which we have been / shall be affected") and 3p18n2 (hope,
    fear, confidence, despair, joy, disappointment) are deferred rows.
    Registry row 3p18. -/
theorem prop_318_imagoTemporis (m x a b i j : Thing)
    (himagoI : imagoRei i x) (himagoJ : imagoRei j x)
    (_hjuncta : junctaImaginiTemporis i) (_hPraesentis : ¬ junctaImaginiTemporis j)
    (haffectusI : affectusExImagine m a i)
    (haffectusJ : affectusExImagine m b j)
    (hidentitasImaginis : ∀ (i' j' x' : Thing), imagoRei i' x' →
      imagoRei j' x' → idemImagoEtConstitutio i' j')
    (haedemAffectus : ∀ (m' a' b' i' j' : Thing), idemImagoEtConstitutio i' j' →
      affectusExImagine m' a' i' → affectusExImagine m' b' j' →
      (Laetitia a' ↔ Laetitia b') ∧ (Tristitia a' ↔ Tristitia b')) :
    (Laetitia a ↔ Laetitia b) ∧ (Tristitia a ↔ Tristitia b) :=
  haedemAffectus m a b i j (hidentitasImaginis i j x himagoI himagoJ)
    haffectusI haffectusJ

/-- **Prop. III.19** — he who imagines the object of his love to be
    destroyed will feel pain; if he imagines it to be preserved he will
    feel pleasure (registry row 3p19).

    LA: *Qui id quod amat destrui imaginatur, contristabitur; si contra
    autem conservari, lætabitur.*
    EN (Elwes): "He who conceives that the object of his love is destroyed
    will feel pain ; if he conceives that it is preserved he will feel
    pleasure."

    Demonstratio (close): *Mens quantum potest ea imaginari conatur quæ
    corporis agendi potentiam augent vel juvant (per propositionem 12
    hujus) hoc est (per scholium propositionis 13 hujus) ea quæ amat. At
    imaginatio ab iis juvatur quæ rei existentiam ponunt et contra
    coercetur iis quæ rei existentiam secludunt (per propositionem 17
    partis II); ergo rerum imagines quæ rei existentiam ponunt, mentis
    conatum quo rem amatam imaginari conatur, juvant hoc est (per scholium
    propositionis 11 hujus) lætitia mentem afficiunt et quæ contra rei
    amatæ existentiam secludunt, eundem mentis conatum coercent … Qui
    itaque id quod amat destrui imaginatur, contristabitur, etc. Q.E.D.*

    Mechanisation — the demonstratio's chain, three steps:
    - `hconatus` : P3p12/P3p13s consumed (*"per propositionem 12 hujus …
      hoc est per scholium propositionis 13 hujus, ea quæ amat"*) — the
      mind's conatus is directed at imagining what it loves. The text's
      own gloss identifying "what increases power" with "what it loves" is
      the step;
    - `hcoercet` : an image that EXCLUDES the loved thing's existence
      opposes that conatus ⇒ sadness (*"coercent … tristitia mentem
      afficiunt"*) — 2p17 + 3p11s, priced;
    - `hjuvat` : an image that POSITS its existence helps ⇒ joy.
    Conclusion: the pair of conditionals, one per branch.

    Honest strength note: each conjunct is a single instantiation of its
    bridge — the proposition's work is done by the two bridges, and the
    theorem's shape (a conjunction of two conditionals, matching *"…;
    si contra autem …"*) is the statement's own. Disclosed rather than
    dressed up.

    Not encoded (disclosed): *destrui* / *conservari* as imagined contents.
    They are carried by the image's relation to the loved thing
    (`secluditExistentiam` / `ponitExistentiam`) — the way the demonstratio
    itself puts it — not by a destruction-event. *quantum potest* ungraded
    as everywhere in this part. No scholium or corollary at P3p19
    (verified). Registry row 3p19. -/
theorem prop_319_amatum (m x y z : Thing)
    (hamor : Amor m x)
    (hsecludit : secluditExistentiam y x)
    (hponit : ponitExistentiam z x)
    (hconatus : ∀ (m' x' : Thing), Amor m' x' → ∃ k : Thing,
      conatusAdImaginandum k x')
    (hcoercet : ∀ (k y' x' : Thing), conatusAdImaginandum k x' →
      secluditExistentiam y' x' → imaginatur m y' → ∃ a : Thing, Tristitia a)
    (hjuvat : ∀ (k z' x' : Thing), conatusAdImaginandum k x' →
      ponitExistentiam z' x' → imaginatur m z' → ∃ b : Thing, Laetitia b) :
    (imaginatur m y → ∃ a : Thing, Tristitia a) ∧
      (imaginatur m z → ∃ b : Thing, Laetitia b) := by
  obtain ⟨k, hk⟩ := hconatus m x hamor
  exact ⟨fun him => hcoercet k y x hk hsecludit him,
         fun him => hjuvat k z x hk hponit him⟩

/-- **Prop. III.20** — he who imagines the object of his hatred to be
    destroyed will feel pleasure (registry row 3p20).

    LA: *Qui id quod odio habet, destrui imaginatur, lætabitur.*
    EN (Elwes): "He who conceives that the object of his hate is destroyed
    will also feel pleasure."

    Demonstratio (whole): *Mens (per 13 propositionem hujus) ea imaginari
    conatur quæ rerum existentiam quibus corporis agendi potentia minuitur
    vel coercetur, secludunt hoc est (per scholium ejusdem propositionis)
    ea imaginari conatur quæ rerum quas odio habet, existentiam secludunt
    atque adeo rei imago quæ existentiam ejus quod mens odio habet,
    secludit, hunc mentis conatum juvat hoc est (per scholium
    propositionis 11 hujus) mentem lætitia afficit. Qui itaque id quod
    odio habet, destrui imaginatur, lætabitur. Q.E.D.*

    Mechanisation — the mirror of P3p19 with the *odium* premise:
    - `hconatus` : P3p13 consumed (*"per 13 propositionem hujus"*) — the
      mind's conatus targets what excludes the power-diminishing thing,
      which 3p13s's gloss identifies with what it hates;
    - `hjuvat` : an image excluding the hated thing's existence helps that
      conatus ⇒ joy (2p17 + 3p11s).
    Conclusion: `imaginatur m y → ∃ b, Laetitia b`.

    Disclosed: single instantiation of `hjuvat` once `hconatus` supplies
    the target — the proposition is P3p19's mirror and its content is
    correspondingly bought, not derived. Not encoded: *destrui* again
    carried by `secluditExistentiam`. No scholium or corollary at P3p20
    (verified). Registry row 3p20. -/
theorem prop_320_odiosum (m x y : Thing)
    (hodium : Odium m x)
    (hsecludit : secluditExistentiam y x)
    (hconatus : ∀ (m' x' : Thing), Odium m' x' → ∃ k : Thing,
      conatusAdImaginandum k x')
    (hjuvat : ∀ (k y' x' : Thing), conatusAdImaginandum k x' →
      secluditExistentiam y' x' → imaginatur m y' → ∃ b : Thing, Laetitia b) :
    imaginatur m y → ∃ b : Thing, Laetitia b :=
  fun him => hjuvat (Classical.choose (hconatus m x hodium)) y x
    (Classical.choose_spec (hconatus m x hodium)) hsecludit him

/-- **Prop. III.21** — he who imagines the object of his love to be
    affected pleasurably or painfully will himself be affected pleasurably
    or painfully (registry row 3p21).

    LA: *Qui id quod amat lætitia vel tristitia affectum imaginatur,
    lætitia etiam vel tristitia afficietur et uterque hic affectus major
    aut minor erit in amante prout uterque major aut minor est in re
    amata.*
    EN (Elwes): "He who conceives, that the object of his love is affected
    pleasurably or painfully, will himself be affected pleasurably or
    painfully ; and the one or the other emotion will be greater or less in
    the lover according as it is greater or less in the thing loved."

    Demonstratio (close): *Rerum imagines (ut in propositione 19 hujus
    demonstravimus) quæ rei amatæ existentiam ponunt, mentis conatum quo
    ipsam rem amatam imaginari conatur, juvant. Sed lætitia existentiam
    rei lætæ ponit et eo magis quo lætitiæ affectus major est : est enim
    (per scholium propositionis 11 hujus) transitio ad majorem
    perfectionem : ergo imago lætitiæ rei amatæ in amante ipsius mentis
    conatum juvat hoc est (per scholium propositionis 11 hujus) amantem
    lætitia afficit et eo majore quo major hic affectus in re amata
    fuerit. Quod erat primum. Deinde quatenus res aliqua tristitia
    afficitur eatenus destruitur … adeoque (per propositionem 19 hujus)
    qui id quod amat tristitia affici imaginatur, tristitia etiam
    afficietur … Q.E.D.*

    Mechanisation — 2p17/3p19's help-and-hinder machinery with the
    beloved's affect as the image's content, one bridge per direction
    (*"Quod erat primum"* / *"Deinde"* — the text's own two parts):
    - `hgaudium` : the beloved's joy posits its existence, helps the
      lover's conatus ⇒ joy in the lover (*"lætitia existentiam rei lætæ
      ponit"* + 3p11s);
    - `hdolor` : the beloved's sadness destroys it (partly), opposes the
      conatus ⇒ sadness in the lover.
    Conclusion: `(∃ a', Laetitia a') ∧ (∃ b', Tristitia b')`.

    NOT ENCODED, and this is the proposition's headline half: *"uterque
    hic affectus major aut minor erit in amante prout … major aut minor
    est in re amata"* — the AMPLIFICATION thesis. The register has no
    affect-magnitude measure and no order on intensities, so the
    proportionality is not stated at all rather than stated as a fake
    monotone map (the same discipline as *quantum in se est* / *quantum
    potest*: ungraded, disclosed). The demonstratio's own argument for it
    (*"eo magis quo … major est"*) is degree talk throughout. Carried to
    GAP-47 as an unencoded measure, not as a hypothesis: an invented
    `maiorEst` field would have no textual content beyond the sentence it
    was invented for.

    Disclosed: each conjunct is one instantiation of its bridge. No
    scholium or corollary at P3p21 (verified). Registry row 3p21. -/
theorem prop_321_amatumAffectum (m x a b : Thing)
    (hamor : Amor m x)
    (hlaetitia : Laetitia a) (htristitia : Tristitia b)
    (himagA : imaginaturAlterumAffectum m x a)
    (himagB : imaginaturAlterumAffectum m x b)
    (hgaudium : ∀ (m' x' a' : Thing), Amor m' x' →
      imaginaturAlterumAffectum m' x' a' → Laetitia a' →
      ∃ a'' : Thing, Laetitia a'')
    (hdolor : ∀ (m' x' b' : Thing), Amor m' x' →
      imaginaturAlterumAffectum m' x' b' → Tristitia b' →
      ∃ b'' : Thing, Tristitia b'') :
    (∃ a' : Thing, Laetitia a') ∧ (∃ b' : Thing, Tristitia b') :=
  ⟨hgaudium m x a hamor himagA hlaetitia, hdolor m x b hamor himagB htristitia⟩

/-- **Prop. III.22** — if we imagine someone to affect with joy the thing we
    love, we shall be affected with love towards him; if we imagine him to
    affect it with pain, we shall be affected with hate towards him
    (registry row 3p22).

    LA: *Si aliquem imaginamur lætitia afficere rem quam amamus, amore
    erga eum afficiemur. Si contra eundem imaginamur tristitia eandem
    afficere, contra odio etiam contra ipsum afficiemur.*
    EN (Elwes): "If we conceive that anything pleasurably affects some
    object of our love, we shall be affected with love towards that thing.
    Contrariwise, if we conceive that it affects an object of our love
    painfully, we shall be affected with hatred towards it."

    Demonstratio (whole): *Qui rem quam amamus lætitia vel tristitia
    afficit, ille nos lætitia vel tristitia etiam afficit si nimirum rem
    amatam lætitia illa vel tristitia affectam imaginamur (per præcedentem
    propositionem). At hæc lætitia vel tristitia in nobis supponitur dari
    concomitante idea causæ externæ; ergo (per scholium propositionis 13
    hujus) si aliquem imaginamur lætitia vel tristitia afficere rem quam
    amamus, erga eundem amore vel odio afficiemur. Q.E.D.*

    Mechanisation — the demonstratio's two moves:
    - `htransmissio` : P3p21 CONSUMED (*"per præcedentem propositionem"*) —
      the beloved's joy reaches the lover;
    - `hamorExCausa` : the def-VI/VII step (*"in nobis supponitur dari
      concomitante idea causæ externæ; ergo … amore vel odio
      afficiemur"*) — the joy, whose external cause is him, IS love of him.
    Conclusion: `Amor m y`.

    THE HONEST PART: `hamorExCausa` is where the whole proposition's
    distinctive content sits, and it is bought. What the text has is an
    IDEA of the external cause accompanying the affect; the register has
    no idea-of-a-cause relation and no accompaniment relation, so
    `causaExternaAffectus` (a bare field) stands in for the first and the
    step from "he is the joy's external cause" to "I love him" is the
    hypothesis. This is not define-by-abbreviation (the field is
    unconstrained), but it is also not derivation: the *concomitante idea*
    is priced, not mechanised. Disclosed at both the field and the row.

    Not encoded (disclosed): the *odio* direction is reached by the same
    bridge in the text (*"vel odio"* inside one sentence); the theorem
    realises the joy limb and registers the pain limb as unformalised at
    row 3p22 rather than adding a second private copy of the same bridge —
    the pairing with P3p23 (which gives the hate-side mechanics) is
    noted there.

    Scholium (verified): row 3p22n — *commiseratio* /*favor* /
    *indignatio* definitions, deferred (they are affect definitions XVIII,
    XIX, XX, after P3p59, and *favor*/*indignatio* consume the
    "resembles ourselves" relation P3p27 will supply). Registry row 3p22.
    -/
theorem prop_322_amorErgaCausam (m x y a : Thing)
    (hamorX : Amor m x)
    (himaginatur : imaginatur m y)
    (hlaetitia : Laetitia a)
    (hcausa : causaExternaAffectus y a)
    (htransmissio : ∀ (m' x' : Thing) (a' : Thing), Amor m' x' →
      Laetitia a' → ∃ b' : Thing, Laetitia b')
    (hamorExCausa : ∀ (m' y' : Thing) (a' : Thing), causaExternaAffectus y' a' →
      (∃ b' : Thing, Laetitia b') → imaginatur m' y' → Amor m' y') :
    Amor m y :=
  hamorExCausa m y a hcausa (htransmissio m x a hamorX hlaetitia) himaginatur

/-- **Prop. III.23** — he who imagines the object of his hatred to be
    affected with pain will feel pleasure; if he imagines it to be
    affected with joy he will feel pain (registry row 3p23).

    LA: *Qui id quod odio habet, tristitia affectum imaginatur,
    lætabitur; si contra idem lætitia affectum esse imaginetur,
    contristabitur et uterque hic affectus major aut minor erit prout ejus
    contrarius major aut minor est in eo quod odio habet.*
    EN (Elwes): "He who conceives, that an object of his hatred is
    painfully affected, will feel pleasure. Contrariwise, if he thinks that
    the said object is pleasurably affected, he will feel pain. Each of
    these emotions will be greater or less, according as its contrary is
    greater or less in the object of hatred."

    Demonstratio (close): *Quatenus res odiosa tristitia afficitur eatenus
    destruitur et eo magis quo majore tristitia afficitur (per scholium
    propositionis 11 hujus). Qui igitur (per propositionem 20 hujus) rem
    quam odio habet, tristitia affici imaginatur, lætitia contra
    afficietur … Deinde lætitia existentiam rei lætæ ponit … Si quis eum
    quem odio habet, lætitia affectum imaginatur, hæc imaginatio (per
    propositionem 13 hujus) ejusdem conatum coercebit hoc est … tristitia
    afficietur etc. Q.E.D.*

    Mechanisation — P3p20 CONSUMED for the first limb (*"per
    propositionem 20 hujus"*) and P3p13's coercion for the second, one
    bridge per limb:
    - `hgaudium` : the hated thing's pain means (partial) destruction, so
      imagining it pleases;
    - `htristitiaContraria` : the hated thing's joy posits its existence
      and coerces the hater's conatus ⇒ pain in the hater.
    Conclusion: `(∃ b', Laetitia b') ∧ (∃ a', Tristitia a')`.

    NOT ENCODED, same headline as P3p21: *"uterque hic affectus major aut
    minor erit prout ejus contrarius major aut minor est"* — the
    magnitude comparison, unencoded for want of any intensity order
    (GAP-47's unencoded-measure note). Disclosed: each conjunct is one
    instantiation of its bridge.

    Scholium (verified): row 3p23n — *"Hæc lætitia vix solida et absque
    ullo animi conflictu esse potest"*, the anticipation of P3p27's
    pity-for-the-similar. Deferred with its Latin anchor; its content is
    the "imagining something like oneself" relation — now mechanised at
    P3p27 on the existing `similis` field (row ont3-similis, the P3p16
    vocabulary). Registry row 3p23. -/
theorem prop_323_odiosumAffectum (m x a b : Thing)
    (hodium : Odium m x)
    (htristitia : Tristitia a) (hlaetitia : Laetitia b)
    (himagA : imaginaturAlterumAffectum m x a)
    (himagB : imaginaturAlterumAffectum m x b)
    (hgaudium : ∀ (m' x' a' : Thing), Odium m' x' →
      imaginaturAlterumAffectum m' x' a' → Tristitia a' →
      ∃ b' : Thing, Laetitia b')
    (htristitiaContraria : ∀ (m' x' b' : Thing), Odium m' x' →
      imaginaturAlterumAffectum m' x' b' → Laetitia b' →
      ∃ a' : Thing, Tristitia a') :
    (∃ b' : Thing, Laetitia b') ∧ (∃ a' : Thing, Tristitia a') :=
  ⟨hgaudium m x a hodium himagA htristitia,
   htristitiaContraria m x b hodium himagB hlaetitia⟩

/-! ## P3p24–P3p31 — the imitation-of-affects arc

  Textual verification: the run is P3p24–P3p31 (eight propositions), read
  from `texts/ethica3_la.txt`; P3p24's scholium speaks of *invidia*, P3p26's
  of *superbia*/*existimatio*/*despectus*, P3p27's of *commiseratio* and
  *æmulatio* — those are the affect definitions of the later list, and the
  scholia/corollaries are registered as quoted-not-formalised rows, not
  mechanised. Nine new `Pars3World` vocabulary fields carry the arc's
  relational vocabulary (GAP-51; D27); every step the register cannot derive
  remains a named §5 hypothesis.

  The arc's structure: P3p24 mirrors P3p22 for the hated object; P3p25–26
  the affirmation/denial pair for the loved/hated object; P3p27 the
  imitation principle itself; P3p28 promoting/removing what conduces to
  joy/sadness; P3p29 doing what men regard with joy; P3p30 glory/shame as
  internal-cause joy/sadness; P3p31 constancy and vacillation. -/

/-- **Prop. III.24** — if we imagine someone to affect with joy the thing we
    hate, we shall be affected with hate towards him; if we imagine him to
    affect it with pain, we shall be affected with love towards him
    (registry row 3p24).

    LA: *Si aliquem imaginamur lætitia afficere rem quam odio habemus, odio
    etiam erga eum afficiemur. Si contra eundem imaginamur tristitia eandem
    rem afficere, amore erga ipsum afficiemur.*
    EN (Elwes): "If we conceive that anyone pleasurably affects an object of
    our hate, we shall feel hatred towards him also. If we conceive that he
    painfully affects that said object, we shall feel love towards him."

    Demonstratio (whole): *Demonstratur eodem modo hæc propositio ac
    propositio 22 hujus, quam vide.*

    Mechanisation — P3p22's mirror with the *odium* premise, in the text's
    own two limbs:
    - `htransmissio` / `htransmissioDolor` : the P3p23 transmission mirror
      (*"eodem modo … ac propositio 22"*): imagining the hated thing's joy
      leaves us sad, its sadness leaves us joyful (P3p23's machinery, priced
      as a bridge here — P3p23's biconditional conclusion is not directly
      consumable one limb at a time);
    - `hodioExCausa` / `hamorExCausa` : the def-VII / def-VI step: the
      sadness (joy) whose external cause is him IS hatred (love) of him.
    Conclusion: `Odium m x ∧ Amor m x`.

    Disclosed: each limb is one instantiation of its pair of bridges — the
    proposition is P3p22 read on the hated object; the def-VI/VII
    *concomitante idea causæ externæ* is priced (as at `prop_322`), not
    mechanised. Scholium (verified): *invidia* — registered as deferred row
    3p24n. Registry row 3p24. -/
theorem prop_324_odiumAmorErgaCausam (m x y a b : Thing)
    (hodium : Odium m y)
    (himagA : imaginaturAlterumAffectum m y a)
    (hlaetitia : Laetitia a)
    (himaginatur : imaginatur m x)
    (hcausaA : causaExternaAffectus x a)
    (himagB : imaginaturAlterumAffectum m y b)
    (htristitia : Tristitia b)
    (hcausaB : causaExternaAffectus x b)
    (htransmissio : ∀ (m' y' : Thing) (a' : Thing), Odium m' y' →
      imaginaturAlterumAffectum m' y' a' → Laetitia a' → ∃ b' : Thing, Tristitia b')
    (hodioExCausa : ∀ (m' x' : Thing) (b' : Thing),
      causaExternaAffectus x' b' → (∃ c' : Thing, Tristitia c') →
      imaginatur m' x' → Odium m' x')
    (htransmissioDolor : ∀ (m' y' : Thing) (b' : Thing), Odium m' y' →
      imaginaturAlterumAffectum m' y' b' → Tristitia b' → ∃ a' : Thing, Laetitia a')
    (hamorExCausa : ∀ (m' x' : Thing) (a' : Thing),
      causaExternaAffectus x' a' → (∃ c' : Thing, Laetitia c') →
      imaginatur m' x' → Amor m' x') :
    Odium m x ∧ Amor m x :=
  ⟨hodioExCausa m x b hcausaB (htransmissio m y a hodium himagA hlaetitia) himaginatur,
   hamorExCausa m x a hcausaA (htransmissioDolor m y b hodium himagB htristitia) himaginatur⟩

/-- **Prop. III.25** — we endeavour to affirm, concerning ourselves and the
    thing we love, everything we imagine to affect with joy ourselves or
    the loved thing, and contrariwise to deny everything we imagine to
    affect it with pain (registry row 3p25).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is two one-line instantiations — `haffirmare` and `hnegare` —
    whose consequents are the two conjuncts; the §5 bridges carry the whole
    *affirmare / negare* content.

    LA: *Id omne de nobis deque re amata affirmare conamur quod nos vel rem
    amatam lætitia afficere imaginamur et contra id omne negare quod nos
    vel rem amatam tristitia afficere imaginamur.*
    EN (Elwes): "We endeavour to affirm, concerning ourselves, and
    concerning what we love, everything that we can conceive to affect
    pleasurably ourselves, or the loved object. Contrariwise, we endeavour
    to negative everything, which we conceive to affect painfully ourselves
    or the loved object."

    Demonstratio (close): *Quod rem amatam lætitia vel tristitia afficere
    imaginamur, id nos lætitia vel tristitia afficit (per propositionem 21
    hujus). At mens (per propositionem 12 hujus) ea quæ nos lætitia
    afficiunt, quantum potest conatur imaginari hoc est (per propositionem 17
    partis II et ejus corollarium) ut præsentia contemplari et contra (per
    propositionem 13 hujus) quæ nos tristitia afficiunt, eorum existentiam
    secludere; ergo … Q.E.D.*

    Mechanisation — the two limbs of the text's *affirmare / negare* pair:
    - `haffirmare` : imagining self-or-beloved affected with a joy is an
      endeavour directed at affirming the content (the 3p21 transmission +
      3p12 + 2p17c "as present" route, priced);
    - `hnegare` : imagining it affected with sadness is an endeavour
      directed at denying it (3p13's exclusion route, priced).
    Conclusion: `(∃ k, conatusAdAffirmandum k x) ∧ (∃ k', conatusAdNegandum k' y)`.

    NOT encoded (disclosed): the *de nobis deque re amata* scope is NOT
    consumed — it travels as the underscore-prefixed, inert hypothesis
    `_hs : s = m ∨ Amor m s` (the register has no part-of-ourselves
    relation); and `haffirmare` quantifies a fresh `x'` free of `a'`, so
    the conclusion's `x` is an arbitrary Thing with no tie to the affect
    imagined (the affirmed content is not tied to what was imagined); the
    *ut præsentia contemplari* gloss is the bridge's work; the content
    `x`/`y` is a bare Thing (no proposition vocabulary). Disclosed: each
    conjunct is one instantiation of its bridge. No scholium at P3p25
    (verified). Registry row 3p25. -/
theorem prop_325_affirmareNegare (m s x y a b : Thing)
    (_hs : s = m ∨ Amor m s)
    (himagJoy : imaginaturAlterumAffectum m s a)
    (hlaetitia : Laetitia a)
    (himagTrist : imaginaturAlterumAffectum m s b)
    (htristitia : Tristitia b)
    (haffirmare : ∀ (m' s' x' : Thing) (a' : Thing),
      imaginaturAlterumAffectum m' s' a' → Laetitia a' →
      ∃ k : Thing, conatusAdAffirmandum k x')
    (hnegare : ∀ (m' s' y' : Thing) (b' : Thing),
      imaginaturAlterumAffectum m' s' b' → Tristitia b' →
      ∃ k : Thing, conatusAdNegandum k y') :
    (∃ k : Thing, conatusAdAffirmandum k x) ∧
      (∃ k' : Thing, conatusAdNegandum k' y) :=
  ⟨haffirmare m s x a himagJoy hlaetitia, hnegare m s y b himagTrist htristitia⟩

/-- **Prop. III.26** — we endeavour to affirm, concerning the thing we hate,
    everything we imagine to affect it with pain, and contrariwise to deny
    everything we imagine to affect it with joy (registry row 3p26).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is two one-line instantiations — `haffirmare` and `hnegare` —
    whose consequents are the two conjuncts; the §5 bridges carry the whole
    content.

    LA: *Id omne de re quam odio habemus, affirmare conamur quod ipsam
    tristitia afficere imaginamur et id contra negare quod ipsam lætitia
    afficere imaginamur.*
    EN (Elwes): "We endeavour to affirm, concerning that which we hate,
    everything which we conceive to affect it painfully; and, contrariwise,
    we endeavour to deny, concerning it, everything which we conceive to
    affect it pleasurably."

    Demonstratio (whole): *Sequitur hæc propositio ex propositione 23 ut
    præcedens ex propositione 21 hujus.*

    Mechanisation — P3p25's mirror on the hated object, the arms swapped
    (*tristitia* now affirms, *lætitia* now denies), in the textual order:
    - `haffirmare` : P3p23's transmission (*"ut præcedens ex propositione 21"*)
      plus 3p12/2p17c — imagining the hated thing's pain is an endeavour to
      affirm the content;
    - `hnegare` : 3p13's exclusion — imagining its joy is an endeavour to
      deny the content.
    Conclusion: `(∃ k, conatusAdAffirmandum k x) ∧ (∃ k', conatusAdNegandum k' y)`.

    Disclosed: each conjunct is one instantiation of its bridge.
    Scholium (verified): *superbia / existimatio / despectus* — registered
    as deferred row 3p26n. Registry row 3p26. -/
theorem prop_326_affirmareNegareOdiosum (m s x y a b : Thing)
    (hodium : Odium m s)
    (himagTrist : imaginaturAlterumAffectum m s a)
    (htristitia : Tristitia a)
    (himagJoy : imaginaturAlterumAffectum m s b)
    (hlaetitia : Laetitia b)
    (haffirmare : ∀ (m' s' x' : Thing) (a' : Thing), Odium m' s' →
      imaginaturAlterumAffectum m' s' a' → Tristitia a' →
      ∃ k : Thing, conatusAdAffirmandum k x')
    (hnegare : ∀ (m' s' y' : Thing) (b' : Thing), Odium m' s' →
      imaginaturAlterumAffectum m' s' b' → Laetitia b' →
      ∃ k : Thing, conatusAdNegandum k y') :
    (∃ k : Thing, conatusAdAffirmandum k x) ∧
      (∃ k' : Thing, conatusAdNegandum k' y) :=
  ⟨haffirmare m s x a hodium himagTrist htristitia,
   hnegare m s y b hodium himagJoy hlaetitia⟩

/-- **Prop. III.27** — by the very fact that we imagine a thing similar to
    ourselves, and which we have not regarded with any affect, to be
    affected by some affect, we are affected with a like affect
    (registry row 3p27).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is a single application of the §5 bridge `himitatio`: once
    `similis y m` and `imaginaturAlterumAffectum m y a` are supplied,
    `himitatio` returns `∃ a', afficiturMente m a' ∧ similis a' a` directly.
    The bridge carries the whole content of the "imitation of affects"
    principle; the theorem displays the price and the statement shape, not a
    derivation from the register.

    LA: *Ex eo quod rem nobis similem et quam nullo affectu prosecuti sumus,
    aliquo affectu affici imaginamur, eo ipso simili affectu afficimur.*
    EN (Elwes): "By the very fact that we conceive a thing, which is like
    ourselves, and which we have not regarded with any emotion, to be
    affected with any emotion, we are ourselves affected with a like
    emotion (*affectus*)."

    Demonstratio (close): *Rerum imagines sunt corporis humani affectiones …
    Si igitur corporis externi natura similis sit naturæ nostri corporis,
    tum idea corporis externi quod imaginamur affectionem nostri corporis
    involvet similem affectioni corporis externi et consequenter si aliquem
    nobis similem aliquo affectu affectum imaginamur, hæc imaginatio
    affectionem nostri corporis huic affectui similem exprimet … Quod si
    rem nobis similem odio habeamus, eatenus (per propositionem 23 hujus)
    contrario affectu cum ipsa afficiemur, non autem simili. Q.E.D.*

    Mechanisation — ONE priced bridge (GAP-51):
    - `himitatio` : 2p16/2p17's resemblance-transfer (*"affectionem nostri
      corporis huic affectui similem exprimet"*) — a similar thing imagined
      to be affected by `a` leaves us affected by some affect `a'` similar
      to `a`. `similis` is the existing P3p16 field, used here of affects
      as the demonstratio itself does (*"affectui similem"*).
    Conclusion: `∃ a', afficiturMente m a' ∧ similis a' a`.

    NOT encoded (disclosed): the *nullo affectu prosecuti sumus* condition
    enters as the antecedent `_hnullus : ¬ Amor m y ∧ ¬ Odium m y` and is
    deliberately NOT consumed by the bridge — the text's exception
    (*"Quod si rem … odio habeamus … contrario affectu"*) is a caveat, not
    part of the imitation conclusion; *aliquo affectu* is a bare affordance
    (any affect `a`); the beauty of "similar" is not a degree. Scholia and
    corollaries (verified: 3p27n1 *commiseratio / æmulatio*; 3p27c1–c3;
    3p27n2 *benevolentia*) registered as deferred rows. Registry row
    3p27. -/
theorem prop_327_imitatioAffectuum (m y a : Thing)
    (hsimilis : similis y m)
    (_hnullus : ¬ Amor m y ∧ ¬ Odium m y)
    (himag : imaginaturAlterumAffectum m y a)
    (himitatio : ∀ (m' y' a' : Thing), similis y' m' →
      imaginaturAlterumAffectum m' y' a' →
      ∃ b' : Thing, afficiturMente m' b' ∧ similis b' a') :
    ∃ b : Thing, afficiturMente m b ∧ similis b a :=
  himitatio m y a hsimilis himag

/-- **Prop. III.28** — we endeavour to promote everything we imagine to
    conduce to joy, and to remove or destroy everything we imagine repugnant
    to joy or conducive to sorrow (registry row 3p28).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is two one-line instantiations — `hpromovere` and `hamovere` —
    whose consequents are the two conjuncts; the §5 bridges carry the whole
    promotion/removal content.

    LA: *Id omne quod ad lætitiam conducere imaginamur, conamur promovere ut
    fiat; quod vero eidem repugnare sive ad tristitiam conducere imaginamur,
    amovere vel destruere conamur.*
    EN (Elwes): "We endeavour to bring about whatsoever we conceive to
    conduce to pleasure; but we endeavour to remove or destroy whatsoever we
    conceive to be truly repugnant thereto, or to conduce to pain."

    Demonstratio (close): *Quod ad lætitiam conducere imaginamur, quantum
    possumus imaginari conamur (per propositionem 12 hujus) hoc est (per
    propositionem 17 partis II) id quantum possumus conabimur ut præsens sive
    ut actu existens contemplari. Sed mentis conatus seu potentia in cogitando
    æqualis et simul natura est cum corporis conatu seu potentia in agendo
    (ut clare sequitur ex corollario propositionis 7 et corollario
    propositionis 11 partis II) : ergo ut id existat absolute conamur …
    Deinde si id quod tristitiæ causam esse credimus hoc est (per scholium
    propositionis 13 hujus) si id quod odio habemus, destrui imaginamur,
    lætabimur (per propositionem 20 hujus) adeoque idem (per primam hujus
    partem) conabimur destruere sive (per propositionem 13 hujus) a nobis
    amovere … Q.E.D.*

    Mechanisation — the two limbs of the text's conjunction, one bridge per
    limb (the demonstratio's *"primum"* / *"secundum"*):
    - `hpromovere` : 3p12 + 2p17 + 2p7c/2p11c — imagining `x` conducive to
      joy is an endeavour directed at promoting `x`;
    - `hamovere` : 3p13 + 3p20 — imagining `y` conducive to sadness is an
      endeavour directed at removing (`y`) (the *vel destruere* limb folded
      into `conatusAdAmovendum`).
    Conclusion:
    `(∃ k, conatusAdPromovendum k x) ∧ (∃ k', conatusAdAmovendum k' y)`.

    NOT encoded (disclosed): *repugnare* (repugnant to joy) is folded into
    `conducitAdTristitiam` by the text's own *sive*; *ut fiat* (that it may
    come to be) is carried by `conatusAdPromovendum`'s name; *quantum
    possumus* is ungraded as everywhere in this part; the *conducere* is
    held by `conducitAdLaetitiam` / `conducitAdTristitiam` (unconstrained
    vocabulary — the text's own *"tristitiæ causam esse credimus"* gloss is
    not a definition here). Disclosed: each conjunct is one instantiation
    of its bridge. No scholium or corollary at P3p28 (verified). Registry
    row 3p28. -/
theorem prop_328_promovereAmovere (m x y : Thing)
    (himagLaetitia : imaginatur m x)
    (hconducitLaetitia : conducitAdLaetitiam x)
    (himagTristitia : imaginatur m y)
    (hconducitTristitia : conducitAdTristitiam y)
    (hpromovere : ∀ (m' x' : Thing), imaginatur m' x' →
      conducitAdLaetitiam x' → ∃ k : Thing, conatusAdPromovendum k x')
    (hamovere : ∀ (m' y' : Thing), imaginatur m' y' →
      conducitAdTristitiam y' → ∃ k : Thing, conatusAdAmovendum k y') :
    (∃ k : Thing, conatusAdPromovendum k x) ∧
      (∃ k' : Thing, conatusAdAmovendum k' y) :=
  ⟨hpromovere m x himagLaetitia hconducitLaetitia,
   hamovere m y himagTristitia hconducitTristitia⟩

/-- **Prop. III.29** — we shall endeavour to do everything we imagine men to
    regard with joy, and contrariwise shrink from doing what we imagine men
    shrink from (registry row 3p29).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is two one-line instantiations — `hagere` and `hversio` — whose
    consequents are the two conjuncts; the §5 bridges carry the whole
    imitation and doing/aversion content.

    LA: *Nos id omne etiam agere conabimur quod homines cum lætitia aspicere
    imaginamur et contra id agere aversabimur quod homines aversari
    imaginamur.*
    EN (Elwes): "We shall also endeavour to do whatsoever we conceive men
    to regard with pleasure, and contrariwise we shall shrink from doing
    that which we conceive men to shrink from."

    Demonstratio (whole): *Ex eo quod imaginamur homines aliquid amare vel
    odio habere, nos idem amabimus vel odio habebimus (per propositionem 27
    hujus) hoc est (per scholium propositionis 13 hujus) eo ipso ejus rei
    præsentia lætabimur vel contristabimur adeoque (per præcedentem
    propositionem) id omne quod homines amare sive cum lætitia aspicere
    imaginamur, conabimur agere etc. Q.E.D.*

    Mechanisation — the two limbs, two fresh §5 bridges (the theorem
    references neither `prop_327` nor `prop_328`):
    - `hagere` : fresh §5 bridge pricing the P3p27 imitation and P3p28
      promotion steps — imagining men to regard `x` with joy is an
      endeavour directed at doing `x` (the `conatusAdAgendum` target);
    - `hversio` : fresh §5 bridge pricing the P3p27 imitation read on
      `aversatur` — imagining men shrinking from `y` makes us shrink from
      `y` (the *agere* infinitive folded into the existing `aversatur`
      field's reading, as at 3p13c).
    Conclusion: `(∃ k, conatusAdAgendum k x) ∧ aversatur m y`.

    NOT encoded (disclosed): the propositional scope *"imaginamur homines
    …"* has no de-dicto imagination field (the register's `imaginatur m x`
    is de-re, and `imaginaturAlterumAffectum` is de-re over an affect);
    `aspicitCumLaetitia` carries the *cum lætitia* attitude toward the
    object, and the bridges price the `imaginari` step. *homines* is a
    single representative `h`. Scholium (verified): *ambitio / humanitas /
    laus / vituperium* — deferred row 3p29n. Registry row 3p29. -/
theorem prop_329_agereAversari (m h x y : Thing)
    (haspicit : aspicitCumLaetitia h x)
    (haversatur : aversatur h y)
    (himaginaturX : imaginatur m x)
    (himaginaturY : imaginatur m y)
    (hagere : ∀ (m' h' x' : Thing), imaginatur m' x' →
      aspicitCumLaetitia h' x' → ∃ k : Thing, conatusAdAgendum k x')
    (hversio : ∀ (m' h' y' : Thing), imaginatur m' y' →
      aversatur h' y' → aversatur m' y') :
    (∃ k : Thing, conatusAdAgendum k x) ∧ aversatur m y :=
  ⟨hagere m h x himaginaturX haspicit, hversio m h y himaginaturY haversatur⟩

/-- **Prop. III.30** — if anyone has done something which he imagines to
    affect others with joy, he will be affected with joy accompanied by the
    idea of himself as cause, i.e. he will contemplate himself with joy; if
    he has done something which he imagines to affect others with pain, he
    will contemplate himself with pain (registry row 3p30).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is two one-line instantiations — `hgloria` and `hpudor` —
    whose consequents are the two conjuncts; the §5 bridges carry the whole
    glory/shame content.

    LA: *Si quis aliquid egit quod reliquos lætitia afficere imaginatur, is
    lætitia concomitante idea sui tanquam causa afficietur sive se ipsum cum
    lætitia contemplabitur. Si contra aliquid egit quod reliquos tristitia
    afficere imaginatur, se ipsum cum tristitia contra contemplabitur.*
    EN (Elwes): "If anyone has done something which he conceives as
    affecting other men pleasurably, he will be affected by pleasure,
    accompanied by the idea of himself as cause; in other words, he will
    regard himself with pleasure. On the other hand, if he has done anything
    which he conceives as affecting others painfully, he will regard himself
    with pain."

    Demonstratio (close): *Qui se reliquos lætitia vel tristitia afficere
    imaginatur, eo ipso (per propositionem 27 hujus) lætitia vel tristitia
    afficietur. Cum autem homo (per propositiones 19 et 23 partis II) sui
    sit conscius per affectiones quibus ad agendum determinatur, ergo qui
    aliquid egit quod ipse imaginatur reliquos lætitia afficere, lætitia cum
    conscientia sui tanquam causa afficietur sive seipsum cum lætitia
    contemplabitur et contra. Q.E.D.*

    Mechanisation — the two limbs, two fresh §5 bridges (the theorem
    references neither `prop_327` nor `prop_328`), with the text's own two
    ingredients (*opinion about others* + *consciousness of self as cause*):
    - `hgloria` : fresh §5 bridge pricing P3p27's transmission + 2p19/2p23
      self-consciousness + def-internal-cause — imagining others affected
      with joy by one's deed yields joy with an internal-cause structure;
    - `hpudor` : the same on the pain side.
    Conclusion:
    `(∃ c, Laetitia c ∧ afficiturMente m c ∧ causaInternaAffectus m c) ∧
     (∃ d, Tristitia d ∧ afficiturMente m d ∧ causaInternaAffectus m d)`.

    Homed vocabulary (GAP-46): *"aliquid egit"* is not a new field — acting
    is `CausaAdequata m e` (D2/D3's own *agere*), and the deed `e` is the
    adequate-causality target; *"se ipsum cum lætitia contemplabitur"* is
    the same joy, read through `afficiturMente` + `causaInternaAffectus`
    (no separate contemplation field). NOT encoded: `reliquos` is one
    representative `o` (no plurality/universal quantifier over other minds);
    the IDEA of the internal cause is not encodable (same price as
    `causaExternaAffectus` — `causaInternaAffectus` holds the cause relation
    without the idea). Scholium (verified): *gloria / pudor / acquiescentia
    / pœnitentia* — deferred row 3p30n. Registry row 3p30. -/
theorem prop_330_gloriaPudor (m o e a b : Thing)
    (hegit : CausaAdequata m e)
    (hconscius : conscius m m)
    (himagJoy : imaginaturAlterumAffectum m o a)
    (hlaetitia : Laetitia a)
    (himagTrist : imaginaturAlterumAffectum m o b)
    (htristitia : Tristitia b)
    (hgloria : ∀ (m' o' e' : Thing) (a' : Thing), CausaAdequata m' e' →
      conscius m' m' → imaginaturAlterumAffectum m' o' a' → Laetitia a' →
      ∃ c' : Thing, Laetitia c' ∧ afficiturMente m' c' ∧
        causaInternaAffectus m' c')
    (hpudor : ∀ (m' o' e' : Thing) (b' : Thing), CausaAdequata m' e' →
      conscius m' m' → imaginaturAlterumAffectum m' o' b' → Tristitia b' →
      ∃ d' : Thing, Tristitia d' ∧ afficiturMente m' d' ∧
        causaInternaAffectus m' d') :
    (∃ c : Thing, Laetitia c ∧ afficiturMente m c ∧
      causaInternaAffectus m c) ∧
    (∃ d : Thing, Tristitia d ∧ afficiturMente m d ∧
      causaInternaAffectus m d) :=
  ⟨hgloria m o e a hegit hconscius himagJoy hlaetitia,
   hpudor m o e b hegit hconscius himagTrist htristitia⟩

/-- **Prop. III.31** — if we imagine anyone to love, desire, or hate anything
    which we ourselves love, desire, or hate, we shall for that reason love
    it more constantly; but if we imagine him to shrink from what we love,
    we shall suffer vacillation of mind (registry row 3p31).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8;
    limb 1 is its hypothesis repeated).** The first conjunct is literally
    the premise `hamor : Amor m x`: `hconstantius`'s consequent equals its
    first antecedent (identity bridge), so `hamorAlterius` and
    `himaginaturAmoris` cannot change the output and the conclusion's first
    conjunct is `hamor` itself — the text's content *constantius* (more
    steadfastly) is unencoded. The signature shows it: `hamor : Amor m x`
    appears verbatim as the first conjunct. A non-vacuous form would
    require a graded constancy relation or intensity order (GAP-47's
    unencoded-measure family), absent from the register. The second limb is
    one instantiation of its bridge.

    LA: *Si aliquem imaginamur amare vel cupere vel odio habere aliquid
    quod ipsi amamus, cupimus vel odio habemus, eo ipso rem constantius
    amabimus, etc. Si autem id quod amamus, eum aversari imaginamur vel
    contra, tum animi fluctuationem patiemur.*
    EN (Elwes): "If we conceive that anyone loves, desires, or hates
    anything which we ourselves love, desire, or hate, we shall thereupon
    regard the thing in question with more steadfast love, &c. On the
    contrary, if we think that anyone shrinks from something that we love,
    we shall undergo vacillations of soul."

    Demonstratio (whole): *Ex eo solo quod aliquem aliquid amare imaginamur,
    eo ipso idem amabimus (per propositionem 27 hujus). At sine hoc nos
    idem amare supponimus; accedit ergo amori nova causa a qua fovetur
    atque adeo id quod amamus hoc ipso constantius amabimus. Deinde ex eo
    quod aliquem aliquid aversari imaginamur, idem aversabimur (per eandem
    propositionem). At si supponamus nos eodem tempore id ipsum amare,
    eodem ergo tempore hoc idem amabimus et aversabimur sive (vide scholium
    propositionis 17 hujus) animi fluctuationem patiemur. Q.E.D.*

    Mechanisation — the text's two limbs, two fresh §5 bridges (the
    theorem references neither `prop_327` nor `prop_328`):
    - `hconstantius` : an IDENTITY bridge — its consequent is its own first
      antecedent (`Amor m' x'`), so limb 1 returns `hamor` unchanged (the
      text's *constantius* is unencoded; see the PACKAGING note above);
    - `hfluctuatio` : fresh §5 bridge pricing P3p27 on `aversatur` +
      P3p17's ambivalence — loving `x` while imagining `h` averse to `x`
      yields `Amor m x ∧ Odium m x`, which is what *animi fluctuatio*
      names at 3p17s (no separate fluctuation field is invented).
    Conclusion: `(Amor m x) ∧ (Amor m x ∧ Odium m x)`.

    HONEST STRENGTH: limb 1 is vacuous — the conclusion is the antecedent
    `hamor` repeated, and `hamorAlterius`, `himaginaturAmoris` and
    `hconstantius` are unused for it; *constantius* is a degreeless
    comparison the register cannot state, disclosed not faked (GAP-47's
    unencoded-measure family). The second conjunct is the real composition
    (P3p27's imitation priced as a bridge + P3p17's pattern).

    NOT encoded (disclosed): *cupere* and the *odio habere* limbs — the
    text's *etc.*; `Cupiditas` is unary (essence determined to act) and the
    register has no relational `cupere` field, so the mechanisation realises
    the *amare* limb and the *aversari* limb and leaves desire unformalised
    at this row (the 3p22 *odio*-limb precedent). *eodem tempore* (the
    simultaneous love and aversion) is 3p17's *simul* already encoded as the
    conjunction `Amor ∧ Odium`; no temporal field is invented. *"imaginamur
    aliquem amare"* is again de-re (`imaginatur m h` + the bridge), the
    de-dicto scope unencoded. Corollary and scholium (verified: 3p31c
    *unumquemque … conari*; 3p31n *ambitio*) — deferred rows. Registry row
    3p31.

    **§5-DISCHARGE (sweep).** `hconstantius` (a tautology whose
    conclusion repeats its own premise and the theorem's `hamor`) is
    removed from the signature — the first conjunct is `hamor`; no new
    context. `hfluctuatio` stays priced. -/
theorem prop_331_constantiaFluctuatio (m h x : Thing)
    (hamor : Amor m x)
    (_hamorAlterius : Amor h x)
    (himaginaturAmoris : imaginatur m h)
    (haversioAlterius : aversatur h x)
    (hfluctuatio : ∀ (m' h' x' : Thing), Amor m' x' →
      aversatur h' x' → imaginatur m' h' → Amor m' x' ∧ Odium m' x') :
    Amor m x ∧ (Amor m x ∧ Odium m x) :=
  ⟨hamor, hfluctuatio m h x hamor haversioAlterius himaginaturAmoris⟩

/-- **Prop. III.32** — if we imagine someone rejoicing in a thing which only
    one can enjoy, we endeavour to bring it about that he does not enjoy it
    (registry row 3p32).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is one instantiation of the single §5 bridge `hprevent`; the
    bridge carries the whole P3p27c1/P3p28 argument.

    LA: *Si aliquem re aliqua qua unus solus potiri potest, gaudere
    imaginamur, conabimur efficere ne ille illa re potiatur.*
    EN (Elwes): "If we conceive that anyone takes delight in something, which
    only one person can possess, we shall endeavour to bring it about that the
    man in question shall not gain possession thereof."

    Demonstratio (close): *Ex eo solo quod aliquem re aliqua gaudere
    imaginamur (per propositionem 27 hujus cum ejusdem I corollario) rem illam
    amabimus eaque gaudere cupiemus. At (per hypothesin) huic lætitiæ obstare
    imaginamur quod ille eadem hac re gaudeat; ergo (per propositionem 28
    hujus) ne ille eadem potiatur, conabimur. Q.E.D.*

    Mechanisation: `potitur o x` (new vocabulary, row ont3-potitur) is the
    other's possession/enjoyment of the thing; `imaginaturAlterumAffectum m o a`
    with `Laetitia a` is the imagined joy; the conclusion `∃ k,
    conatusAdAmovendum k x` uses the existing P3p28 removal target (the
    demonstratio's own *amovere* step) rather than a fresh negative-possession
    field. NOT encoded (disclosed): the *unus solus* exclusivity of the
    possession (no cardinality/exclusivity predicate in the register);
    *obstare* (the obstacle relation is priced into `hprevent`, not a field);
    *efficere ne* (the negative target is read through `conatusAdAmovendum`,
    the text's own P3p28 word). P3p27c1/P3p28 are priced in `hprevent`; the
    theorem references neither `prop_327` nor `prop_328` (fresh §5 bridge, not
    consumed). Scholium 3p32n deferred. -/
theorem prop_332_gaudiumSolius (m o x a : Thing)
    (hpotitur : potitur o x)
    (himag : imaginaturAlterumAffectum m o a)
    (hlaetitia : Laetitia a)
    (hprevent : ∀ (m' o' x' : Thing) (a' : Thing), potitur o' x' →
      imaginaturAlterumAffectum m' o' a' → Laetitia a' →
      ∃ k : Thing, conatusAdAmovendum k x') :
    ∃ k : Thing, conatusAdAmovendum k x :=
  hprevent m o x a hpotitur himag hlaetitia

/-- **Prop. III.33** — when we love a thing like ourselves, we endeavour as
    much as we can to bring it about that it loves us in return (registry
    row 3p33).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is one instantiation of the single §5 bridge `hcontra`; the
    bridge carries the P3p12/P3p29/P3p13s steps.

    LA: *Cum rem nobis similem amamus, conamur quantum possumus efficere ut nos
    contra amet.*
    EN (Elwes): "When we love a thing similar to ourselves we endeavour, as far
    as we can, to bring about that it should love us in return."

    Demonstratio (whole): *Rem quam amamus præ reliquis quantum possumus
    imaginari conamur (per propositionem 12 hujus). Si igitur res nobis sit
    similis, ipsam præ reliquis lætitia afficere conabimur (per propositionem
    29 hujus) sive conabimur quantum possumus efficere ut res amata lætitia
    afficiatur concomitante idea nostri hoc est (per scholium propositionis 13
    hujus) ut nos contra amet. Q.E.D.*

    Mechanisation: *rem nobis similem* is `similis r m` (existing P3p16
    field); *ut nos contra amet* is spelled out by the demonstratio's own
    3p13s substitution — the beloved affected with joy `a` accompanied by the
    idea of us as external cause: `Laetitia a`, `afficiturMente r a`,
    `causaExternaAffectus m a`. The conclusion `∃ k, conatusAdPromovendum k a`
    reuses the existing P3p28 promotion field with the reciprocal-love affect
    `a` as its target (the target is the affect, not a second thing; no new
    field); the name tie to reciprocal love is carried by `hcontra` and the
    text's 3p13s *hoc est*. NOT encoded: *quantum possumus* (ungraded, as
    throughout GAP-46/47); the de-dicto construction is priced in `hcontra`.
    P3p12/P3p29/P3p13s are priced in `hcontra`; the theorem references neither
    `prop_329` nor `prop_328` (fresh §5 bridge, not consumed). -/
theorem prop_333_amorReciprocus (m r a : Thing)
    (hamor : Amor m r)
    (hsimilis : similis r m)
    (hlaetitia : Laetitia a)
    (hafficitur : afficiturMente r a)
    (hcausa : causaExternaAffectus m a)
    (hcontra : ∀ (m' r' a' : Thing), Amor m' r' → similis r' m' →
      Laetitia a' → afficiturMente r' a' → causaExternaAffectus m' a' →
      ∃ k : Thing, conatusAdPromovendum k a') :
    ∃ k : Thing, conatusAdPromovendum k a :=
  hcontra m r a hamor hsimilis hlaetitia hafficitur hcausa

/-- **Prop. III.34** — the greater the emotion with which we imagine a loved
    object to be affected towards us, the greater will be our glory (registry
    row 3p34).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof calls `prop_333` for the reciprocal-love endeavour and then one
    §5 bridge `hgloria`; the bridge carries the P3p11/P3p30 glory step.

    LA: *Quo majore affectu rem amatam erga nos affectam esse imaginamur, eo
    magis gloriabimur.*
    EN (Elwes): "The greater the emotion with which we conceive a loved object
    to be affected towards us, the greater will be our complacency."

    Demonstratio (close): *Nos (per propositionem præcedentem) conamur quantum
    possumus ut res amata nos contra amet hoc est (per scholium propositionis
    13 hujus) ut res amata lætitia afficiatur concomitante idea nostri. Quo
    itaque rem amatam majore lætitia nostra de causa affectam esse imaginamur,
    eo magis hic conatus juvatur hoc est (per propositionem 11 hujus cum ejus
    scholio) eo majore lætitia afficimur. At cum ex eo lætemur quod alium
    nobis similem lætitia affecimus, tum nosmet cum lætitia contemplamur (per
    propositionem 30 hujus) : ergo quo majore affectu rem amatam erga nos
    affectam esse imaginamur, eo majore lætitia nosmet contemplabimur sive (per
    scholium propositionis 30 hujus) eo magis gloriabimur. Q.E.D.*

    Mechanisation — it **consumes `prop_333`** (real reference): the
    reciprocal-love conatus is obtained by calling `prop_333_amorReciprocus`
    on `hamor`/`hsimilis`/`hcontra`, and the conatus `k` is then passed to
    `hgloria`, which prices P3p11/P3p30 into the 3p30 internal-cause joy
    (`causaInternaAffectus`, existing field). NOT carried (disclosed): the
    comparative degree *quo majore … eo magis* (GAP-47's unmeasured-degree
    family; the conclusion states the glory shape, not an ordering);
    *imaginamur* is de-re (`imaginaturAlterumAffectum`), its de-dicto scope
    priced in `hgloria`. -/
theorem prop_334_gloriaExAmore (m r a : Thing)
    (hamor : Amor m r)
    (hsimilis : similis r m)
    (hlaetitia : Laetitia a)
    (hafficitur : afficiturMente r a)
    (hcausa : causaExternaAffectus m a)
    (himag : imaginaturAlterumAffectum m r a)
    (hcontra : ∀ (m' r' a' : Thing), Amor m' r' → similis r' m' →
      Laetitia a' → afficiturMente r' a' → causaExternaAffectus m' a' →
      ∃ k : Thing, conatusAdPromovendum k a')
    (hgloria : ∀ (m' r' a' k' : Thing), Laetitia a' →
      afficiturMente r' a' → causaExternaAffectus m' a' →
      conatusAdPromovendum k' a' → imaginaturAlterumAffectum m' r' a' →
      ∃ c : Thing, Laetitia c ∧ afficiturMente m' c ∧
        causaInternaAffectus m' c) :
    ∃ c : Thing, Laetitia c ∧ afficiturMente m c ∧
      causaInternaAffectus m c := by
  obtain ⟨k, hk⟩ :=
    prop_333_amorReciprocus m r a hamor hsimilis hlaetitia hafficitur hcausa hcontra
  exact hgloria m r a k hlaetitia hafficitur hcausa hk himag

/-- **Prop. III.35** — if anyone imagines the loved object joining another by
    the same or a closer bond of friendship than that by which he alone
    enjoyed it, he is affected with hatred towards the loved object and envies
    the other (registry row 3p35).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is a two-line composition of two §5 bridges `hodium` and
    `hinvidia`; they carry the P3p34/P3p28/P3p31/P3p15c/P3p23/P3p11s/P3p13s
    demonstration.

    LA: *Si quis imaginatur rem amatam eodem vel arctiore vinculo amicitiæ quo
    ipse eadem solus potiebatur, alium sibi jungere, odio erga ipsam rem
    amatam afficietur et illi alteri invidebit.*
    EN (Elwes): "If anyone conceives, that an object of his love joins itself
    to another with closer bonds of friendship than he himself has attained
    to, he will be affected with hatred towards the loved object and with envy
    towards his rival."

    Demonstratio (close): *Quo quis majore amore rem amatam erga se affectam
    esse imaginatur, eo magis gloriabitur (per præcedentem propositionem) hoc
    est (per scholium propositionis 30 hujus) lætabitur adeoque (per
    propositionem 28 hujus) conabitur quantum potest imaginari rem amatam ipsi
    quam arctissime devinctam, qui quidem conatus sive appetitus fomentatur
    si alium idem sibi cupere imaginatur (per propositionem 31 hujus). At hic
    conatus sive appetitus ab ipsius rei amatæ imagine, concomitante imagine
    illius quem res amata sibi jungit, coerceri supponitur; ergo (per scholium
    propositionis 11 hujus) eo ipso tristitia afficietur concomitante idea rei
    amatæ tanquam causa et simul imagine alterius hoc est (per scholium
    propositionis 13 hujus) odio erga rem amatam afficietur et simul erga
    illum alterum (per corollarium propositionis 15 hujus) cui propterea (per
    propositionem 23 hujus) quod re amata delectatur, invidebit. Q.E.D.*

    Mechanisation: `potitur m r` / `potitur o r` (new field `potitur`, same
    stem reconciled at ont3-potitur) encode his exclusive tenure and the
    rival's tenure; `invidet m o` (new field, row ont3-invidet; reconciled:
    distinct from `Odium`, no register statement ties them — P3p35 names both
    and the scholium joins them only as *zelotypia*) is the envy conclusion.
    *alium sibi jungere* and *vinculo amicitiae* are priced in `hodium`, not
    given a bond/junction field. NOT encoded (disclosed): *eodem vel arctiore*
    (comparison unencoded); *solus* (exclusivity unencoded); *sibi jungere*
    (junction relation not in register); the *eo majore* degree throughout.
    P3p34/P3p28/P3p31/P3p15c/P3p23/P3p11s/P3p13s are priced in the two
    bridges; the theorem references neither `prop_334` nor `prop_328` (fresh
    bridges, not consumed). Scholium 3p35n (*zelotypia*) deferred. -/
theorem prop_335_zelotypiaOdium (m r o a : Thing)
    (hamor : Amor m r)
    (hpotiturM : potitur m r)
    (hpotiturO : potitur o r)
    (himagO : imaginatur m o)
    (himagA : imaginaturAlterumAffectum m o a)
    (hlaetitia : Laetitia a)
    (hodium : ∀ (m' r' o' : Thing), Amor m' r' → potitur m' r' →
      potitur o' r' → imaginatur m' o' → Odium m' r')
    (hinvidia : ∀ (m' r' o' : Thing) (a' : Thing), Odium m' r' →
      potitur o' r' → imaginaturAlterumAffectum m' o' a' → Laetitia a' →
      invidet m' o') :
    Odium m r ∧ invidet m o := by
  have hodi := hodium m r o hamor hpotiturM hpotiturO himagO
  exact ⟨hodi, hinvidia m r o a hodi hpotiturO himagA hlaetitia⟩

/-- **Prop. III.36** — he who remembers a thing in which he once took delight
    desires to possess it under the same circumstances as when he first took
    delight therein (registry row 3p36).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is one instantiation of the single §5 bridge `hcupit`; the
    bridge carries the P3p15/P3p28 association step.

    LA: *Qui rei qua semel delectatus est, recordatur, cupit eadem cum iisdem
    potiri circumstantiis ac cum primo ipsa delectatus est.*
    EN (Elwes): "He who remembers a thing, in which he has once taken delight,
    desires to possess it under the same circumstances as when he first took
    delight therein."

    Demonstratio (whole): *Quicquid homo simul cum re quæ ipsum delectavit,
    vidit, id omne (per propositionem 15 hujus) erit per accidens lætitiæ
    causa adeoque (per propositionem 28 hujus) omni eo simul cum re quæ ipsum
    delectavit, potiri cupiet sive re cum omnibus iisdem circumstantiis potiri
    cupiet ac cum primo eadem delectatus est. Q.E.D.*

    Mechanisation: `recordatur m x` is the recollection (existing P3p14
    field); `simulAffecta m x c` is the co-occurring circumstance `c`
    (existing P3p14 field; one representative of the *omnibus* plurality,
    disclosed); `afficiturMente m a` + `Laetitia a` is the past delight. The
    conclusion uses the new field `conatusAdPotiendum k x c` (row
    ont3-conatusAdPotiendum), which **reconciles with the same-stem `potitur`**
    as *related by nothing in the register* (possession state vs
    possession-directed conatus; no definition or bridge ties them). NOT
    encoded (disclosed): *semel* / *ac cum primo* (no time ordering in the
    register; the once/priority markers are in the bridge's name and the
    `recordatur` reading); the plurality of circumstances is one
    representative `c`. P3p15/P3p28 are priced in `hcupit`; the theorem
    references neither `prop_328` nor `prop_315` (fresh §5 bridge, not
    consumed). Corollary 3p36c and scholium 3p36n deferred. -/
theorem prop_336_recordatioPotiri (m x c a : Thing)
    (hrecord : recordatur m x)
    (hsimul : simulAffecta m x c)
    (hafficitur : afficiturMente m a)
    (hlaetitia : Laetitia a)
    (hcupit : ∀ (m' x' c' a' : Thing), recordatur m' x' →
      simulAffecta m' x' c' → afficiturMente m' a' → Laetitia a' →
      ∃ k : Thing, conatusAdPotiendum k x' c') :
    ∃ k : Thing, conatusAdPotiendum k x c :=
  hcupit m x c a hrecord hsimul hafficitur hlaetitia

/-- **Prop. III.37** — desire which arises from sadness or joy, and from hatred
    or love, is greater in proportion as the affect is greater (registry
    row 3p37).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is two one-line instantiations of the two §5 bridges `hamovere`
    and `hpromovere`; the bridges carry the P3p11s/P3p7/P3p5/sadness-def /
    P3p9s/joy-def demonstration.

    LA: *Cupiditas quæ præ tristitia vel lætitia præque odio vel amore oritur,
    eo est major quo affectus major est.*
    EN (Elwes): "Desire arising through pain or pleasure, hatred or love, is
    greater in proportion as the emotion is greater."

    Demonstratio (close): *Tristitia hominis agendi potentiam (per scholium
    propositionis 11 hujus) minuit vel coercet hoc est (per propositionem 7
    hujus) conatum quo homo in suo esse perseverare conatur, minuit vel
    coercet adeoque (per propositionem 5 hujus) huic conatui est contraria et
    quicquid homo tristitia affectus conatur, est tristitiam amovere. … Deinde
    quoniam lætitia (per idem scholium propositionis 11 hujus) hominis agendi
    potentiam auget vel juvat, facile eadem via demonstratur quod homo lætitia
    affectus nihil aliud cupit quam eandem conservare … Denique quoniam odium
    et amor sunt ipsi tristitiæ vel lætitiæ affectus, sequitur eodem modo quod
    conatus, appetitus sive cupiditas quæ præ odio vel amore oritur, major erit
    pro ratione odii et amoris. Q.E.D.*

    Mechanisation: `Cupiditas d` (existing 3ad1 def) + `oriturEx d s` /
    `oriturEx d j` (existing P3p3 relation) express *cupiditas prae tristitia
    vel laetitia oritur*; the two conclusions are the sadness-removal and
    joy-preservation conatuses. NOT encoded (disclosed): the comparative
    *eo major quo affectus major* (ungraded; GAP-47's unmeasured-degree
    family); the *prae odio vel amore* limbs are not carried as separate
    clauses — the text itself reduces them to sadness/pleasure (*odium et
    amor sunt ipsi tristitiae vel laetitiae affectus*), and `Amor`/`Odium` are
    relations with no `oriturEx` object slot. P3p11s/P3p7/P3p5/P3p9s and the
    sadness/joy definitions are priced in the two bridges. -/
theorem prop_337_cupiditasProAffectu (s j ds dj : Thing)
    (htristitia : Tristitia s)
    (horiturS : oriturEx ds s)
    (hcupS : Cupiditas ds)
    (hlaetitia : Laetitia j)
    (horiturJ : oriturEx dj j)
    (hcupJ : Cupiditas dj)
    (hamovere : ∀ (s' d' : Thing), Tristitia s' → Cupiditas d' →
      oriturEx d' s' → ∃ k : Thing, conatusAdAmovendum k s')
    (hpromovere : ∀ (j' d' : Thing), Laetitia j' → Cupiditas d' →
      oriturEx d' j' → ∃ k : Thing, conatusAdPromovendum k j') :
    (∃ k : Thing, conatusAdAmovendum k s) ∧
      (∃ k' : Thing, conatusAdPromovendum k' j) :=
  ⟨hamovere s ds htristitia hcupS horiturS,
   hpromovere j dj hlaetitia hcupJ horiturJ⟩

/-- **Prop. III.38** — if anyone begins to hate a loved thing so that love is
    wholly abolished, he will pursue it with greater hatred from an equal
    cause than if he had never loved it, and greater as his former love was
    greater (registry row 3p38).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is one instantiation of the single §5 bridge `htristitia`; the
    bridge carries the P3p13s/P3p28/P3p21/P3p37/P3p33/P3p23 demonstration.

    LA: *Si quis rem amatam odio habere inceperit ita ut amor plane aboleatur,
    eandem majore odio ex pari causa prosequetur quam si ipsam nunquam
    amavisset et eo majore quo amor antea major fuerat.*
    EN (Elwes): "If a man has begun to hate an object of his love, so that love
    is thoroughly destroyed, he will, causes being equal, regard it with more
    hatred than if he had never loved it, and his hatred will be in proportion
    to the strength of his former love."

    Demonstratio (close): *Nam si quis rem quam amat, odio habere incipit,
    plures ejus appetitus coercentur quam si eandem non amavisset. Amor namque
    lætitia est (per scholium propositionis 13 hujus) quam homo quantum potest
    (per propositionem 28 hujus) conservare conatur idque (per idem scholium)
    rem amatam ut præsentem contemplando eandemque (per propositionem 21
    hujus) lætitia quantum potest afficiendo, qui quidem conatus (per
    propositionem præcedentem) eo est major quo amor major est ut et conatus
    efficiendi ut res amata ipsum contra amet (vide propositionem 33 hujus). At
    hi conatus odio erga rem amatam coercentur (per corollarium propositionis
    13 et per propositionem 23 hujus); ergo amans (per scholium propositionis
    11 hujus) hac etiam de causa tristitia afficietur … hoc est (per scholium
    propositionis 13 hujus) majore odio prosequetur quam si eandem non
    amavisset et eo majore quo amor major fuerat. Q.E.D.*

    Mechanisation: from `Amor m x` + `Odium m x` the bridge yields the added
    sadness (`∃ s, Tristitia s`) the demonstratio derives from having once
    loved. NOT encoded (disclosed): the whole comparative structure — *majore
    odio*, *ex pari causa*, *quam si ipsam nunquam amavisset*, *eo majore quo
    amor antea major fuerat* — is ungraded (GAP-47's unmeasured-degree family);
    the conclusion does not repeat the premise `Odium m x` (it states the
    additional sadness only). P3p13s/P3p28/P3p21/P3p37/P3p33/P3p23 are priced
    in `htristitia`; the theorem references neither `prop_333` nor `prop_337`
    (fresh §5 bridge, not consumed). -/
theorem prop_338_odiumExAmato (m x : Thing)
    (hamor : Amor m x)
    (hodium : Odium m x)
    (htristitia : ∀ (m' x' : Thing), Amor m' x' → Odium m' x' →
      ∃ s' : Thing, Tristitia s') :
    ∃ s : Thing, Tristitia s :=
  htristitia m x hamor hodium

/-- **Prop. III.39** — he who hates anyone will endeavour to do him harm,
    unless he fears that a greater harm will thereby accrue to himself; and
    conversely he who loves anyone will, by the same law, seek to benefit him
    (registry row 3p39).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof **consumes `prop_328`** (real reference): the two 3p13s
    reductions turn hatred/love into the P3p28 sadness/joy-conducive inputs,
    and `prop_328_promovereAmovere` then yields removal of the hated object and
    promotion of the loved object.

    LA: *Qui aliquem odio habet, ei malum inferre conabitur nisi ex eo majus
    sibi malum oriri timeat et contra qui aliquem amat, ei eadem lege
    benefacere conabitur.*
    EN (Elwes): "He who hates anyone will endeavour to do him an injury, unless
    he fears that a greater injury will thereby accrue to himself ; on the
    other hand, he who loves anyone will, by the same law, seek to benefit
    him."

    Demonstratio (whole): *Aliquem odio habere est (per scholium propositionis
    13 hujus) aliquem ut tristitiæ causam imaginari adeoque (per propositionem
    28 hujus) is qui aliquem odio habet, eundem amovere vel destruere
    conabitur. Sed si inde aliquid tristius sive (quod idem est) majus malum
    sibi timeat idque se vitare posse credit non inferendo ei quem odit malum
    quod meditabatur, a malo inferendo (per eandem propositionem 28 hujus)
    abstinere cupiet idque (per propositionem 37 hujus) majore conatu quam quo
    tenebatur inferendi malum, qui propterea prævalebit, ut volebamus. Secundæ
    partis demonstratio eodem modo procedit. Ergo qui aliquem odio habet etc.
    Q.E.D.*

    Mechanisation: `Odium m x` → (bridge `hodioTristitia`, pricing 3p13s)
    `conducitAdTristitiam x`; `Amor m y` → (bridge `hamorLaetitia`) 
    `conducitAdLaetitiam y`; then `prop_328_promovereAmovere` is called with
    the loved thing `y` on the promotion side and the hated thing `x` on the
    removal side, and its conclusion is reordered to
    `(∃ k, conatusAdAmovendum k x) ∧ (∃ k', conatusAdPromovendum k' y)`.
    *malum inferre* is read through P3p28's own *amovere vel destruere*
    (`conatusAdAmovendum`), *benefacere* through P3p28's promotion
    (`conatusAdPromovendum`); no new harm/benefit field. NOT carried
    (disclosed): the exception *nisi ex eo majus sibi malum oriri timeat* —
    fear and the greater-harm comparison have no register vocabulary (GAP-47's
    unmeasured-degree family, and `timor` is an affect definition not encoded
    here), so the mechanised form is the un-excepted first limb plus the
    symmetric love limb (*secundae partis eodem modo*). *malum*/*bonum* are the
    scholium's definitions (3p39n) and are not separately encoded. Scholium
    3p39n deferred. -/
theorem prop_339_odiumAmorBeneficium (m x y : Thing)
    (hodium : Odium m x)
    (hamor : Amor m y)
    (himagX : imaginatur m x)
    (himagY : imaginatur m y)
    (hodioTristitia : ∀ (m' x' : Thing), Odium m' x' →
      conducitAdTristitiam x')
    (hamorLaetitia : ∀ (m' y' : Thing), Amor m' y' →
      conducitAdLaetitiam y')
    (hpromovere : ∀ (m' x' : Thing), imaginatur m' x' →
      conducitAdLaetitiam x' → ∃ k : Thing, conatusAdPromovendum k x')
    (hamovere : ∀ (m' y' : Thing), imaginatur m' y' →
      conducitAdTristitiam y' → ∃ k : Thing, conatusAdAmovendum k y') :
    (∃ k : Thing, conatusAdAmovendum k x) ∧
      (∃ k' : Thing, conatusAdPromovendum k' y) := by
  have hcondTrist := hodioTristitia m x hodium
  have hcondLaet := hamorLaetitia m y hamor
  have h := prop_328_promovereAmovere m y x himagY hcondLaet himagX hcondTrist
    hpromovere hamovere
  exact ⟨h.2, h.1⟩

/-- **Prop. III.40** — he who imagines himself hated by another, and believes
    that he has given him no cause for hatred, will hate that other in return
    (registry row 3p40).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is one instantiation of the single §5 bridge `hreciprocatio`;
    the bridge carries the P3p27/P3p13s demonstration.

    LA: *Qui se odio haberi ab aliquo imaginatur nec se ullam odii causam illi
    dedisse credit, eundem odio contra habebit.*
    EN (Elwes): "He, who conceives himself to be hated by another, and
    believes that he has given him no cause for hatred, will hate that other in
    return."

    Demonstratio (whole): *Qui aliquem odio affectum imaginatur, eo ipso etiam
    odio afficietur (per propositionem 27 hujus) hoc est (per scholium
    propositionis 13 hujus) tristitia concomitante idea causæ externæ. At ipse
    (per hypothesin) nullam hujus tristitiæ causam imaginatur præter illum qui
    ipsum odio habet; ergo ex hoc quod se odio haberi ab aliquo imaginatur,
    tristitia afficietur concomitante idea ejus qui ipsum odio habet sive (per
    idem scholium) eundem odio habebit. Q.E.D.*

    Mechanisation: `Odium o m` is the imagined other's hatred and
    `imaginatur m o` the de-re imagining of that other; the conclusion
    `Odium m o` is the reciprocal hatred. NOT encoded (disclosed): *nec se
    ullam odii causam illi dedisse credit* — belief and cause-attribution are
    dropped from the signature (no belief field, no giving-a-cause relation;
    the premise was NOT placed inert in the signature, per TRANSPARENCY rule
    8's no-inert-premises discipline); the de-dicto object of
    *imaginatur* / *credit* is de-re (`imaginatur m o` plus the bridge), its
    scope priced in `hreciprocatio`. P3p27/P3p13s are priced in
    `hreciprocatio`; the theorem references neither `prop_327` nor `prop_330`
    (fresh §5 bridge, not consumed; `prop_327`'s conclusion shape is
    `∃ b, afficiturMente m b ∧ similis b a`, not `Odium m o`). Scholia and
    corollaries 3p40n1 / 3p40c1 / 3p40c2 / 3p40n2 deferred. -/
theorem prop_340_odiumReciprocum (m o : Thing)
    (hodium : Odium o m)
    (himag : imaginatur m o)
    (hreciprocatio : ∀ (m' o' : Thing), Odium o' m' → imaginatur m' o' →
      Odium m' o') :
    Odium m o :=
  hreciprocatio m o hodium himag

/-- **Prop. III.41** — if anyone imagines that he is loved by another, and
    believes that he has given no cause for such love, he will love that
    other in return (registry row 3p41).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is one instantiation of the single §5 bridge `hreciprocatio`;
    the bridge carries the 3p27/3p13s imitation demonstration the
    demonstratio borrows from P3p40 (*eadem via ac praecedens*).

    LA: *Si quis ab aliquo se amari imaginatur nec se ullam ad id causam
    dedisse credit (quod per corollarium propositionis 15 et per
    propositionem 16 hujus fieri potest) eundem contra amabit.*
    EN (Elwes): "If anyone conceives that he is loved by another, and
    believes that he has given no cause for such love, he will love that
    other in return."

    Demonstratio (whole): *Hæc propositio eadem via demonstratur ac
    praecedens. Cujus etiam scholium vide.*

    Mechanisation — P3p40's mirror on `Amor` (the demonstratio's own
    *eadem via*): `Amor o m` is the other's imagined love, `imaginatur m o`
    the de-re imagining of that other, and the conclusion `Amor m o` is the
    reciprocal love. NOT encoded (disclosed): *nec se ullam ad id causam
    dedisse credit* — belief and cause-attribution are **dropped from the
    signature** (no belief field, no giving-a-cause relation; the premise is
    NOT placed inert, per TRANSPARENCY rule 8's no-inert-premises
    discipline, the 3p40 precedent). The parenthetical *(quod per
    corollarium propositionis 15 et per propositionem 16 hujus fieri
    potest)* is a possibility remark, priced in the bridge. P3p27/P3p13s
    are priced in `hreciprocatio`; the theorem does not reference
    `prop_327`. Scholia and corollary 3p41n1 / 3p41c / 3p41n2 deferred. -/
theorem prop_341_amorContra (m o : Thing)
    (hamor : Amor o m)
    (himag : imaginatur m o)
    (hreciprocatio : ∀ (m' o' : Thing), Amor o' m' → imaginatur m' o' →
      Amor m' o') :
    Amor m o :=
  hreciprocatio m o hamor himag

/-- **Prop. III.42** — he who, moved by love or hope of glory, has conferred
    a benefit on anyone, will be grieved if he sees the benefit received
    with an ungrateful mind (registry row 3p42).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof **consumes `prop_333`** (real reference) for the reciprocal-love
    endeavour and then one §5 bridge `hcontristatur`; the bridge carries the
    P3p34/P3p30s/P3p12/P3p19 steps.

    LA: *Qui in aliquem amore aut spe gloriæ motus beneficium contulit,
    contristabitur si viderit beneficium ingrato animo accipi.*
    EN (Elwes): "He who has conferred a benefit on anyone from motives of
    love or honour will feel pain, if he sees that the benefit is received
    without gratitude."

    Demonstratio (close): *Qui rem aliquam sibi similem amat, conatur
    quantum potest efficere ut ab ipsa contra ametur (per propositionem 33
    hujus). Qui igitur præ amore in aliquem beneficium contulit, id facit
    desiderio quo tenetur ut contra ametur hoc est (per propositionem 34
    hujus) spe gloriæ sive (per scholium propositionis 30 hujus) lætitiæ
    adeoque (per propositionem 12 hujus) hanc gloriæ causam quantum potest
    imaginari sive ut actu existentem contemplari conabitur. At (per
    hypothesin) aliud imaginatur quod ejusdem causæ existentiam secludit :
    ergo (per propositionem 19 hujus) eo ipso contristabitur. Q.E.D.*

    Mechanisation — it **consumes `prop_333`** (real reference): the
    reciprocal-love conatus `k` is obtained by calling
    `prop_333_amorReciprocus`, then passed to `hcontristatur`, which prices
    P3p34/P3p30s (hope of glory = joy) and P3p12/P3p19 (the imagined
    excluder `y` of the glory-cause `a` yields sadness). The *beneficium
    contulit* and *ingrato animo accipi* clauses are priced into
    `hcontristatur` (no benefit/gratitude field exists; the imagined
    exclusion is `imaginatur m y` + `secluditExistentiam y a`, the P3p19
    vocabulary). NOT carried (disclosed): *spe gloriæ* is named in the
    bridge, not a separate field; *paciente* gratitude is not a field.
    Corollary/scholium: none (verified). -/
theorem prop_342_beneficiumIngratum (m r a y : Thing)
    (hamor : Amor m r)
    (hsimilis : similis r m)
    (hlaetitia : Laetitia a)
    (hafficitur : afficiturMente r a)
    (hcausa : causaExternaAffectus m a)
    (hcontra : ∀ (m' r' a' : Thing), Amor m' r' → similis r' m' →
      Laetitia a' → afficiturMente r' a' → causaExternaAffectus m' a' →
      ∃ k : Thing, conatusAdPromovendum k a')
    (himag : imaginatur m y)
    (hsecludit : secluditExistentiam y a)
    (hcontristatur : ∀ (m' y' a' k' : Thing), Laetitia a' →
      conatusAdPromovendum k' a' → imaginatur m' y' →
      secluditExistentiam y' a' → ∃ s : Thing, Tristitia s) :
    ∃ s : Thing, Tristitia s := by
  obtain ⟨k, hk⟩ :=
    prop_333_amorReciprocus m r a hamor hsimilis hlaetitia hafficitur hcausa
      hcontra
  exact hcontristatur m y a k hlaetitia hk himag hsecludit

/-- **Prop. III.43** — hatred is increased by being reciprocated, and can on
    the other hand be destroyed by love (registry row 3p43).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is two one-line instantiations of the §5 bridges `haugetur`
    and `hreflexio`; the bridges carry the P3p40/P3p30/P3p29/P3p41/P3p37/
    P3p26 demonstration.

    LA: *Odium reciproco odio augetur et amore contra deleri potest.*
    EN (Elwes): "Hatred is increased by being reciprocated, and can on the
    other hand be destroyed by love."

    Demonstratio (close): *Qui eum quem odit, odio contra erga se affectum
    esse imaginatur, eo ipso (per propositionem 40 hujus) novum odium
    oritur durante (per hypothesin) adhuc primo. Sed si contra eundem
    amore erga se affectum esse imaginetur, quatenus hoc imaginatur eatenus
    (per propositionem 30 hujus) se ipsum cum lætitia contemplatur et
    eatenus (per propositionem 29 hujus) eidem placere conabitur hoc est
    (per propositionem 41 hujus) eatenus conatur ipsum odio non habere
    nullaque tristitia afficere; qui quidem conatus (per propositionem 37
    hujus) major vel minor erit pro ratione affectus ex quo oritur atque
    adeo si major fuerit illo qui ex odio oritur et quo rem quam odit (per
    propositionem 26 hujus) tristitia afficere conatur, ei prævalebit et
    odium ex animo delebit. Q.E.D.*

    Mechanisation: the hatred limb (`haugetur`, pricing P3p40) returns
    `Odium m o`; the love limb (`hreflexio`, pricing P3p41/3p30/3p29)
    returns `Amor m o`. HONEST STRENGTH (disclosed per L2): the first
    conjunct **repeats the premise `Odium m o`** — the *augetur* increase is
    an unmeasured degree (GAP-47 family) and is not content; the second
    conjunct states love arising, while the *deleri potest* destruction by
    the prevailing conatus (P3p37/P3p26) is NOT carried (no degree
    comparison, no removal-of-hatred field). P3p40/P3p41 are priced in the
    bridges; the theorem references neither `prop_340` nor `prop_341`.
    Scholium/corollary: none (verified).

    **§5-DISCHARGE (sweep).** `haugetur` (a tautology whose conclusion
    repeats its premise and the theorem's `hodium`) is removed from the
    signature — the hatred conjunct is `hodium`; no new context.
    `hreflexio` stays priced. -/
theorem prop_343_odiumReciprocoAmore (m o : Thing)
    (hodium : Odium m o)
    (_hodiumO : Odium o m)
    (himag : imaginatur m o)
    (hamor : Amor o m)
    (hreflexio : ∀ (m' o' : Thing), Amor o' m' → imaginatur m' o' →
      Amor m' o') :
    Odium m o ∧ Amor m o :=
  ⟨hodium, hreflexio m o hamor himag⟩

/-- **Prop. III.44** — hatred which is completely vanquished by love passes
    into love, and love is thereupon greater than if hatred had not preceded
    it (registry row 3p44).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is one instantiation of the single §5 bridge `hlaetitiaAddita`;
    the bridge carries the P3p38/P3p37 demonstration.

    LA: *Odium quod amore plane vincitur in amorem transit et amor propterea
    major est quam si odium non præcessisset.*
    EN (Elwes): "Hatred which is completely vanquished by love passes into
    love : and love is thereupon greater than if hatred had not preceded
    it."

    Demonstratio (whole): *Eodem modo procedit ac propositionis 38 hujus.
    Nam qui rem quam odit sive quam cum tristitia contemplari solebat,
    amare incipit, eo ipso quod amat, lætatur et huic lætitiæ quam amor
    involvit (vide ejus definitionem in scholio propositionis 13 hujus)
    illa etiam accedit quæ ex eo oritur quod conatus amovendi tristitiam
    quam odium involvit (ut in propositione 37 hujus ostendimus) prorsus
    juvatur concomitante idea ejus quem odio habuit tanquam causa.*

    Mechanisation — the exact mirror of `prop_338`'s added-sadness shape:
    from `Amor m x` + prior `Odium m x`, `hlaetitiaAddita` returns
    `∃ j, Laetitia j` (the added joy from the removal-of-sadness conatus).
    HONEST STRENGTH (disclosed): the conclusion states the **additional joy
    only** (it does not repeat the premise `Amor m x`); *plane vincitur* and
    *major quam si odium non præcessisset* are ungraded comparisons (GAP-47
    family) not carried, and the P3p38 *eodem modo* borrowing is priced in
    the bridge (the theorem references neither `prop_338` nor `prop_337`).
    Scholium 3p44n deferred. -/
theorem prop_344_odiumInAmorem (m x : Thing)
    (hamor : Amor m x)
    (hodium : Odium m x)
    (hlaetitiaAddita : ∀ (m' x' : Thing), Amor m' x' → Odium m' x' →
      ∃ j : Thing, Laetitia j) :
    ∃ j : Thing, Laetitia j :=
  hlaetitiaAddita m x hamor hodium

/-- **Prop. III.45** — if a man imagines that anyone similar to himself
    hates anything also similar to himself which he loves, he will hate that
    person (registry row 3p45).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is one instantiation of the single §5 bridge `hodium`; the
    bridge carries the P3p40/P3p13s/P3p21 demonstration.

    LA: *Si quis aliquem sibi similem odio in rem sibi similem quam amat,
    affectum esse imaginatur, eum odio habebit.*
    EN (Elwes): "If a man conceives, that anyone similar to himself hates
    anything also similar to himself, which he loves, he will hate that
    person."

    Demonstratio (close): *Nam res amata eum qui ipsam odit, odio contra
    habet (per propositionem 40 hujus) adeoque amans qui aliquem imaginatur
    rem amatam odio habere, eo ipso rem amatam odio hoc est (per scholium
    propositionis 13 hujus) tristitia affectam esse imaginatur et
    consequenter (per propositionem 21 hujus) contristatur idque
    concomitante idea ejus qui rem amatam odit tanquam causa hoc est (per
    scholium propositionis 13 hujus) ipsum odio habebit. Q.E.D.*

    Mechanisation: `Amor m x` + `Odium o x` with the twofold similarity
    (`similis o m`, `similis x m`), `imaginatur m o` and the imagined
    beloved-as-saddened `imaginaturAlterumAffectum m x a` + `Tristitia a`
    feed `hodium`, which returns `Odium m o`. P3p40/P3p13s/P3p21 are priced
    in the bridge; the theorem does not reference `prop_340`. NOT carried
    (disclosed): *sibi similem* is the existing `similis` field (P3p16),
    not a new similarity limb. Scholium/corollary: none (verified). -/
theorem prop_345_odiumInAmata (m o x a : Thing)
    (hamor : Amor m x)
    (hodium : Odium o x)
    (hsimilisO : similis o m)
    (hsimilisX : similis x m)
    (himag : imaginatur m o)
    (himagTrist : imaginaturAlterumAffectum m x a)
    (htristitia : Tristitia a)
    (hodiumConclusio : Amor m x → Odium o x → similis o m → similis x m →
      imaginatur m o → imaginaturAlterumAffectum m x a → Tristitia a →
      Odium m o) :
    Odium m o :=
  hodiumConclusio hamor hodium hsimilisO hsimilisX himag himagTrist
    htristitia

/-- **Prop. III.46** — if a man has been affected pleasurably or painfully by
    anyone of a class or nation different from his own, and the affect was
    accompanied by the idea of the stranger as cause under the general name
    of that class or nation, he will love or hate not only that individual
    but all of his class or nation (registry row 3p46).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is one instantiation of the single §5 bridge `hgeneralis`; the
    bridge carries the P3p16 demonstration.

    LA: *Si quis ab aliquo cujusdam classis sive nationis a sua diversæ
    lætitia vel tristitia affectus fuerit concomitante ejus idea sub nomine
    universali classis vel nationis tanquam causa, is non tantum illum sed
    omnes ejusdem classis vel nationis amabit vel odio habebit.*
    EN (Elwes): "If a man has been affected pleasurably or painfully by
    anyone, of a class or nation different from his own, and if the pleasure
    or pain has been accompanied by the idea of the said stranger as cause,
    under the general category of the class or nation : the man will feel
    love or hatred, not only to the individual stranger, but also to the
    whole class or nation whereto he belongs."

    Demonstratio (whole): *Hujus rei demonstratio patet ex propositione 16
    hujus partis.*

    Mechanisation: the affect is a disjunction `Laetitia a ∨ Tristitia a`
    (the text's *lætitia vel tristitia*), accompanied by
    `afficiturMente m a` and `causaExternaAffectus o a`; `hgeneralis` (pricing
    P3p16's association) returns the universal conclusion over every `y`
    with `eiusdemClassis y o`, each `Amor m y ∨ Odium m y`. New vocabulary:
    `eiusdemClassis y x` (row ont3-eiusdemClassis), reconciled with `similis`
    as **distinct** (class/nation universal name, not felt resemblance; no
    register statement ties them). NOT carried (disclosed): *a sua diversæ*
    (distinctness from the agent's own class is not a field); *sub nomine
    universali* (the universal-name mechanism is priced in `hgeneralis`);
    *non tantum illum* is the `y = o` case if `eiusdemClassis` is reflexive
    (not asserted by the unconstrained vocabulary); *lætitia vel tristitia*
    is disjoined rather than two separate conjunctions. Scholium/corollary:
    none (verified). -/
theorem prop_346_classisAmorOdium (m o a : Thing)
    (haffectus : Laetitia a ∨ Tristitia a)
    (hafficitur : afficiturMente m a)
    (hcausa : causaExternaAffectus o a)
    (hgeneralis : (Laetitia a ∨ Tristitia a) → afficiturMente m a →
      causaExternaAffectus o a → ∀ y : Thing, eiusdemClassis y o →
      (Amor m y ∨ Odium m y)) :
    ∀ y : Thing, eiusdemClassis y o → (Amor m y ∨ Odium m y) :=
  hgeneralis haffectus hafficitur hcausa

/-- **Prop. III.47** — joy arising from the fact that anything we hate is
    destroyed, or suffers other injury, is never unaccompanied by a certain
    pain in us (registry row 3p47).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is one instantiation of the single §5 bridge `hacompaniatio`;
    the bridge carries the P3p27 imitation step.

    LA: *Lætitia quæ ex eo oritur quod scilicet rem quam odimus destrui aut
    alio malo affici imaginamur, non oritur absque ulla animi tristitia.*
    EN (Elwes): "Joy arising from the fact, that anything we hate is
    destroyed, or suffers other injury, is never unaccompanied by a certain
    pain in us."

    Demonstratio (whole): *Patet ex propositione 27 hujus. Nam quatenus rem
    nobis similem tristitia affici imaginamur eatenus contristamur.*

    Mechanisation: from `Odium m x`, the resemblance `similis x m` and the
    imagined beloved-as-saddened `imaginaturAlterumAffectum m x a` +
    `Tristitia a`, `hacompaniatio` (pricing P3p27) returns
    `∃ s, Tristitia s`; the conclusion conjoins it with the joy premise
    `hlaetitia : Laetitia j`. HONEST STRENGTH (disclosed per L2): the first
    conjunct **repeats the premise `Laetitia j`** — the joy is the
    proposition's subject, not a conclusion; the sadness limb is the derived
    content. The *destrui aut alio malo affici* language is priced in the
    bridge (the register has no injury field; it is read through the P3p27
    *tristitia affici imaginamur* route). P3p27 is priced in `hacompaniatio`;
    the theorem does not reference `prop_327`. Scholium 3p47n deferred. -/
theorem prop_347_laetitiaCumTristitia (m x a j : Thing)
    (hodium : Odium m x)
    (hsimilis : similis x m)
    (himagTrist : imaginaturAlterumAffectum m x a)
    (htristitia : Tristitia a)
    (hlaetitia : Laetitia j)
    (hacompaniatio : ∀ (m' x' : Thing) (a' : Thing), Odium m' x' →
      similis x' m' → imaginaturAlterumAffectum m' x' a' → Tristitia a' →
      ∃ s : Thing, Tristitia s) :
    Laetitia j ∧ ∃ s : Thing, Tristitia s :=
  ⟨hlaetitia, hacompaniatio m x a hodium hsimilis himagTrist htristitia⟩

/-- **Prop. III.48** — love or hatred, e.g. towards Peter, is destroyed if
    the sadness which the one and the joy which the other involves is joined
    to the idea of another cause, and each is diminished in proportion as we
    imagine Peter not to have been the sole cause of either (registry row
    3p48).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is two one-line instantiations of the §5 bridges
    `hdestruitAmor` and `hdestruitOdium`; they carry the definitional
    P3p13s reading (love = joy with idea of an external cause, hate =
    sadness with idea of an external cause).

    LA: *Amor et odium exempli gratia erga Petrum destruitur si tristitia
    quam hoc et lætitia quam ille involvit, ideæ alterius causæ jungatur et
    eatenus uterque diminuitur quatenus imaginamur Petrum non solum fuisse
    alterutrius causam.*
    EN (Elwes): "Love or hatred towards, for instance, Peter is destroyed,
    if the pleasure involved in the former, or the pain involved in the
    latter emotion, be associated with the idea of another cause : and will
    be diminished in proportion as we conceive Peter not to have been the
    sole cause of either emotion."

    Demonstratio (whole): *Patet ex sola amoris et odii definitione, quam
    vide in scholio propositionis 13 hujus. Nam propter hoc solum lætitia
    vocatur amor et tristitia odium erga Petrum quia scilicet Petrus hujus
    vel illius affectus causa esse consideratur. Hoc itaque prorsus vel ex
    parte sublato affectus quoque erga Petrum prorsus vel ex parte
    diminuitur. Q.E.D.*

    Mechanisation: joy `j` with `causaExternaAffectus x j` and a distinct
    other cause `c` (`causaExternaAffectus c j`, `c ≠ x`) feeds
    `hdestruitAmor`, which prices the P3p13s definition and yields
    `¬ Amor m x`; sadness `s` with the same cause structure feeds
    `hdestruitOdium` and yields `¬ Odium m x`. NOT carried (disclosed): the
    **partial** *ex parte* diminution (an ungraded degree, GAP-47 family) is
    not encoded — only the whole-destruction limb *prorsus* is stated; *ideæ
    alterius causæ jungatur* is priced into the two bridges via the second
    `causaExternaAffectus` premise; there is no idea-of-a-cause field (the
    `causaExternaAffectus` disclosure). No proposition is
    consumed (P3p13s is a scholium, priced in the bridges). Scholium/
    corollary: none (verified). -/
theorem prop_348_amorOdiumPerCausam (m x c j s : Thing)
    (hlaetitia : Laetitia j)
    (hcausaJ : causaExternaAffectus x j)
    (hcausaCJ : causaExternaAffectus c j)
    (htristitia : Tristitia s)
    (hcausaS : causaExternaAffectus x s)
    (hcausaCS : causaExternaAffectus c s)
    (hdistinct : c ≠ x)
    (hdestruitAmor : Laetitia j → causaExternaAffectus x j →
      causaExternaAffectus c j → c ≠ x → ¬ Amor m x)
    (hdestruitOdium : Tristitia s → causaExternaAffectus x s →
      causaExternaAffectus c s → c ≠ x → ¬ Odium m x) :
    ¬ Amor m x ∧ ¬ Odium m x :=
  ⟨hdestruitAmor hlaetitia hcausaJ hcausaCJ hdistinct,
   hdestruitOdium htristitia hcausaS hcausaCS hdistinct⟩

/-- **Prop. III.49** — love or hatred towards a thing which we conceive to
    be free must, other conditions being similar, be greater than if it were
    felt towards a thing acting by necessity (registry row 3p49).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is two one-line instantiations of the §5 bridges `hamor` and
    `hodium`; they carry the P3p13s definition and the P3p48 comparative
    step.

    LA: *Amor et odium erga rem quam liberam esse imaginamur, major ex pari
    causa uterque debet esse quam erga necessariam.*
    EN (Elwes): "Love or hatred towards a thing, which we conceive to be
    free, must, other conditions being similar, be greater than if it were
    felt towards a thing acting by necessity."

    Demonstratio (close): *Res quam liberam esse imaginamur, debet (per
    definitionem 7 partis I) per se absque aliis percipi. Si igitur eandem
    lætitiæ vel tristitiæ causam esse imaginemur, eo ipso (per scholium
    propositionis 13 hujus) eandem amabimus vel odio habebimus idque (per
    propositionem præcedentem) summo amore vel odio qui ex dato affectu
    oriri potest. Sed si rem quæ ejusdem affectus est causa ut necessariam
    imaginemur, tum (per eandem definitionem 7 partis I) ipsam non solam sed
    cum aliis ejusdem affectus causam esse imaginabimur atque adeo (per
    propositionem præcedentem) amor et odium erga ipsam minor erit. Q.E.D.*

    Mechanisation: the demonstration **distributes** — *eandem amabimus vel
    odio habebimus* — so the conclusion is the disjunction `Amor m x ∨
    Odium m x`, NOT a conjunction: whichever affect (joy or sadness) the
    thing is imagined to be an external cause of, that affect follows. The
    hypothesis `haffect` supplies whichever cause is present; the two
    bridges `hamor`/`hodium` (pricing P3p13s and P3p48) are conditional on
    that affect, and `Free x` + `imaginatur m x` supply the freedom premise.
    No simultaneous love-and-hatred state is asserted.

    GAP-9 caveat: `Free x` is the existing Pars I `Free`/`freelyExistent`
    thin alias (1def7), capturing only Def. VII's existence clause over the
    unconstrained `freelyExistent` primitive; the action clause is missing,
    `causa libera` is not available at this layer, and even `Free (god)`
    needs a bridge (compare row 1p17c2 / GAP-9). NOT carried (disclosed):
    the comparative *major … quam erga necessariam* (ungraded, GAP-47
    family) and the necessary/*coacta* side (`Constrained`) are not stated;
    *summo amore vel odio* (P3p48 consequence) is not a degree; *liberam
    esse imaginamur* is represented by `Free x` + `imaginatur m x`, not a
    separate imagining-a-mode field. P3p48 is priced in the bridges; the
    theorem does not reference `prop_348`. Scholium 3p49n deferred. -/
theorem prop_349_amorOdiumLiberum (m x : Thing)
    (hliber : Free x)
    (himag : imaginatur m x)
    (haffect : (∃ j : Thing, Laetitia j ∧ causaExternaAffectus x j) ∨
      (∃ s : Thing, Tristitia s ∧ causaExternaAffectus x s))
    (hamor : ∀ (m' x' : Thing) (j' : Thing), Free x' → imaginatur m' x' →
      Laetitia j' → causaExternaAffectus x' j' → Amor m' x')
    (hodium : ∀ (m' x' : Thing) (s' : Thing), Free x' → imaginatur m' x' →
      Tristitia s' → causaExternaAffectus x' s' → Odium m' x') :
    Amor m x ∨ Odium m x := by
  rcases haffect with ⟨j, hj, hcj⟩ | ⟨s, hs, hcs⟩
  · exact Or.inl (hamor m x j hliber himag hj hcj)
  · exact Or.inr (hodium m x s hliber himag hs hcs)

/-- **Prop. III.50** — anything can be the accidental cause of hope or fear
    (registry row 3p50).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is one instantiation of the single §5 bridge `hspeiMetus`, which
    carries the demonstratio's *eadem via* borrowing of P3p15 and the
    scholium's own reduction of hope and fear to joy and sadness.

    LA: *Res quæcunque potest esse per accidens spei aut metus causa.*
    EN (Elwes): "Anything whatever can be, accidentally, a cause of hope or
    fear."

    Demonstratio (whole): *Hæc propositio eadem via demonstratur qua
    propositio 15 hujus, quam vide una cum scholio II propositionis 18
    hujus.*

    Mechanisation: `causaPerAccidens x a` (existing P3p15 field) with the
    affect disjunction `Laetitia a ∨ Tristitia a` — the text's *aut*,
    preserved as a disjunction (L7). NOT carried (disclosed): *spes* and
    *metus* are NOT fields at this layer; their definitions are affect
    definitions XII–XV of the text's list after P3p59, and row 3p18n2 quotes
    them unformalised (future-direction + degree of doubt, absent here), so
    the proposition is stated at the joy/sadness level the scholium itself
    gives it: *quatenus hæc eadem omina sunt spei aut metus causa eatenus
    (per definitionem spei et metus …) lætitiæ aut tristitiæ sunt causa*.
    The *bona aut mala omina* of the scholium (3p50n, deferred) and the
    P3p15/P3p18s2 route are priced in `hspeiMetus`; the theorem does not
    reference `prop_315` (the demonstratio's *eadem via*, the 3p41
    precedent). Scholium 3p50n deferred. -/
theorem prop_350_resPerAccidensSpeiMetus (x : Thing)
    (hspeiMetus : ∀ x' : Thing, ∃ a : Thing,
      (Laetitia a ∨ Tristitia a) ∧ causaPerAccidens x' a) :
    ∃ a : Thing, (Laetitia a ∨ Tristitia a) ∧ causaPerAccidens x a :=
  hspeiMetus x

/-- **Prop. III.51** — different men can be affected in different ways by one
    and the same object, and one and the same man can be affected in different
    ways by one and the same object at different times (registry row 3p51).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is two one-line instantiations of the §5 bridges `hdiversi` and
    `htempore`; the bridges carry the 2post3 / A1-after-2p13-lemma steps.

    LA: *Diversi homines ab uno eodemque objecto diversimode affici possunt et
    unus idemque homo ab uno eodemque objecto potest diversis temporibus
    diversimode affici.*
    EN (Elwes): "Different men may be differently affected by the same object,
    and the same man may be differently affected at different times by the
    same object."

    Demonstratio (close): *Corpus humanum (per postulatum 3 partis II) a
    corporibus externis plurimis modis afficitur. Possunt igitur eodem tempore
    duo homines diversimode esse affecti atque adeo (per axioma 1 quod est
    post lemma 3 …) ab uno eodemque objecto possunt diversimode affici.
    Deinde (per idem postulatum) corpus humanum potest jam hoc jam alio modo
    esse affectum et consequenter (per idem axioma) ab uno eodemque objecto
    diversis temporibus diversimode affici. Q.E.D.*

    Mechanisation: *diversimode affici* is encoded as two DISTINCT affects
    (`a ≠ b`) of a mind (`afficiturMente m a`, the P3p14 field) whose external
    cause is the same object (`causaExternaAffectus o a` / `o b`, with the
    `causaExternaAffectus` idea-side disclosure in force); the two limbs are
    the demonstratio's own two claims — `hdiversi` (two distinct men
    `m1 ≠ m2`, one object `o`) and `htempore` (one man `m`, one object `o`).
    They are the two §5 bridges, and both limbs of the conclusion are their
    instantiations (disclosed per L2). NOT carried (disclosed): *diversis
    temporibus* — no temporal ordering exists at this layer (GAP-25 family),
    so the second limb states the different-ways half only and the time
    marker lives in the bridge's name and reading (the `simulAffecta`
    disclosure precedent); *eodem tempore* likewise; 2post3 and the A1 after
    the 2p13 lemma are priced in the bridges. Scholium 3p51n deferred. -/
theorem prop_351_diversimodeAffici (m o : Thing)
    (hdiversi : ∃ m1 m2 a b : Thing, m1 ≠ m2 ∧
      afficiturMente m1 a ∧ causaExternaAffectus o a ∧
      afficiturMente m2 b ∧ causaExternaAffectus o b ∧ a ≠ b)
    (htempore : ∃ a b : Thing,
      afficiturMente m a ∧ causaExternaAffectus o a ∧
      afficiturMente m b ∧ causaExternaAffectus o b ∧ a ≠ b) :
    (∃ m1 m2 a b : Thing, m1 ≠ m2 ∧
      afficiturMente m1 a ∧ causaExternaAffectus o a ∧
      afficiturMente m2 b ∧ causaExternaAffectus o b ∧ a ≠ b) ∧
    (∃ a b : Thing, afficiturMente m a ∧ causaExternaAffectus o a ∧
      afficiturMente m b ∧ causaExternaAffectus o b ∧ a ≠ b) :=
  ⟨hdiversi, htempore⟩

/-- **Prop. III.52** — an object which we have formerly seen in conjunction
    with others, or which we imagine to have no property that is not common to
    many, we do not contemplate so long as one which we imagine to have
    something singular (registry row 3p52).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is two one-line instantiations of the §5 bridges `hcommunis`
    and `hsingularis`; they carry the 2p18 association step and the
    definitional *ad illud solum contemplandum determinata est*.

    LA: *Objectum quod simul cum aliis antea vidimus vel quod nihil habere
    imaginamur nisi quod commune est pluribus, non tamdiu contemplabimur ac
    illud quod aliquid singulare habere imaginamur.*
    EN (Elwes): "An object which we have formerly seen in conjunction with
    others, and which we do not conceive to have any property that is not
    common to many, will not be regarded by us for so long, as an object which
    we conceive to have some property peculiar to itself."

    Demonstratio (close): *Simulatque objectum quod cum aliis vidimus,
    imaginamur, statim et aliorum recordamur (per propositionem 18 partis II,
    cujus etiam scholium vide) et sic ex unius contemplatione statim in
    contemplationem alterius incidimus. … Verum cum supponimus nos in objecto
    aliquo aliquid singulare quod antea nunquam vidimus, imaginari, nihil
    aliud dicimus quam quod mens dum illud objectum contemplatur, nullum
    aliud in se habeat in cujus contemplationem ex contemplatione illius
    incidere potest atque adeo ad illud solum contemplandum determinata est.*

    Mechanisation: the demonstratio's mechanism, not its comparative — for the
    common object `x` the mind passes on (`∃ z, recordatur m z ∧ z ≠ x`, the
    2p18 *statim et aliorum recordamur*, the P3p14 `recordatur` field), for
    the singular object `y` the mind is fixed on it (`imaginatioDefixa y`,
    affect definition IV's field). NOT carried (disclosed): the comparative
    *non tamdiu contemplabimur* (a duration claim — no time ordering or
    measure at this layer, GAP-25 / GAP-47 families); the two descriptions of
    the common object joined by *vel* (*simul cum aliis antea vidimus* /
    *nihil habere imaginamur nisi quod commune est pluribus*) have no
    separate fields and are priced in `hcommunis`'s reading; *contemplamur*
    is carried by `imaginatur` (the sentence's own verb is *imaginamur*, and
    the layer has no contemplari field — the Pars II `necessarioContemplatur`
    / `contingenterContemplatur` are modal-regard fields, unrelated).
    Scholium 3p52n (admiratio, consternatio, veneratio, horror, devotio,
    contemptus …) deferred. -/
theorem prop_352_contemplatioBrevis (m x y : Thing)
    (himagX : imaginatur m x)
    (himagY : imaginatur m y)
    (hcommunis : ∀ (m' : Thing) (x' : Thing), imaginatur m' x' →
      ∃ z : Thing, recordatur m' z ∧ z ≠ x')
    (hsingularis : ∀ (m' : Thing) (y' : Thing), imaginatur m' y' →
      imaginatioDefixa y') :
    (∃ z : Thing, recordatur m z ∧ z ≠ x) ∧ imaginatioDefixa y :=
  ⟨hcommunis m x himagX, hsingularis m y himagY⟩

/-- **Prop. III.53** — when the mind contemplates itself and its own power of
    acting, it rejoices, and the more so the more distinctly it imagines
    itself and its power of acting (registry row 3p53).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is one instantiation of the single §5 bridge `hlaetitia`, which
    carries the 2p19/2p23 self-knowledge through the body's affections and the
    P3p11 scholium's transition to greater perfection.

    LA: *Cum mens se ipsam suamque agendi potentiam contemplatur, lætatur et
    eo magis quo se suamque agendi potentiam distinctius imaginatur.*
    EN (Elwes): "When the mind regards itself and its own power of activity, it
    feels pleasure : and that pleasure is greater in proportion to the
    distinctness wherewith it conceives itself and its own power of activity."

    Demonstratio (whole): *Homo se ipsum non cognoscit nisi per affectiones
    sui corporis earumque ideas (per propositiones 19 et 23 partis II). Cum
    ergo fit ut mens se ipsam possit contemplari, eo ipso ad majorem
    perfectionem transire hoc est (per scholium propositionis 11 hujus)
    lætitia affici supponitur et eo majore quo se suamque agendi potentiam
    distinctius imaginari potest. Q.E.D.*

    Mechanisation: `imaginatur m m` is the self-contemplation premise — the
    sentence's own second verb (*se suamque agendi potentiam distinctius
    imaginatur*) is the layer's `imaginatur` (P3p19). The conclusion is the
    joy. NOT carried (disclosed): *suamque agendi potentiam* — there is no
    term at this layer for a power of acting as an object of contemplation
    (D2's `Agit` is an acting claim, not a power-object; the power vocabulary
    is `augetPotentiam` / `minuitPotentiam`), so the clause is priced in
    `hlaetitia`; the comparative *eo magis quo … distinctius* is an ungraded
    degree (GAP-47 family), not stated; *contemplatur* is carried by
    `imaginatur` (no contemplari field; the Pars II modal-regard fields are
    unrelated). Corollary 3p53c deferred. -/
theorem prop_353_mensSeContemplatur (m : Thing) (_hm : Mens m)
    (himag : imaginatur m m)
    (hlaetitia : ∀ (m' : Thing), Mens m' → imaginatur m' m' →
      ∃ j : Thing, Laetitia j) :
    ∃ j : Thing, Laetitia j :=
  hlaetitia m _hm himag

/-- **Prop. III.54** — the mind endeavours to imagine only such things as
    posit its power of acting (registry row 3p54).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is one instantiation of the single §5 bridge `hpotentia`, which
    carries the P3p7 essence move (*mentis conatus sive potentia est ipsa
    mentis essentia*; *essentia … id tantum quod mens est et potest
    affirmat*).

    LA: *Mens ea tantum imaginari conatur quæ ipsius agendi potentiam ponunt.*
    EN (Elwes): "The mind endeavours to conceive only such things as assert
    its power of activity."

    Demonstratio (whole): *Mentis conatus sive potentia est ipsa ipsius mentis
    essentia (per propositionem 7 hujus); mentis autem essentia (ut per se
    notum) id tantum quod mens est et potest, affirmat; at non id quod non
    est neque potest adeoque id tantum imaginari conatur quod ipsius agendi
    potentiam affirmat sive ponit. Q.E.D.*

    Mechanisation: the conclusion is the universal conditional
    `∃ k, conatus k m ∧ ∀ x, conatusAdImaginandum k x → ponitPotentiam x m` —
    the mind's conatus `k` (P3p6 field) is directed at imagining only what
    `ponitPotentiam x m`, *x posits (affirms) m's power of acting*. New
    vocabulary (row ont3-ponitPotentiam): **`ponitPotentiam` reconciled (L4)
    with `ponitExistentiam`** (P3p19: an image posits a thing's EXISTENCE, not
    a mind's power — distinct), with `exprimitPotentiam` (unary: a thing
    expresses God's power — distinct) and with `augetPotentiam` /
    `minuitPotentiam` (an affection increases/diminishes a BODY's power —
    distinct); no register statement ties any of them, and no same-stem field
    for *potentiam ponere* existed. Latin anchor: P3p54 *"quæ ipsius agendi
    potentiam ponunt"*; the demonstratio's *affirmat sive ponit* is folded by
    the text's own *sive* (the `oriturEx` precedent). *conatusAdImaginandum*
    is the existing P3p12 field. P3p7 is priced in `hpotentia`; the theorem
    does not reference `prop_37`. **No `Mens m` hypothesis**: the statement's
    `m` is the subject the text calls *mens*, but the registered content
    (conatus + `ponitPotentiam`) does not need the typing premise, and an
    unused premise would be inert (L3) — the review of P3p50–59 dropped it
    from the signature (the consumer `prop_355` still carries `_hm` for its
    own `hcoercetur`). -/
theorem prop_354_mensPotentiamImaginatur (m : Thing)
    (hconatus : ∃ k : Thing, conatus k m)
    (hpotentia : ∀ (k' : Thing) (x' : Thing), conatus k' m →
      conatusAdImaginandum k' x' → ponitPotentiam x' m) :
    ∃ k : Thing, conatus k m ∧
      ∀ x' : Thing, conatusAdImaginandum k x' → ponitPotentiam x' m := by
  obtain ⟨k, hk⟩ := hconatus
  exact ⟨k, hk, fun x' hx => hpotentia k x' hk hx⟩

/-- **Prop. III.55** — when the mind imagines its own impotence, it is
    thereby saddened (registry row 3p55).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof **consumes `prop_354`** (real call: `prop_354_mensPotentiamImaginatur`
    supplies the mind's conatus and the principle that what it imagines
    posits its power) and then one §5 bridge `hcoercetur`; the bridge carries
    the P3p11 scholium's *conatus coercetur* → sadness step.

    LA: *Cum mens suam impotentiam imaginatur, eo ipso contristatur.*
    EN (Elwes): "When the mind contemplates its own weakness, it feels pain
    thereat."

    Demonstratio (whole): *Mentis essentia id tantum quod mens est et potest,
    affirmat sive de natura mentis est ea tantummodo imaginari quæ ipsius
    agendi potentiam ponunt (per propositionem præcedentem). Cum itaque
    dicimus quod mens dum se ipsam contemplatur, suam imaginatur impotentiam,
    nihil aliud dicimus quam quod dum mens aliquid imaginari conatur quod
    ipsius agendi potentiam ponit, hic ejus conatus coercetur sive (per
    scholium propositionis 11 hujus) quod ipsa contristatur. Q.E.D.*

    Mechanisation: the `obtain` of `prop_354` gives the conatus `k'` and the
    property `∀ x, conatusAdImaginandum k' x → ponitPotentiam x m`; the
    imagined impotence is `imaginatur m m` (the *dum se ipsam contemplatur*
    clause); `hcoercetur` takes both to `∃ s, Tristitia s`. NOT carried
    (disclosed): *impotentiam* has no term at this layer (the layer has the
    positive `ponitPotentiam` / `Agit` vocabulary only, no impotence field),
    and the *coercetur* mechanics have no constraint field — both are priced
    in `hcoercetur`. Corollary 3p55c1, scholium 3p55n1, corollary 3p55c2
    (*Nemo virtutem alicui nisi æquali invidet*) and scholium 3p55n2 deferred.
    -/
theorem prop_355_impotentiaTristitia (m : Thing) (_hm : Mens m)
    (hconatus : ∃ k : Thing, conatus k m)
    (hpotentia : ∀ (k' : Thing) (x' : Thing), conatus k' m →
      conatusAdImaginandum k' x' → ponitPotentiam x' m)
    (himag : imaginatur m m)
    (hcoercetur : ∀ (m' : Thing) (k' : Thing), Mens m' → conatus k' m' →
      (∀ x' : Thing, conatusAdImaginandum k' x' → ponitPotentiam x' m') →
      imaginatur m' m' → ∃ s : Thing, Tristitia s) :
    ∃ s : Thing, Tristitia s := by
  obtain ⟨k', hk', hprinc⟩ :=
    prop_354_mensPotentiamImaginatur m hconatus hpotentia
  exact hcoercetur m k' _hm hk' hprinc himag

/-- **Prop. III.56** — there are as many species of joy, sadness and desire,
    and of every affect compounded of or derived from these (love, hatred,
    hope, fear, etc.), as there are species of objects by which we are
    affected (registry row 3p56).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is one instantiation of the single §5 bridge `hspeciem`, which
    carries the 3p11s/3p1/3p3/2p40s1/2p17s nature-expresses-the-object
    argument and the 3p9s desire limb.

    LA: *Lætitiæ, tristitiæ et cupiditatis et consequenter uniuscujusque
    affectus qui ex his componitur ut animi fluctuationis vel qui ab his
    derivatur nempe amoris, odii, spei, metus etc. tot species dantur quot
    sunt species objectorum a quibus afficimur.*
    EN (Elwes): "There are as many kinds of pleasure, of pain, of desire, and
    of every emotion compounded of these, such as vacillations of spirit, or
    derived from these, such as love, hatred, hope, fear, &c., as there are
    kinds of objects whereby we are affected."

    Demonstratio (close): *… Natura igitur uniuscujusque passionis ita
    necessario debet explicari ut objecti a quo afficimur, natura exprimatur.
    Nempe lætitia quæ ex objecto exempli gratia A oritur, naturam ipsius
    objecti A et lætitia quæ ex objecto B oritur, ipsius objecti B naturam
    involvit atque adeo hi duo lætitiæ affectus natura sunt diversi quia ex
    causis diversæ naturæ oriuntur. … Dantur itaque tot species cupiditatis
    quot sunt species lætitiæ, tristitiæ, amoris etc. et consequenter (per jam
    ostensa) quot sunt objectorum species a quibus afficimur. Q.E.D.*

    Mechanisation: the direction the demonstration establishes is stated —
    two joy affects `a`, `b` whose external cause-objects are distinct
    (`x ≠ y`) are distinct affects (`a ≠ b`), via one bridge `hspeciem`.
    NOT carried (disclosed): the Latin's *tot species dantur quot sunt species
    objectorum* is a cardinality equality of species — unstatable at this
    layer (no counting framework, GAP-8a family); *species* has no type-level
    counterpart; *causæ diversæ naturæ* is encoded by the distinctness of the
    external causes `x ≠ y` (no nature-identity predicate for finite things at
    this layer — Pars I `sameNature` is substance/attribute-based); the desire
    limb (*cupiditas* varies as the affect varies, 3p9s) is priced in
    `hspeciem` and not separately stated (one-place `Cupiditas`, no
    object-indexed desire field); *amor, odium, spes, metus, animi fluctuatio*
    are named in the bridge only (love and hate are fields, hope and fear are
    not — 3p18n2). Scholium 3p56n (luxuria, ebrietas, libido, avaritia,
    ambitio) deferred. -/
theorem prop_356_speciesAffectuum (x y a b : Thing)
    (hlaetitiaA : Laetitia a) (hcausaA : causaExternaAffectus x a)
    (hlaetitiaB : Laetitia b) (hcausaB : causaExternaAffectus y b)
    (hdiversa : x ≠ y)
    (hspeciem : ∀ (a' b' : Thing), Laetitia a' → Laetitia b' →
      causaExternaAffectus x a' → causaExternaAffectus y b' →
      x ≠ y → a' ≠ b') :
    a ≠ b :=
  hspeciem a b hlaetitiaA hlaetitiaB hcausaA hcausaB hdiversa

/-- **Prop. III.57** — the affect of any one individual differs from the
    affect of another individual only insofar as the essence of the one
    differs from the essence of the other (registry row 3p57).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof is one instantiation of the single §5 bridge `hdiscrepat`,
    which carries the A1-after-2p13-lemma appeal and the three-primitive
    affect reduction (3p9s, 3p11s).

    LA: *Quilibet uniuscujusque individui affectus ab affectu alterius tantum
    discrepat quantum essentia unius ab essentia alterius differt.*
    EN (Elwes): "Any emotion of a given individual differs from the emotion of
    another individual, only in so far as the essence of the one individual
    differs from the essence of the other."

    Demonstratio (close): *Hæc propositio patet ex axiomate 1, quod vide post
    lemma 3 scholiumque propositionis 13 partis II. At nihilominus eandem ex
    trium primitivorum affectuum definitionibus demonstrabimus. Omnes affectus
    ad cupiditatem, lætitiam vel tristitiam referuntur ut eorum quas dedimus
    definitiones ostendunt. At cupiditas est ipsa uniuscujusque natura seu
    essentia …*

    Mechanisation: the discriminability direction the demonstration
    establishes is stated — two individuals `x`, `y` with distinct actual
    essences (`estActualisEssentia e x`, `estActualisEssentia f y`, `e ≠ f`),
    affected by affects `a` (`afficiturMente x a`) and `b`
    (`afficiturMente y b`), have `a ≠ b`, via `hdiscrepat`. NOT carried
    (disclosed): the *tantum … quantum* correspondence of degrees is ungraded
    (no degree measure, GAP-47 family; no cardinality, GAP-8a family);
    "essence differs" is encoded as the distinctness `e ≠ f` of the actual
    essences (`estActualisEssentia`, P3p7's field) — the layer has no
    essence-identity relation; *individui* is carried by things with
    `afficiturMente`, the layer's affect-of relation (P3p14), so the animals
    of the scholium are not separately modelled. The demonstration's second
    route (three primitive affects) is priced in `hdiscrepat`. Scholium 3p57n
    (animal affects, the drunkard's joy vs the philosopher's) deferred. -/
theorem prop_357_affectusProEssentia (x y e f a b : Thing)
    (hessX : estActualisEssentia e x)
    (hessY : estActualisEssentia f y)
    (haffectX : afficiturMente x a)
    (haffectY : afficiturMente y b)
    (hdifferunt : e ≠ f)
    (hdiscrepat : ∀ (x' y' e' f' a' b' : Thing),
      estActualisEssentia e' x' → estActualisEssentia f' y' →
      afficiturMente x' a' → afficiturMente y' b' → e' ≠ f' → a' ≠ b') :
    a ≠ b :=
  hdiscrepat x y e f a b hessX hessY haffectX haffectY hdifferunt

/-- **Prop. III.58** — besides joy and desire, which are passions, there are
    other affects of joy and desire which are referred to us insofar as we
    act (registry row 3p58).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof **consumes `prop_353`** (real call: `prop_353_mensSeContemplatur`
    supplies the joy) and then one §5 bridge `hactio` for the joy limb, and
    one §5 bridge `hcupiditas` for the desire limb; the bridges carry
    2p43/2p40s2 (adequate ideas → self-contemplation), 3p1 (adequate idea →
    act) and 3p9 (conatus under clear and confused ideas → desire).

    LA: *Præter lætitiam et cupiditatem quæ passiones sunt, alii lætitiæ et
    cupiditatis affectus dantur qui ad nos quatenus agimus, referuntur.*
    EN (Elwes): "Besides pleasure and desire, which are passivities or
    passions, there are other emotions derived from pleasure and desire, which
    are attributable to us in so far as we are active."

    Demonstratio (close): *Cum mens se ipsam suamque agendi potentiam concipit,
    lætatur (per propositionem 53 hujus) : mens autem se ipsam necessario
    contemplatur quando veram sive adæquatam ideam concipit (per
    propositionem 43 partis II). At mens quasdam ideas adæquatas concipit
    (per scholium II propositionis 40 partis II) : ergo eatenus etiam lætatur
    quatenus ideas adæquatas concipit hoc est (per propositionem 1 hujus)
    quatenus agit. Deinde mens tam quatenus claras et distinctas quam quatenus
    confusas habet ideas, in suo esse perseverare conatur (per propositionem 9
    hujus) : at per conatum cupiditatem intelligimus (per ejusdem scholium);
    ergo cupiditas ad nos refertur etiam quatenus intelligimus sive (per
    propositionem 1 hujus) quatenus agimus. Q.E.D.*

    Mechanisation: the conclusion
    `(∃ j, Laetitia j ∧ Actio m j) ∧ (∃ c, Cupiditas c ∧ Actio m c)` states
    that there exist a joy-affect and a desire-affect that are ACTIONS of `m`
    (`Actio m x := Affectus x ∧ CausaAdequata m x`, D3's EXPLICATIO def in
    Definitions.lean — the text's *ad nos quatenus agimus referuntur*). The
    joy `j` is `prop_353`'s (consumed) and `hactio` turns it into an action;
    `hcupiditas` supplies the desire action. NOT carried (disclosed): the
    *præter lætitiam et cupiditatem quæ passiones sunt* contrast is not a
    separate ¬Passio conjunct (D18's no-exclusivity stance: `CausaAdequata`
    and `CausaInadaequata` are unrelated fields, so ¬Passio is not derivable
    from `Actio`); the 2p43/2p40s2/3p1 steps and the 3p9 conatus-desire
    identification are priced in the bridges. No scholium (verified). -/
theorem prop_358_laetitiaCupiditasActio (m : Thing) (_hm : Mens m)
    (himag : imaginatur m m)
    (hlaetitia : ∀ (m' : Thing), Mens m' → imaginatur m' m' →
      ∃ j : Thing, Laetitia j)
    (hactio : ∀ (m' : Thing) (j' : Thing), Mens m' → imaginatur m' m' →
      Laetitia j' → Actio m' j')
    (hcupiditas : ∀ (m' : Thing), Mens m' →
      ∃ c : Thing, Cupiditas c ∧ Actio m' c) :
    (∃ j : Thing, Laetitia j ∧ Actio m j) ∧
      (∃ c : Thing, Cupiditas c ∧ Actio m c) := by
  obtain ⟨j, hj⟩ := prop_353_mensSeContemplatur m _hm himag hlaetitia
  exact ⟨⟨j, hj, hactio m j _hm himag hj⟩, hcupiditas m _hm⟩

/-- **Prop. III.59** — among all the affects referred to the mind insofar as
    it acts, there are none other than those referred to joy or desire
    (registry row 3p59).

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8).**
    The proof **consumes `prop_358`** (real call:
    `prop_358_laetitiaCupiditasActio` supplies the joy and desire existence
    conjuncts) and invokes two §5 bridges: `htres` (every affect is desire,
    joy or sadness) and `htristitiaNonActio` (P3p11s/3p1: a sad affect is not
    an action).

    LA: *Inter omnes affectus qui ad mentem quatenus agit referuntur, nulli
    alii sunt quam qui ad lætitiam vel cupiditatem referuntur.*
    EN (Elwes): "Among all the emotions attributable to the mind as active,
    there are none which cannot be referred to pleasure or desire."

    Demonstratio (whole): *Omnes affectus ad cupiditatem, lætitiam vel
    tristitiam referuntur ut eorum quas dedimus definitiones ostendunt. Per
    tristitiam autem intelligimus quod mentis cogitandi potentia minuitur vel
    coercetur (per propositionem 11 hujus et ejus scholium) adeoque mens
    quatenus contristatur eatenus ejus intelligendi hoc est ejus agendi
    potentia (per propositionem 1 hujus) minuitur vel coercetur adeoque nulli
    tristitiæ affectus ad mentem referri possunt quatenus agit sed tantum
    affectus lætitiæ et cupiditatis qui (per propositionem præcedentem)
    eatenus etiam ad mentem referuntur. Q.E.D.*

    Mechanisation: *ad mentem quatenus agit referri* is `Actio m a` (D3's
    EXPLICATIO def), *ad lætitiam vel cupiditatem referri* is the disjunction
    `Laetitia a ∨ Cupiditas a` (the text's *vel*, preserved — L7). The
    conclusion conjoins the universal exclusion
    `∀ a, Actio m a → Laetitia a ∨ Cupiditas a` (from `htres` and
    `htristitiaNonActio`, with the Tristitia case refuted) with `prop_358`'s
    existence conjuncts (the *qui … eatenus etiam ad mentem referuntur*
    clause). NOT carried (disclosed): the exclusion is at the level of the
    three primitives (*cupiditas, lætitia, tristitia*) as `htres` gives it;
    the 3p11s/3p1 step is priced in `htristitiaNonActio`. Scholium 3p59n (the
    *fortitudo* / *animositas* / *generositas* passage, the
    praise/blame and pity/superstition remarks) deferred — the affect
    definitions I–XLVIII are encoded (rows 3ad1–3ad48), plus the general definition (row 3agd). -/
theorem prop_359_nulliAliiAffectus (m : Thing) (_hm : Mens m)
    (himag : imaginatur m m)
    (hlaetitia : ∀ (m' : Thing), Mens m' → imaginatur m' m' →
      ∃ j : Thing, Laetitia j)
    (hactio : ∀ (m' : Thing) (j' : Thing), Mens m' → imaginatur m' m' →
      Laetitia j' → Actio m' j')
    (hcupiditas : ∀ (m' : Thing), Mens m' →
      ∃ c : Thing, Cupiditas c ∧ Actio m' c)
    (htres : ∀ a : Thing, Affectus a →
      Cupiditas a ∨ Laetitia a ∨ Tristitia a)
    (htristitiaNonActio : ∀ a : Thing, Tristitia a → ¬ Actio m a) :
    (∀ a : Thing, Actio m a → (Laetitia a ∨ Cupiditas a)) ∧
      ((∃ j : Thing, Laetitia j ∧ Actio m j) ∧
       (∃ c : Thing, Cupiditas c ∧ Actio m c)) := by
  have h58 :=
    prop_358_laetitiaCupiditasActio m _hm himag hlaetitia hactio hcupiditas
  refine ⟨?_, h58⟩
  intro a hact
  rcases htres a hact.1 with hc | hl | ht
  · exact Or.inr hc
  · exact Or.inl hl
  · exact absurd hact (htristitiaNonActio a ht)

end Ethica.Pars3
