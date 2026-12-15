/-
  Spinoza, *Ethica* Pars I — a two-element world whose attribute reading is
  **non-identity**, and which now **exercises D23's A8 restriction as a
  restriction**: some attribute is `perSeConceived` and NOT `inItself`, and is
  therefore NOT a substance.

  *Role after D23, and after the follow-up review.* Before D23 this world
  refuted something: the claim that `Attribute a s → a = s` follows from
  `Pars1Axioms` alone (D22's finding). D23 restricted A8 (`perSeConceived →
  inItself` no longer applies to attributes), which **blocks that inference at
  the axiom**, so the world is no longer needed as a refutation of it. It is
  kept because it now witnesses something else, weaker and still worth having:

  - the restricted axiom set **admits a non-identity attribute reading** —
    attribute plurality is possible again, where under the old A8 any world
    with a God had at most one attribute per substance
    (`no_two_attributes`, retired at D23);
  - and it still certifies that the *conditional* collapse of
    `AttributeCollapse.lean` cannot have its `hexists` hypothesis dropped:
    here `Attribute true false` holds and `true ≠ false`.

  So: this file no longer argues against the axioms; it exhibits a model of
  them in which attributes are distinct from the substances they qualify.
  Whether such a world is *Spinoza's* — attributes as what the intellect
  perceives as constituting an essence are arguably not further things
  beside it (1p11s) — is interpretive, and this file settles nothing about
  it (GAP-49).

  **What the follow-up added (and why it was owed).** Before it, all seven
  `Pars1Axioms` instances read `inItself ≡ perSeConceived`, so `Iff.rfl`
  discharged old and restricted A8 alike and *no world in the repository
  distinguished them*: the restriction was a promissory note no model had
  cashed. This file now reads

    `inItself x := x = false`,  `perSeConceived x := True`,

  so `true` is per-se conceived but NOT in itself. Consequences, all
  kernel-checked below:

  - `restrictionExercised` — `∃ a, perSeConceived a ∧ ¬ inItself a ∧
    ¬ Substance a`: the exact shape D23 permits, and the attribute there is
    **not** a substance (Def. III needs both halves);
  - `oldA8_fails` — the pre-D23 unconditional axiom `∀ x, perSeConceived x →
    inItself x` is FALSE in this world, so this single model separates the
    two axiom texts: the restricted field (`attributeCycle_pars1Axioms`
    below) holds, the old one does not;
  - `restrictionHypothesisInhabited` — A8's hypothesis `¬ ∃ s, Attribute x s`
    is satisfied at `false`, so the restricted field is not discharged
    vacuously at every point (it *is* vacuous at `true`, where `true` is an
    attribute of `false` — disclosed below).

  ⚠ Four degeneracies, all disclosed. **First**: this is NOT a Spinoza
  world — it has no God (`absolutelyInfinite` is `False`), and Spinoza holds
  God to exist necessarily. Since plurality is the point here, note what
  this costs: the world shows non-identity attribute readings are *admitted*
  by the register, not that God has two attributes. **Second**:
  `intellectPerceivesAsEssence := fun s a => a ≠ s` reads "anything distinct
  from `s` constitutes `s`'s essence", which is not a Def. IV-admissible
  reading (see the field's own comment). **Third**: only `false` is a
  substance here and it has exactly one attribute, so the world carries at
  most ONE attribute per substance — it exercises the restriction, it does
  not exhibit plurality of attributes of one substance. **Fourth**: the
  attribute `true` also satisfies `inAnother`/`conceivedThroughAnother`, so it
  is a `Mode`, and this world sets `eternal`/`involvesExistence` both `True` —
  a mode that is eternal, which `prop_24` (under `hD1inSe`) would not admit.
  That is precisely the point being made downstream: `involvesExistence` is an
  unconstrained field, so a model can *permit* a non-substance to be eternal
  while nothing in the register can *derive* it (GAP-50). None of the four
  undercuts this file's claims, which are about what the axiom set
  *permits*: that needs only the class as literally written. Registry rows
  `cm1-attrCollapse-cycle`, `cm1-attrCollapse-cycleAttr`,
  `cm1-attrCollapse-fails`, `cm1-attrRestriction-exercised`,
  `cm1-attrRestriction-oldA8Fails`, `cm1-attrRestriction-nonvacuous`.
-/
import Ethica.Pars1.Definitions
import Ethica.Pars1.Axioms

namespace Ethica.Pars1.Models.AttributeCycle

open Ethica.Pars1 EthicaWorld

/-- Two things, `false` (the substance) and `true` (its attribute).
    `false` alone is in itself and per-se conceived, so it alone is a
    substance; everything is per-se conceived (`perSeConceived _ := True`),
    while `true` is *not* in itself — that gap is what exercises D23's
    restricted A8. The two are related only by `intellectPerceivesAsEssence`,
    read as non-identity. `Attribute a s` then unfolds to
    `s = false ∧ a = true`. -/
instance attributeCycleWorld : EthicaWorld Bool where
  -- ⚠ The restriction-exercising choice: only `false` is in itself, while
  -- `perSeConceived` is total. `true` is the attribute that is per-se
  -- conceived but not in itself — under the pre-D23 A8 this world would have
  -- been impossible.
  inItself := fun x => x = false
  perSeConceived := fun _ => True
  involvesExistence := fun _ => True
  natureRequiresExistence := fun _ => True
  -- Axiom 1's other leaf, complementary to `inItself` so the partition
  -- holds: `inAnother x ↔ x = true`.
  inAnother := fun x => x = true
  conceivedThroughAnother := fun x => x = true
  limitedBy := fun _ _ => True
  -- ⚠ The Def. IV-inadmissible reading, disclosed (see the file header).
  -- Read literally, `intellectPerceivesAsEssence s a := a ≠ s` says: what
  -- the intellect perceives as CONSTITUTING s's essence is exactly what is
  -- DISTINCT from s. That is not a Def. IV-admissible reading — Def. IV has
  -- the intellect perceive the attribute as constituting the substance's
  -- essence, an identity claim about essence-constitution, not a
  -- non-identity relation between two things. Nothing here defends it as
  -- exegesis, and nothing should. It is nonetheless a VALID witness for
  -- what this file claims, because the claims are about what the axiom
  -- class AS LITERALLY WRITTEN admits, and the class places no constraint
  -- on this field.
  intellectPerceivesAsEssence := fun s a => a ≠ s
  absolutelyInfinite := fun _ => False
  expressesEternalEssence := fun _ => True
  exprimit := fun _ _ => True
  freelyExistent := fun _ => True
  constrained := fun _ => False
  eternal := fun _ => True
  objContinetur := fun _ _ => True
  -- Quatenus relation (row ont-refertur): empty — this world is about the
  -- attribute reading, not the quatenus relation (disclosed).
  refertur := fun _ _ => False
  -- Aversion relation (row ont-aversatur): empty here — this world is about
  -- the attribute reading (disclosed, the `refertur` note above).
  aversatur := fun _ _ => False

/-- The attribute reading of this world: `a` is an attribute of `s` exactly
    when `s` is the substance `false` and `a` is the other thing. -/
theorem attributeCycle_attribute (a s : Bool) : Attribute a s ↔ s = false ∧ a = true := by
  cases a <;> cases s <;> simp_all [Attribute, Substance, attributeCycleWorld]

/-- The world satisfies every committed Section III axiom. -/
theorem attributeCycle_pars1Axioms : Pars1Axioms Bool where
  ax1_inItselfOrInAnother := by
    intro x
    cases x
    · exact Or.inl rfl
    · exact Or.inr rfl
  ax1_exclusive := by
    intro x h
    cases x
    · exact absurd h.2 (by simp [attributeCycleWorld])
    · exact absurd h.1 (by simp [attributeCycleWorld])
  ax2_perSeOrThroughAnother := fun _ => Or.inl trivial
  ax3_causationDeterminate := trivial
  ax4_effectKnowledgeFromCause := trivial
  ax5_nothingInCommonNoUnderstanding := trivial
  ax6_trueIdeaAgreesWithIdeatum := trivial
  ax7_conceivableAsNonExistent := fun _ h => h
  -- A8 is restricted to non-attributes (D23): the hypothesis is exactly
  -- `¬ ∃ s, Attribute x s`. At `false` the hypothesis holds (nothing is an
  -- attribute of `false` — see `attributeCycle_attribute`) and the iff is
  -- `rfl`; at `true` the hypothesis fails, since `true` IS an attribute of
  -- `false`, and the goal closes from the absurd hypothesis. This is the
  -- point of the file: the restricted field is satisfied here while the old
  -- unconditional one is not (`oldA8_fails`).
  ax_inItself_iff_perSeConceived := by
    intro x hx
    cases x
    · exact ⟨fun _ => trivial, fun _ => rfl⟩
    · exact absurd ⟨false, (attributeCycle_attribute true false).mpr ⟨rfl, rfl⟩⟩ hx
  ax_inAnother_iff_conceivedThroughAnother := fun _ => Iff.rfl
  ax_attribute_perSe := fun _ _ _ => trivial
  ax_causaSui_iff := fun _ => Iff.rfl
  ax_eternal_iff_involvesExistence := fun _ => Iff.rfl
  ax_substanceIdByAttribute := by
    intro s₁ s₂ a h₂ h₃
    rw [attributeCycle_attribute] at h₂ h₃
    exact h₂.1.trans h₃.1.symm
  ax_substance_involves_existence := fun _ _ => trivial
  ax_substance_has_attribute := by
    intro s hs
    cases s
    · exact ⟨true, (attributeCycle_attribute true false).mpr ⟨rfl, rfl⟩⟩
    · exact absurd hs (by simp [Substance, attributeCycleWorld])
  ax_IsGod_has_attribute_of := fun _ _ _ hg _ _ => hg.2.1.elim

/-- **The restriction, exercised.** There is an attribute that is per-se
    conceived and NOT in itself — and it is NOT a substance, because Def.
    III is the conjunction and its `inItself` half fails. This is the shape
    the pre-D23 A8 made impossible and which the restricted A8 permits; no
    other committed instance distinguishes the two texts. -/
theorem restrictionExercised :
    ∃ a : Bool, perSeConceived a ∧ ¬ inItself a ∧ ¬ Substance a :=
  ⟨true, trivial, by simp [attributeCycleWorld], by simp [Substance, attributeCycleWorld]⟩

/-- **The old A8 is false here.** The pre-D23 axiom
    `∀ x, perSeConceived x → inItself x` does not hold in this world, while
    the restricted one does (`attributeCycle_pars1Axioms`). So this single
    model separates the two axiom texts — which is what makes the restriction
    a substantive change rather than a re-spelling. -/
theorem oldA8_fails : ¬ ∀ x : Bool, perSeConceived x → inItself x := by
  intro h
  exact absurd (h true trivial) (by simp [attributeCycleWorld])

/-- **A8's hypothesis is inhabited here.** `¬ ∃ s, Attribute x s` holds at
    `false`, so the restricted biconditional is not discharged at every point
    by an empty hypothesis: at `false` it carries the actual content
    `inItself false ↔ perSeConceived false`. (It *is* vacuous at `true` —
    disclosed, not hidden.) -/
theorem restrictionHypothesisInhabited : ∃ x : Bool, ¬ ∃ s : Bool, Attribute x s :=
  ⟨false, by
    rintro ⟨s, hs⟩
    rw [attributeCycle_attribute] at hs
    exact absurd hs.2 (by simp)⟩

/-- The attribute reading is non-identity here: `true` is an attribute of
    `false` and they are distinct. Under D23 this is a **witness of what the
    restricted register permits** — a non-identity reading of `Attribute` is
    model-consistent, so attribute plurality is not excluded by the axioms —
    rather than a refutation of anything. -/
theorem attributeCollapse_fails :
    ∃ a s : Bool, Attribute a s ∧ a ≠ s :=
  ⟨true, false, by simp [attributeCycle_attribute], by simp⟩

end Ethica.Pars1.Models.AttributeCycle
