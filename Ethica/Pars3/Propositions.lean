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
    of the 2p11c arc (GAP-40's family). -/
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

end Ethica.Pars3
