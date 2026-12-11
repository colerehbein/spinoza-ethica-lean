/-
  Spinoza, *Ethica* Pars II — the Pars II / Pars I composition hub.

  The hazard (reviewer-flagged, IMP-1): theorems like 2p10 ("substantia
  cogitans et substantia extensa una eademque est substantia") and 2p7
  ("ordo et connexio idearum idem est ac ordo et connexio rerum") need
  BOTH the Pars I causal machinery (`CausalWorld` / `CausalAxioms`) and
  the Pars II vocabulary (`Pars2World` / `Pars2Axioms`) — against the
  SAME world. Composing them with two *ambient* instances would give
  two `EthicaWorld` parent paths which are not defeq at the
  class-generic level — exactly the diamond class `ModalForm.lean`
  documents (the A31 field's import-layering note and the
  `modal_god_witnesses` doc comment), where the composition had to be
  re-elaborated inside the caller instead of calling the consuming
  theorem.

  The decision (DECISIONS D10): composition goes through a single hub
  class, `Pars2CausalWorld (Thing) extends CausalWorld Thing,
  Pars2World Thing` — multi-extends. **The documented fallback
  (instance-quantified `Pars2Axioms` halves per the A31 precedent) was
  priced but NOT needed**: Lean 4.13's structure flattening dedupes the
  shared `EthicaWorld` ancestor, so the hub's structure keeps ONE
  `EthicaWorld` path (through the `CausalWorld` parent) and both parent
  projections (`toCausalWorld`, `toPars2World`) are *defeq* —
  kernel-witnessed by the class-generic `rfl` example directly below
  (and at instance level, over the `SingleSubstance` world, by the
  `rfl` example in `Ethica/Pars2/Models/HubUnit.lean`). Constructing
  the hub
  therefore *is* constructing it with one shared `EthicaWorld` given to
  both parents; a divergent construction is not even expressible
  without bypassing the generated parent projections.

  What the hub buys (machine-checked below and exercised by
  `Ethica/Pars2/Propositions.lean`):
  - instance resolution: `[Pars2CausalWorld Thing]` synthesises
    `CausalWorld`, `Pars2World` and `EthicaWorld` along the one path;
  - cross-layer consumption: Pars I machinery written at
    `[CausalWorld Thing]` strength (e.g. `prop_29_allDeterminedByDivineNature`,
    the P29 determinism core) applies under the hub with its instance
    paths unified against the hub's — the defeq is checked at the call
    site, so any future reshape that breaks it breaks the build there
    too (paired with the MIN-1 drift-guard examples at the bottom of
    this file);
  - the composition model `Ethica/Pars2/Models/HubUnit.lean` proves
    the hub is constructible over a concrete world sharing the
    `SingleSubstance` base.

  Sources: decision row D10 in `docs/DECISIONS.md`; the 'M2
  composition' note in `docs/gaps.md`.
-/
import Ethica.Pars1.Causation
import Ethica.Pars2.Ontology

namespace Ethica.Pars2

open Ethica.Pars1

universe u

/-- **The composition hub**: Pars II vocabulary layered onto the Pars I
    causal layer, sharing the single `EthicaWorld` both extend.

    **vocabulary, not an axiom** — like every class in this
    development, the hub commits no substantive constraint: it is the
    *typing surface* for "the same world carries both the causal
    machinery and the Pars II predicates". The substantive commitments
    stay where they are registered (`Pars2Axioms` fields = Pars II's
    stated axioms 2a1–2a5; `CausalAxioms` fields = Section II/III
    commitments catalogued in `docs/auxiliary_axioms.md`).

    Structure-shape note: with two parents sharing the `EthicaWorld`
    ancestor, Lean flattens the structure (`toCausalWorld` nested; the
    `Pars2World`-specific fields flat) and generates the `toPars2World`
    parent projection *reconstructing* the parent over the one
    available `EthicaWorld` path (`toCausalWorld.toEthicaWorld`). There
    is therefore exactly one `EthicaWorld` path through the hub, and
    the two parent projections agree definitionally (`rfl` — witnessed
    class-generically by the example directly below, and at instance
    level in `Models/HubUnit.lean`). -/
class Pars2CausalWorld (Thing : Type u) extends CausalWorld Thing, Pars2World Thing

/-! ## The hub's projection defeq — the class-generic witness

  (Task-2 review fold-in: the docstrings above pointed at an `rfl`
  example "below" that actually lived in `Models/HubUnit.lean`; the
  witness now lives in BOTH places — this class-generic example here,
  and the instance-level example over the `SingleSubstance` world in
  `HubUnit.lean`. No substance change.) -/

section hub_rfl
variable {Thing : Type u} [Pars2CausalWorld Thing]

/-- The two parent projections of the hub share the one `EthicaWorld`
    path — definitionally, for every `Thing`, kernel-checked. -/
example (h : Pars2CausalWorld Thing) :
    (h.toPars2World).toEthicaWorld = h.toCausalWorld.toEthicaWorld := rfl

end hub_rfl

/-! ## The hub under the full axiom stack -/

section hub
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]
  [Pars2Axioms Thing]
open EthicaWorld Pars2World

/-- **Composition bridge** (the IMP-1 test theorem): under the hub,
    Pars I's A13 (`ax_substance_involves_existence`, via the
    `CausalAxioms` → `Pars1Axioms` parent) and Pars II's 2a1
    (`ax21_hominisEssentiaNonInvolvitExistentiam`, via the `Pars2Axioms`
    field) are both available and both speak of the *same*
    `involvesExistence` — the same `EthicaWorld` path. Their pairing is
    the substance/man contrast 2p10's *demonstratio* runs on ("Esse
    enim substantiæ involvit necessariam existentiam … quod (per
    axioma 1 hujus) est absurdum"): substances involve necessary
    existence, human individuals do not.

    A diamond here — two non-defeq `EthicaWorld` paths — would make the
    two field references elaborate against different instances and
    this theorem (and every cross-layer consumer in
    `Propositions.lean`) fail to typecheck. -/
theorem hub_substanceHomoContrast :
    (∀ s : Thing, Substance s → involvesExistence s) ∧
    (∀ x : Thing, Homo x → ¬ involvesExistence x) :=
  ⟨fun s hs => Pars1Axioms.ax_substance_involves_existence s hs,
   fun x hx => Pars2Axioms.ax21_hominisEssentiaNonInvolvitExistentiam x hx⟩

end hub

/-! ## MIN-1 drift guard — `InGod` must keep its raw unfolding

  The A31 field `ax_inGod_under_infinite_intellect` states its
  antecedent in the *raw unfolded form* of `InGod`
  (`inAnother x ∨ x = god hexists`) rather than the `InGod` name — the
  import-layering note on the field documents why (`Causation.lean`
  sits below `Ontology2.lean`, where `InGod` is defined). The coupling
  is definitional: `InGod hexists x` *is* that disjunction. If either
  side is ever reshaped (the disjuncts reordered, the identity case
  re-read, the definition moved to another layer), the A31 field would
  silently decouple from every `InGod`-typed hypothesis the consumers
  thread — the examples below turn that silent decoupling into a build
  failure. They live in THIS file because it is the one file that
  imports both `Causation` (the field) and `Ontology2` (via
  `Pars2.Ontology` — the `InGod` definition); the ModalForm precedent
  has the same shape but sits above both. -/

section drift_guard
variable {Thing : Type u} [CausalWorld Thing] [CausalAxioms Thing]
open EthicaWorld Ethica.Pars1 Ethica.Pars1.CausalWorld

/-- Drift guard 1: `InGod`'s definition must remain *definitionally*
    its raw unfolding — `Iff.rfl` proof obligation. -/
example (hexists : ∃ g : Thing, IsGod g) (x : Thing) :
    (inAnother x ∨ x = god hexists) ↔ InGod hexists x := Iff.rfl

/-- Drift guard 2: an `InGod`-typed hypothesis must remain directly
    consumable by the A31 field without re-derivation — the exact
    composition every coverage-consuming theorem performs. -/
example (hexists : ∃ g : Thing, IsGod g) (x : Thing) :
    InGod hexists x → caditIntellectumInfinitum x :=
  CausalAxioms.ax_inGod_under_infinite_intellect hexists x

end drift_guard

end Ethica.Pars2
