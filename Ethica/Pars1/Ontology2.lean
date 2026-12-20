/-
  Spinoza, *Ethica* Pars I — Ontology extensions for the P15–P36 arc.

  Vocabulary needed by the propositions after Prop. XIV: the named
  unique substance (`god`), the "in God" relation (`InGod`, with
  Spinoza's self-inherence subtlety handled), the natura naturans /
  natura naturata distinction (P29 scholium), the mode-of-thought
  predicates (`Intellect`, `Will`; P31), and the two infinite-mode
  predicates (`ImmediateInfiniteMode`, `MediateInfiniteMode`;
  P21–P23 with the P28 scholium).

  -- Design note on `god` --------------------------------------------
  `prop_14_onlyGodIsSubstance` (Propositions.lean) proves the
  *uniqueness* content of Prop. XIV — every substance equals any
  given `IsGod` — but its statement is universally quantified over
  an `IsGod` argument and does not by itself yield a named witness.
  God's *existence* (Prop. XI) is deferred (registry row 1p11; the
  critical-path note in docs/coverage.md). We therefore define `god`
  by `Classical.choice` relative to an *explicit existence
  hypothesis* `hexists : ∃ g : Thing, IsGod g`, threaded through
  every definition and theorem in this file that names God. This
  follows the hypothesis-premise discipline of docs/gaps.md §5
  (explicit hypotheses, never forward-reference axioms): **no new
  axiom is introduced in this file**, and nothing needs registering
  in docs/auxiliary_axioms.md on this account. When Prop. XI is
  mechanised, the `hexists` premise becomes provable and the
  parameter can be dropped wholesale.

  -- Design note on `InGod` and self-inherence ------------------------
  The base `EthicaWorld` has no binary "in" relation — only the
  unary `inItself` / `inAnother` halves of A1 (Def. III / Def. V).
  Post-P14 monism identifies the only possible "other" with God, so
  `inAnother x` is read as "x is in God", and the second disjunct
  `x = god hexists` carries God's own case: Spinoza's P15
  demonstration includes God himself, who is *in se* per Def. III.
  The encoding is definitional — it costs no axiom (hence no
  auxiliary_axioms.md registration) and makes `god` count as in-God.
-/
import Ethica.Pars1.Definitions
import Ethica.Pars1.Axioms
import Ethica.Pars1.Propositions

namespace Ethica.Pars1

universe u

open EthicaWorld

/-! ## The named unique substance (`god`) -/

section ont_god
variable {Thing : Type u} [EthicaWorld Thing]

/-- [ont-god] LA: "Hinc clarissime sequitur IÉ Deum esse unicum hoc est" /
    EN: "Clearly, therefore : 1. God is one, that is"

    The unique substance of Pars I, named. Existence of an `IsGod` is
    the deferred content of Prop. XI (registry row 1p11), so the
    witness is extracted from an explicit existence hypothesis via
    `Classical.choice` rather than committed as an axiom; uniqueness
    is exactly `prop_14_onlyGodIsSubstance`'s content. When Prop. XI
    is mechanised the `hexists` premise becomes provable and the
    parameter can be dropped wholesale. -/
noncomputable def god (hexists : ∃ g : Thing, IsGod g) : Thing :=
  Classical.choose hexists

/-- [ont-god_isGod] Latin/elwes null: helper of [ont-god]; no direct
    source anchor — the named witness unpacks the existence
    hypothesis via `Classical.choose_spec`. Anchor: 1p14c1 / ont-god. -/
theorem god_isGod (hexists : ∃ g : Thing, IsGod g) :
    IsGod (god hexists) :=
  Classical.choose_spec hexists
end ont_god

section ont_god_unique
variable {Thing : Type u} [EthicaWorld Thing] [Pars1Axioms Thing]

/-- [ont-god_unique] Latin/elwes null: the uniqueness content of
    Prop. XIV routed through the named witness — any `IsGod`
    coincides with `god hexists`. Anchor: 1p14. -/
theorem god_unique (hexists : ∃ g : Thing, IsGod g)
    (g' : Thing) (hgod' : IsGod g') : g' = god hexists :=
  prop_14_onlyGodIsSubstance (god hexists) (god_isGod hexists) g'
    hgod'.1
end ont_god_unique

/-! ## "In God" (`InGod`) -/

section ont_inGod
variable {Thing : Type u} [EthicaWorld Thing]

/-- [ont-InGod] LA: "Quicquid est, in Deo est et nihil sine Deo esse neque concipi potest" /
    EN: "Whatsoever is, is in God, and without God nothing can be, or be conceived"

    'x is in God'. Self-inherence subtlety: the base `EthicaWorld`
    has no binary "in" relation — only the unary `inItself` /
    `inAnother` halves of A1 (Def. III / Def. V). Post-P14 monism
    identifies the only possible "other" with God, so `inAnother x`
    is read as "x is in God"; the second disjunct `x = god hexists`
    carries God's own case, since Spinoza's P15 demonstration
    includes God himself, who is *in se* per Def. III. Definitional —
    it costs no axiom and needs none registered in
    docs/auxiliary_axioms.md.

    Reviewer's edge (Task 7 review): `InGod` is defined at
    `EthicaWorld` strength; the post-P14 reading
    `inAnother ⇒ in God` is licensed only under `Pars1Axioms` — a
    model with an `IsGod` witness AND a genuine second-substance
    `inAnother` relation would over-include. Downstream proofs (P15,
    in `Propositions2.lean`) run under `[Pars1Axioms Thing]`, which
    is where the licensing lives; the bare-[EthicaWorld] definition
    stays syntactically available but carries no monistic
    commitment. -/
def InGod (hexists : ∃ g : Thing, IsGod g) (x : Thing) : Prop :=
  inAnother x ∨ x = god hexists

/-- [ont-god_isInGod] Self-inherence witness: God is in God, via the
    identity disjunct of `InGod` (P15 includes God himself; Def. III:
    God is *in se*). Latin/elwes null: helper of [ont-InGod]; anchor
    1p15. -/
theorem god_isInGod (hexists : ∃ g : Thing, IsGod g) :
    InGod hexists (god hexists) :=
  Or.inr rfl
end ont_inGod

/-! ## Natura naturans / natura naturata (P29 scholium) -/

section ont_natura
variable {Thing : Type u} [EthicaWorld Thing]

/-- [ont-NaturaNaturans] LA: "per Naturam naturantem nobis intelligendum est id quod in se est et per se concipitur" /
    EN: "by nature viewed as active we should understand that which is in itself, and is conceived through itself"

    Natura naturans (P29 scholium): substance and "those attributes of
    substance, which express eternal and infinite essence". Elwes's
    gloss continues "in other words God, in so far as he is considered
    as a free cause" (per P14 corollary I and P17 corollary II), so
    the predicate is read post-P14: a substance, or an
    essence-expressing attribute of a substance. Needs no `hexists`
    parameter — the definition stays in `Substance`/`Attribute`
    vocabulary without naming God.

      **Reconciled (L4) with `NaturaNaturata`**: distinct fields — P29 scholium's active nature (substance / essence-expressing attribute) vs passive nature (modes in God); same *natura* stem, no register statement ties them. -/
def NaturaNaturans (x : Thing) : Prop :=
  Substance x ∨ ∃ s : Thing, Substance s ∧ Attribute x s ∧
    expressesEternalEssence x

/-- [ont-NaturaNaturata] LA: "Per naturatam autem intelligo id omne quod ex necessitate Dei naturæ sive uniuscujusque Dei attributorum sequitur" /
    EN: "By nature viewed as passive I understand all that which follows from the necessity of the nature of God, or of any of the attributes of God"

    Natura naturata (P29 scholium): the modes of God's attributes,
    "in so far as they are considered as things which are in God, and
    which without God cannot exist or be conceived" — `Mode x`
    supplies the without-God clause, `InGod hexists x` the in-God
    clause. God himself is excluded: God is substance, not mode.

    Note the scholium's defining phrase — "id omne quod ex necessitate
    Dei naturæ sive uniuscujusque Dei attributorum **sequitur**" —
    contains a *follows-from* clause that this encoding drops in
    favour of the extensional `Mode ∧ InGod` reading: the
    follows-from relation had no primitive when this definition was
    written. That dropped clause is GAP-17-adjacent — both halves of
    the disjunction now exist as `CausalWorld` fields
    (`sequiturAbsolutaNatura` and `sequiturModificato`, landed with
    P21–P23), but the NaturaNaturata refinement itself stays
    deferred (it would move this definition to `CausalWorld`
    strength and ripple through `Intellect` / `Will`); recorded in
    GAP-17.

      **Reconciled (L4) with `NaturaNaturans`**: distinct fields — passive nature (modes in God) vs active nature (substance / essence-expressing attribute); same *natura* stem, no register statement ties them. -/
def NaturaNaturata (hexists : ∃ g : Thing, IsGod g) (x : Thing) :
    Prop :=
  Mode x ∧ InGod hexists x
end ont_natura

/-! ## Modes of thought: intellect and will (P31) -/

section ont_thought
variable {Thing : Type u} [EthicaWorld Thing]

/-- [ont-Intellect] LA: "Intellectus actu sive is finitus sit sive infinitus, ut et voluntas, cupiditas, amor etc. ad Naturam naturatam" /
    EN: "The intellect in function, whether finite or infinite, as will, desire, love, &c., should be referred to passive nature"

    'x is intellect-in-act' (P31). Spinoza's demonstration analyses
    intellect as "certum tantum modus cogitandi" — a determinate mode
    of thinking, conceived through the attribute of thought. The
    thought-attribute decomposition awaits Pars II idea/ideatum
    machinery — GAP-16 — so the predicate is a thin alias over
    `NaturaNaturata`, exactly as `Free` / `Constrained` are thin
    aliases pending Pars II (GAP-9). -/
def Intellect (hexists : ∃ g : Thing, IsGod g) (x : Thing) : Prop :=
  NaturaNaturata hexists x

/-- [ont-Will] LA: "Intellectus actu sive is finitus sit sive infinitus, ut et voluntas, cupiditas, amor etc. ad Naturam naturatam" /
    EN: "The intellect in function, whether finite or infinite, as will, desire, love, &c., should be referred to passive nature"

    'x is will' (P31): co-listed with intellect in P31's statement
    ("ut et voluntas, cupiditas, amor etc."). Same GAP-16 caveat as
    [ont-Intellect]: thin alias over `NaturaNaturata` until the
    thought-attribute machinery distinguishes the modes of thought. -/
def Will (hexists : ∃ g : Thing, IsGod g) (x : Thing) : Prop :=
  NaturaNaturata hexists x
end ont_thought

/-! ## Infinite modes (P21–P23; P28 scholium) -/

section ont_infinite_modes
variable {Thing : Type u} [CausalWorld Thing]
open CausalWorld

/-- [ont-ImmediateInfiniteMode] LA: "Cum quædam a Deo immediate produci debuerunt videlicet ea quæ ex absoluta ejus natura necessario sequuntur" /
    EN: "As certain things must be produced immediately by God, namely those things which necessarily follow from his absolute nature"

    An *immediate* infinite mode (P21; P28 scholium): what follows
    directly from the absolute nature of an attribute of God. P23
    gives the extensional side — every mode that exists necessarily
    and infinitely is an infinite mode of this or the mediate kind.

    **Refined per GAP-17's resolution path** (landed alongside
    P21–P23): the following-from primitive `sequiturAbsolutaNatura`
    (`CausalWorld`, P16 vocabulary) now distinguishes this shell from
    its mediate sibling:
    `ImmediateInfiniteMode x := Mode x ∧ sequiturAbsolutaNatura x`.
    The shell is still *definitional* — it says what an immediate
    infinite mode is (a mode following from an attribute's absolute
    nature), not that any exist or that they are infinite; P21's
    eternal half is mechanised under an explicit §5 persistence
    hypothesis (`prop_21_eternal`, GAP-27) and the 'infinita' half
    has no encoding (GAP-26, the GAP-8a/18 cardinality family).
    `prop_21_immediateShell` (`Propositions3.lean`) is the P21
    anchor. -/
def ImmediateInfiniteMode (x : Thing) : Prop :=
  Mode x ∧ sequiturAbsolutaNatura x

/-- [ont-MediateInfiniteMode] LA: "alia mediantibus his primis quæ tamen sine Deo nec esse nec concipi possunt" /
    EN: "through the means of these primary attributes, which, nevertheless, can neither exist nor be conceived without God"

    A *mediate* infinite mode (P22; P28 scholium's "mediantibus his
    primis"): what follows from an attribute of God *as modified*.

    **Refined per GAP-17's resolution path** (landed alongside
    P21–P23, once the mediate-side primitive `sequiturModificato`
    joined the `CausalWorld` fields — the pair refinement was
    deliberately withheld earlier because refining only one side
    would make `ImmediateInfiniteMode ⊆ MediateInfiniteMode`
    extensionally, which is wrong):
    `MediateInfiniteMode x := Mode x ∧ sequiturModificato x`.
    Same definitional caveat as [ont-ImmediateInfiniteMode]: the
    shell says what a mediate infinite mode is; existence, eternity
    (`prop_22_eternal`, GAP-27) and infinitude (GAP-26) are the
    theorems' and gaps' business, not the shell's. P22's
    modification-condition flattening caveat lives on the
    `sequiturModificato` field doc (Causation.lean). -/
def MediateInfiniteMode (x : Thing) : Prop :=
  Mode x ∧ sequiturModificato x
end ont_infinite_modes

/-! ## Divine power (P34) -/

section ont_power
variable {Thing : Type u} [CausalWorld Thing]
open EthicaWorld CausalWorld

/-- [ont-PotentiaDei] LA: "Dei potentia est ipsa ipsius essentia" /
    EN: "God's power is identical with his essence"

    The divine power (P34): the demonstratio's own reading — "ex
    sola enim necessitate Dei essentiæ sequitur Deum esse causam
    sui … et omnium rerum. Ergo potentia Dei qua ipse et omnia sunt
    et agunt, est ipsa ipsius essentia" — the power *qua which* God
    himself and all things are and act. Definitional packaging
    (vocabulary, not an axiom) over the `Cause` vocabulary: God's
    self-sustenance (`causaSui`, Def. I — A13 / P7) plus universal
    causation (the P16 Corollary I machinery). No substantive
    constraint is committed on the predicate itself — P34's content
    claim is mechanised as `prop_34_potentiaEssentia`
    (`Propositions7.lean`) under the §5 hypothesis set (GAP-21 +
    GAP-24). The identity claim flattens: essences are not Things
    (the GAP-30 machinery note), so "power = essence" is mechanised
    as the derivational direction (essence → power) in this
    packaged vocabulary. -/
def PotentiaDei (hexists : ∃ g : Thing, IsGod g) : Prop :=
  causaSui (god hexists) ∧ ∀ x : Thing, Cause (god hexists) x
end ont_power

/-! ## Bridges -/

section ont_bridges
variable {Thing : Type u} [EthicaWorld Thing] [Pars1Axioms Thing]

/-- [ont-inGod_of_substance] Post-P14: every substance is in God
    (the substance case of P15). Routes
    `prop_14_onlyGodIsSubstance` through the named witness into the
    identity disjunct of `InGod`. Latin/elwes null: bridge lemma; no
    direct source anchor. Anchor: 1p14 / 1p15. -/
theorem inGod_of_substance (hexists : ∃ g : Thing, IsGod g)
    (x : Thing) (hx : Substance x) : InGod hexists x :=
  Or.inr (prop_14_onlyGodIsSubstance (god hexists) (god_isGod hexists)
    x hx)
end ont_bridges

end Ethica.Pars1
