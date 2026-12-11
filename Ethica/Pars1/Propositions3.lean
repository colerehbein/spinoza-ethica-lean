/-
  Spinoza, *Ethica* Pars I — Propositiones (XXI–XXIII), the
  infinite-mode cluster.

  This file continues `Propositions2.lean` into the P21–P23 arc,
  where the infinite-mode shells of `Ontology2.lean` (refined this
  task per GAP-17's resolution path, once the mediate-side
  primitive `sequiturModificato` joined the `CausalWorld` fields)
  become the working vocabulary. Idiom mirrors the sibling files:
  each proof cites the same Definition / Axiom / Proposition
  Spinoza cites, and every divergence is tracked in `docs/gaps.md`.

  -- Prop. XXI --------------------------------------------------------
  The statement ("Omnia quæ ex absoluta natura alicujus attributi
  Dei sequuntur, semper et infinita existere debuerunt sive per idem
  attributum æterna et infinita sunt") is a conjunction of two
  halves, and the mechanisation is honest about the split:
  - the *eternal* half ("per idem attributum æterna sunt") is
    mechanised under an explicit §5 persistence hypothesis — the
    *demonstratio*'s reductio ("ultra limites durationis ideæ Dei
    cogitatio sine idea Dei existere debebit … contra hypothesin")
    presupposes that a necessary consequence of an eternally-
    existing nature cannot lapse; that persistence premise is
    assumption-like (commentary-flagged), so it is an explicit
    theorem hypothesis, not an axiom — GAP-27, A33-candidate.
  - the *infinite* half ("infinita") has no encoding at all: no
    cardinality machinery exists (the GAP-8a/18 family) — GAP-26.
  The immediate-mode shell packaging (`prop_21_immediateShell`) is
  definitional and comes free with the GAP-17 shell refinement.

  -- Prop. XXII --------------------------------------------------------
  "Hujus propositionis demonstratio procedit eodem modo ac
  demonstratio præcedentis" — the mediate companion, same shape:
  mediate shell packaging + eternal half under its own §5
  persistence hypothesis (GAP-27); infinite half GAP-26. The
  modifying modification's necessary-and-infinite existence
  (P22's "tali modificatione quæ et necessario et infinita per idem
  existit") is folded into `sequiturModificato`'s intended reading —
  flattening caveat on the field doc (Causation.lean).

  -- Prop. XXIII --------------------------------------------------------
  The extensional converse ("Omnis modus qui et necessario et
  infinitus existit, necessario sequi debuit vel ex absoluta natura
  alicujus attributi Dei vel ex aliquo attributo modificato …") —
  what justifies reading the infinite-mode shells extensionally
  (the `Ontology2.lean` GAP-17 note). The *demonstratio* routes
  through P15 (the mode is in God and conceived through God alone)
  and the Def. VIII identification ("in infinitatem et necessitatem
  existentiæ sive (quod per definitionem 8 idem est) æternitatem
  exprimere"), then leaps from "conceived through God" to "follows
  from an attribute, immediately or mediately" — the leap is the
  explicit `hextcover` hypothesis (GAP-28, A34-candidate); the
  theorem is the shell packaging of that coverage under the eternal
  reading of the antecedent. The 'infinitus' conjunct of the
  antecedent is GAP-26.
-/
import Ethica.Pars1.Definitions
import Ethica.Pars1.Axioms
import Ethica.Pars1.Causation
import Ethica.Pars1.Propositions
import Ethica.Pars1.Ontology2
import Ethica.Pars1.Propositions2

namespace Ethica.Pars1

universe u

/-! ### Propositio XXI -/

section prop_21
variable {Thing : Type u} [CausalWorld Thing]
open EthicaWorld CausalWorld

/-- Prop. XXI — the immediate-mode shell packaging.

    LA: *Omnia quæ ex absoluta natura alicujus attributi Dei
    sequuntur, semper et infinita existere debuerunt sive per idem
    attributum æterna et infinita sunt.*
    EN (Elwes): "All things which follow from the absolute nature of
    any attribute of God must always exist and be infinite, or, in
    other words, are eternal and infinite through the said
    attribute."

    The refined shell (`ImmediateInfiniteMode := Mode ∧
    sequiturAbsolutaNatura`, GAP-17) makes this definitional: a mode
    following from an attribute's absolute nature *is* an immediate
    infinite mode, exactly the demonstratio's "id debet necessario
    esse infinitum … Nota hoc idem esse affirmandum de quacunque re
    quæ in aliquo Dei attributo ex Dei absoluta natura necessario
    sequitur" read at the vocabulary level. The shell carries the
    *immediate* classification, not the theorem's infinite/eternal
    content — those are `prop_21_eternal` (GAP-27) and GAP-26. -/
theorem prop_21_immediateShell (x : Thing) (hmode : Mode x)
    (hseq : sequiturAbsolutaNatura x) : ImmediateInfiniteMode x :=
  ⟨hmode, hseq⟩

/-- Prop. XXI — the eternal half.

    LA: *… sive per idem attributum æterna et infinita sunt.*
    EN (Elwes): "… are eternal and infinite through the said
    attribute" (eternal half).

    **Not derivable unconditionally — explicit-hypothesis form
    (gaps.md §5)**. The *demonstratio* of the second point is a
    reductio: the attribute exists necessarily and immutably (P11 +
    P20 Corollary II), so beyond the hypothesised duration-limits of
    the follower, the attribute would "existere sine" its necessary
    consequence — "atqui hoc est contra hypothesin; supponitur enim
    ex data cogitatione necessario sequi ideam Dei". The suppressed
    premise is the *eternity-of-consequences persistence* step:
    what necessarily follows from an eternally-existing divine
    nature itself involves existence. That is a substantive,
    commentary-flagged assumption (the classical "what follows from
    the eternal cannot lapse" step), so it enters as the explicit
    `hpersist` hypothesis per §5 — an A33-candidate tracked as
    GAP-27. Mechanically: `hpersist` yields `involvesExistence x`,
    and A32 (Def. VIII bridge, `ax_eternal_iff_involvesExistence`)
    turns that into `Eternal x` — the same A13 + A32 route P19
    runs, one link upstream.

    **A32-flattening caveat** (auxiliary_axioms.md §I): the eternity
    delivered here is the base layer's flattened *essential
    existence* reading, weaker than Def. VIII's full "existence
    conceived necessarily to follow from the definition"; the
    necessity half is restored only at the modal layer (A18). The
    `per idem attributum` clause — eternity *through the same
    attribute* — is carried by the primitive's implicit
    attribute-existential (see GAP-18's parameterised refinement).

    The *infinite* half ("infinita") has no encoding: no cardinality
    machinery exists in the project (the GAP-8a / GAP-18 family) —
    GAP-26. -/
theorem prop_21_eternal [Pars1Axioms Thing]
    (hpersist : ∀ x : Thing, sequiturAbsolutaNatura x →
      involvesExistence x)
    (x : Thing) (hseq : sequiturAbsolutaNatura x) : Eternal x :=
  (Pars1Axioms.ax_eternal_iff_involvesExistence x).mpr (hpersist x hseq)

end prop_21

/-! ### Propositio XXII -/

section prop_22
variable {Thing : Type u} [CausalWorld Thing]
open EthicaWorld CausalWorld

/-- Prop. XXII — the mediate-mode shell packaging.

    LA: *Quicquid ex aliquo Dei attributo quatenus modificatum est
    tali modificatione quæ et necessario et infinita per idem
    existit, sequitur, debet quoque et necessario et infinitum
    existere.*
    EN (Elwes): "Whatsoever follows from any attribute of God, in so
    far as it is modified by a modification, which exists
    necessarily and as infinite, through the said attribute, must
    also exist necessarily and as infinite."

    The refined shell (`MediateInfiniteMode := Mode ∧
    sequiturModificato`, GAP-17) makes this definitional: a mode
    following from an attribute *as modified* is a mediate infinite
    mode — the P28 scholium's "alia mediantibus his primis". Same
    shell caveat as `prop_21_immediateShell`: classification only;
    the theorem content is `prop_22_eternal` (GAP-27) + GAP-26. Note
    the modification-condition flattening caveat on the
    `sequiturModificato` field doc: P22's "tali modificatione quæ et
    necessario et infinita per idem existit" constrains the
    *modifying modification*, which the unary primitive folds into
    its intended reading (it must also serve P28's finite side
    later, where the condition differs). -/
theorem prop_22_mediateShell (x : Thing) (hmode : Mode x)
    (hmod : sequiturModificato x) : MediateInfiniteMode x :=
  ⟨hmode, hmod⟩

/-- Prop. XXII — the eternal half.

    LA: *… debet quoque et necessario et infinitum existere.*
    EN (Elwes): "… must also exist necessarily and as infinite"
    (necessarily-exists/eternal half).

    The *demonstratio* is one line: "Hujus propositionis
    demonstratio procedit eodem modo ac demonstratio præcedentis" —
    the same method as P21. Mechanised accordingly: the same §5
    persistence step, mediate side — what follows from an attribute
    of God *as modified* involves existence (an A33-candidate
    sibling hypothesis, GAP-27) — then A32 (Def. VIII) flips
    `involvesExistence` into `Eternal`. Kept as a *separate*
    hypothesis from `prop_21_eternal`'s `hpersist`: the immediate
    and mediate persistence commitments are independent bridges, and
    a caller believing only one of them should not have to pay for
    the other. The infinite half is GAP-26; the modification-
    infinity condition is folded into `sequiturModificato`'s
    intended reading (flattening caveat, Causation.lean field doc). -/
theorem prop_22_eternal [Pars1Axioms Thing]
    (hpersistMed : ∀ x : Thing, sequiturModificato x →
      involvesExistence x)
    (x : Thing) (hmod : sequiturModificato x) : Eternal x :=
  (Pars1Axioms.ax_eternal_iff_involvesExistence x).mpr
    (hpersistMed x hmod)

end prop_22

/-! ### Propositio XXIII -/

section prop_23
variable {Thing : Type u} [CausalWorld Thing]
open EthicaWorld CausalWorld

/-- Prop. XXIII — the extensional converse (shell reading).

    LA: *Omnis modus qui et necessario et infinitus existit,
    necessario sequi debuit vel ex absoluta natura alicujus
    attributi Dei vel ex aliquo attributo modificato modificatione
    quæ et necessario et infinita existit.*
    EN (Elwes): "Every mode, which exists both necessarily and as
    infinite, must necessarily follow either from the absolute
    nature of some attribute of God, or from an attribute modified
    by a modification which exists necessarily, and as infinite."

    **This is what justifies the shells' extensional reading** (the
    `Ontology2.lean` GAP-17 note): every necessarily-and-infinitely
    existing mode lands in one of the two infinite-mode shells.

    **Encoding choice (justified)**. The *demonstratio* routes:
    Def. V (the mode is in another) → P15 (in God alone, conceived
    through God alone) → "si ergo modus concipitur necessario
    existere et infinitus esse, utrumque hoc debet necessario
    concludi sive percipi per aliquod Dei attributum quatenus idem
    concipitur infinitatem et necessitatem existentiæ sive (quod per
    definitionem 8 idem est) æternitatem exprimere hoc est (per
    definitionem 6 et propositionem 19) quatenus absolute
    consideratur" → therefore the mode follows from an attribute's
    absolute nature, "vel immediate (de quo vide propositionem 21)
    vel mediante aliqua modificatione" (P22). Two gaps price the
    route:
    - the leap from "conceived through God" to "follows from an
      attribute, immediately or mediately" is a conceptual→
      ontological-coverage commitment the stated register does not
      derive — supplied as the explicit `hextcover` hypothesis per
      §5 (an A34-candidate tracked as GAP-28);
    - the *antecedent* reading: "necessarily exists and infinite" —
      qua the demonstratio's own Def. VIII identification — collapses
      to eternity (`Eternal x`); the *infinitus* conjunct itself has
      no encoding (GAP-26). The theorem therefore takes `Mode x ∧
      Eternal x` as the faithful mechanised antecedent.

    The proof is then the shell packaging of `hextcover`'s
    disjunction (definitional, GAP-17 shells). The reverse direction
    (shells → eternal) is P21/P22's business — `prop_21_eternal` /
    `prop_22_eternal` under GAP-27. -/
theorem prop_23_extensional
    (hextcover : ∀ x : Thing, Mode x → Eternal x →
      sequiturAbsolutaNatura x ∨ sequiturModificato x)
    (x : Thing) (hmode : Mode x) (het : Eternal x) :
    ImmediateInfiniteMode x ∨ MediateInfiniteMode x := by
  rcases hextcover x hmode het with hseq | hmod
  · exact Or.inl ⟨hmode, hseq⟩
  · exact Or.inr ⟨hmode, hmod⟩

end prop_23

end Ethica.Pars1
