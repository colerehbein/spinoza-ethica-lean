/-
  Spinoza, *Ethica* Pars I — non-vacuity witness for the expression relation
  `exprimit` (row `ont-exprimit`) and for 1p25c's priced step.

  The finding this file closes (kernel-checked): every `EthicaWorld`
  instance in the repository sets `exprimit _ _ := False`, so
  `prop_25c_modiExprimunt`'s hypothesis `hmodiExprimit` was satisfiable
  only vacuously — zero call sites, uninhabited relation. A relation
  every instance empties is untested; the theorems that consume it are
  then true of no world in particular. The `PostulateWitness` precedent
  (and its `cm2p7_parallelismInstance` registry row) exists exactly to
  prevent that, and this file applies it to `exprimit`.

  The witness universe (`Ew`, two elements):
  - `god`  — the one substance (God);
  - `modus` — a particular thing that is not God, hence a mode
    (`Mode Ew.modus` = `inAnother ∧ conceivedThroughAnother`, both
    decided by `modus ≠ god`).

  **What is forced here, and what is chosen.** What is forced is the
  OBJECT vocabulary. The base layer reads
  `intellectPerceivesAsEssence s a := a = Ew.god` (the
  `PostulateWitness` / `ParallelismBench` reading), so
   `Attribute a s` unfolds to `Substance s ∧ a = Ew.god`, so `god` is the
   only attribute of God **this world's perception reading** can name. That
   is a fact about the reading, not a fact about the axioms: since D23 (not
   D22) an attribute is no longer a substance by inference, and the collapse
   `Attribute a s → a = s` carries the premise `inItself a`
   (`attribute_collapse_if_in_itself`, `Ethica/Pars1/AttributeCollapse.lean:124`);
   its corollary `distinct_attributes_not_both_inItself` (`:149`) forbids
   two *distinct* attributes of one substance only when **both** are in
   themselves. Here `inItself` and `perSeConceived` are the same predicate
   (`x = Ew.god`), so restricted A8 closes by `Iff.rfl` exactly as the old
   unconditional A8 did — the world does not distinguish them, and the
   one-attribute count follows from `intellectPerceivesAsEssence _ a :=
   a = Ew.god`, not from any axiom (rows `cm1-attrCollapse-conditional`,
   `cm1-attrCollapse-notBoth`; GAP-49: plurality PERMITTED, UNREALIZED in
   any committed `Pars1Axioms` model). Any relation reading "x expresses an
   attribute of God" therefore can only take `god` in its object slot —
   hence `exprimit _ y := y = Ew.god`. Whether that relation is INHABITED at
   all is the free choice, and it is the choice that turns this world
   into a witness: the field is unconstrained vocabulary
   (`Definitions.lean`: "a world may make it empty or total"), and
   `Models/PostulateWitness.lean` reads the SAME
   `intellectPerceivesAsEssence _ a := a = Pw.god` yet sets
   `exprimit _ _ := False` — which is what this file did as first
   landed. Disclosed: this is a ONE-ATTRIBUTE world, and the CAUSE is
   the perception reading plus the collapse (GAP-49), not GAP-8's
   cardinality clause — GAP-8 forbids "infinitely many" and says nothing
   about "two". The witness shows the relation inhabited and its consuming
   hypotheses satisfiable, NOT that `exprimit` distinguishes attributes.

  What is kernel-checked here (all four facts, every proof closed, none by
  `False.elim`):
  - `exprimitInhabited` — `∃ x y : Ew, exprimit x y`. The relation has a
    non-empty graph (`(modus, god)`), so it is not the empty relation
    the other instances make it;
  - `modiExprimitHolds` — `hmodiExprimit`'s exact shape holds
    (`∀ y, Mode y → ∃ a, Attribute a god ∧ exprimit y a`). Honest
    reading of its proof (`fun _ _ => ⟨god, …, rfl⟩`): the implication
    holds at EVERY `y` and the `Mode` hypothesis is DISCARDED — it is
    not used to obtain the conclusion. `modusIsMode` adds that `Mode` is
    inhabited (`Mode Ew.modus`), so the universal is not empty of cases
    either; it does not make the witness depend on `Mode`'s content;
  - `witness_1p25c` — `prop_25c_modiExprimunt` itself, instantiated on
    this world: the corollary's conclusion is inhabited (a `Mode` thing
    that expresses an attribute of God, with the Def. VI essence clause
    derived from `IsGod`'s fourth conjunct, not assumed);
  - `hexprAttributiHolds` — P3p6's step-1 premise (`∃ a, Attribute a g ∧
    exprimit x a`) at `(x, g) = (modus, god)`. Its type mentions only
    base-layer vocabulary, so it can be stated and proved here; the
    Pars III invocation lives in `Ethica/Pars3/Models/ExpressionWitness`.

  What the witness does NOT show (disclosed, per GAP-46's relation rule):
  - the **divine-power bridge** (P3p6's step 2, `hpotentiaExprimit`) is
    still unexercised here — this file's `exprimitPotentiam` does not
    exist at the Pars I layer; it is discharged on the Pars III witness
    file, where it is TRUE by construction, so what that shows is
    satisfiability, not content;
  - **`expressesEternalEssence`** (Def. VI's fourth conjunct, row
    `ont-expressesEternalEssence`) is read `True` here, as on every
    other instance: Def. VI's essence leg is NOT housed by this witness
    and is not linked to `exprimit` (D20/D21 — see GAP-48's resolution
    path);
  - no attribute distinction exists (one attribute — the collapse,
    GAP-49 — not a counting shortfall).

  Theorems registered (kind `model`, pars 1) — eight rows: `exprimitInhabited`,
  `isGodE`, `isGodE_unique`, `godAt`, `modusIsMode`, `modiExprimitHolds`,
  `hexprAttributiHolds`, `witness_1p25c`.
-/
import Ethica.Pars1.Propositions4

namespace Ethica.Pars1.Models.ExpressionWitness

open Ethica.Pars1 EthicaWorld

/-! ## The two-element world -/

/-- The witness universe: `god` (the one substance) and `modus` (a
    particular thing that is not God). -/
inductive Ew
  | god | modus

/-- `modus` is not `god` — kernel-checked constructor injection (the
    `noConfusion` idiom of the other models). -/
def modus_ne_god : Ew.modus ≠ Ew.god := fun h => Ew.noConfusion h

/-! ## The base layer — only `god` is a substance -/

/-- The base `EthicaWorld` on `Ew`. `exprimit x y := y = Ew.god`: the
    world's only attribute is God himself (`intellectPerceivesAsEssence`
    reads `a = god`), so "expresses an attribute" is "expresses god". -/
instance ethicaWorldE : EthicaWorld Ew where
  inItself x                    := x = Ew.god
  perSeConceived x              := x = Ew.god
  involvesExistence x           := x = Ew.god
  natureRequiresExistence x     := x = Ew.god
  inAnother x                   := x ≠ Ew.god
  conceivedThroughAnother x     := x ≠ Ew.god
  limitedBy _ _                 := False
  intellectPerceivesAsEssence _ a := a = Ew.god
  absolutelyInfinite x          := x = Ew.god
  -- Def. VI's fourth conjunct: NOT linked to `exprimit`, read `True`
  -- (the universal reading every instance here uses; disclosed above).
  expressesEternalEssence _     := True
  -- Row `ont-exprimit`, INHABITED here (the point of the file):
  -- `exprimit x y ↔ y = god`. The OBJECT slot is forced by this world's
  -- attribute reading (`a = god`), not by an axiom — the collapse needs
  -- `inItself a` since D23 (GAP-49);
  -- the non-emptiness is the chosen part.
  exprimit _ y                  := y = Ew.god
  freelyExistent x              := x = Ew.god
  constrained x                 := x ≠ Ew.god
  eternal x                     := x = Ew.god
  objContinetur i _             := i = Ew.god
  -- Quatenus relation (row ont-refertur): empty here — this file witnesses
  -- `exprimit`, not the quatenus relation; the inhabited `refertur` is
  -- `Ethica/Pars2/Models/ReferturWitness.lean` (disclosed).
  refertur _ _                  := False
  -- Aversion relation (row ont-aversatur): empty here — this file witnesses
  -- `exprimit`; the inhabited `aversatur` is
  -- `Ethica/Pars3/Models/AversioWitness.lean` (disclosed).
  aversatur _ _                 := False

/-- All Pars I base axioms hold on `Ew`: the A1/A2 disjunctions are
    classical excluded instances of `x = god` (`Classical.choice` is on
    the audit whitelist); the iff-fields are `Iff.rfl`; the A5ₛ
    restriction fires only on `god`, which shares its own attribute. -/
instance pars1AxiomsE : Pars1Axioms Ew where
  ax1_inItselfOrInAnother := fun x => Classical.em (x = Ew.god)
  ax1_exclusive := fun _ h => h.2 h.1
  ax2_perSeOrThroughAnother := fun x => Classical.em (x = Ew.god)
  ax3_causationDeterminate          := trivial
  ax4_effectKnowledgeFromCause      := trivial
  ax5_nothingInCommonNoUnderstanding := trivial
  ax6_trueIdeaAgreesWithIdeatum     := trivial
  ax7_conceivableAsNonExistent      := fun _ h h' => h h'
  ax_inItself_iff_perSeConceived    := fun _ _ => Iff.rfl
  ax_inAnother_iff_conceivedThroughAnother := fun _ => Iff.rfl
  ax_attribute_perSe                := fun _ _ h => h.2
  ax_causaSui_iff                   := fun _ => Iff.rfl
  ax_substanceIdByAttribute         :=
    fun _ _ _ h₁ h₂ => h₁.1.1.trans h₂.1.1.symm
  ax_substance_involves_existence   := fun _ h => h.1
  ax_substance_has_attribute := by
    intro s h
    have hs : s = Ew.god := h.1
    subst hs
    exact ⟨Ew.god, ⟨⟨rfl, rfl⟩, rfl⟩⟩
  ax_IsGod_has_attribute_of         := fun g _ _ hg _ h₃ => ⟨hg.1, h₃.2⟩
  ax_eternal_iff_involvesExistence  := fun _ => Iff.rfl

/-! ## The kernel-checked facts -/

/-- `god` is God on this world: a substance, absolutely infinite, with
    at least one attribute (`god` itself), every attribute of which
    expresses eternal essence (`expressesEternalEssence` is `True`). -/
theorem isGodE : IsGod Ew.god :=
  ⟨⟨rfl, rfl⟩, rfl, ⟨Ew.god, ⟨rfl, rfl⟩, rfl⟩, fun _ _ => trivial⟩

/-- Every `IsGod` on `Ew` IS `Ew.god`: `IsGod g` opens with
    `Substance g`, and `Substance g` is `g = Ew.god` on this world. -/
theorem isGodE_unique (g : Ew) (hg : IsGod g) : g = Ew.god := hg.1.1

/-- The named witness `god hexists` (ontology `Classical.choose`) is
    `Ew.god` on this world — routed through `god_isGod` and
    `isGodE_unique`, NOT definitional (`god` is a `choose`). Needed
    because the 1p25c statements are stated at `god hexists`. -/
theorem godAt (hexists : ∃ g : Ew, IsGod g) : Pars1.god hexists = Ew.god :=
  isGodE_unique _ (Pars1.god_isGod hexists)

/-- **The relation is INHABITED**: `exprimit Ew.modus Ew.god` holds, so
    `∃ x y, exprimit x y` — not by `False.elim`, by `rfl` (the relation
    unfolds to `Ew.god = Ew.god`). The other instances set this field to
    `False`; the graph here is non-empty. -/
theorem exprimitInhabited : ∃ x y : Ew, exprimit x y :=
  ⟨Ew.modus, Ew.god, rfl⟩

/-- The mode `modus` really is a mode — `Mode y = inAnother y ∧
    conceivedThroughAnother y`, both `Ew.modus ≠ Ew.god`. This is what
    makes the `hmodiExprimit` instance below NON-VACUOUS: without it the
    universal would be satisfied by an empty `Mode`. -/
theorem modusIsMode : Mode Ew.modus :=
  ⟨modus_ne_god, modus_ne_god⟩

/-- **1p25c's priced step, satisfied non-vacuously**: at every mode, the
    mode expresses an attribute of God — witness `a = Ew.god`
    (`Attribute Ew.god (god hexists)` is `⟨Substance (god hexists),
    god = god⟩`, with `Substance (god hexists)` read through `godAt`),
    and the mode slot is genuinely occupied by `modusIsMode`. -/
theorem modiExprimitHolds (hexists : ∃ g : Ew, IsGod g) :
    ∀ y : Ew, Mode y → ∃ a : Ew, Attribute a (Pars1.god hexists) ∧ exprimit y a :=
  fun _ _ => ⟨Ew.god, ⟨⟨godAt hexists, godAt hexists⟩, rfl⟩, rfl⟩

/-- **P3p6's step-1 premise is satisfiable**: `∃ a, Attribute a g ∧
    exprimit x a` at `(x, g) = (modus, god hexists)`. Stated here because
    the premise's type is base-layer only; consumed at the Pars III
    invocation in `Ethica/Pars3/Models/ExpressionWitness.witness_3p6`. -/
theorem hexprAttributiHolds (hexists : ∃ g : Ew, IsGod g) :
    ∃ a : Ew, Attribute a (Pars1.god hexists) ∧ exprimit Ew.modus a :=
  ⟨Ew.god, ⟨⟨godAt hexists, godAt hexists⟩, rfl⟩, rfl⟩

/-- **1p25c on the witness world**: `prop_25c_modiExprimunt` instantiated
    with `x = modus` and the hypothesis `hmodiExprimit` DISCHARGED by
    `modiExprimitHolds` — the corollary fires non-vacuously and its
    conclusion is inhabited: a mode that expresses an attribute of God,
    with the Def. VI clause derived from `IsGod`'s fourth conjunct
    inside the proof (not supplied by the caller). -/
theorem witness_1p25c :
    Mode Ew.modus
      ∧ ∃ a : Ew, Attribute a (Pars1.god ⟨Ew.god, isGodE⟩)
          ∧ exprimit Ew.modus a ∧ expressesEternalEssence a :=
  prop_25c_modiExprimunt ⟨Ew.god, isGodE⟩ Ew.modus
    (fun h => modus_ne_god (h.trans (godAt ⟨Ew.god, isGodE⟩)))
    (modiExprimitHolds ⟨Ew.god, isGodE⟩)

/-- Sanity: the expression graph is "everything expresses `god`" and
    nothing expresses `modus` — `exprimit Ew.god Ew.modus` unfolds to
    `Ew.modus = Ew.god`. -/
example : ¬ exprimit Ew.god Ew.modus := modus_ne_god

end Ethica.Pars1.Models.ExpressionWitness
