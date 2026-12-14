/-
  Spinoza, *Ethica* Pars I — a two-element world in which the *collapse*
  `Attribute a s → a = s` FAILS.

  Purpose: `Ethica/Pars1/AttributeCollapse.lean` proves
  `attribute_eq_substance` only under the standing 1p11 hypothesis
  `hexists : ∃ g, IsGod g`. This file records why that hypothesis cannot be
  dropped: on `Bool` with the attribute reading below, every `Pars1Axioms`
  field holds and yet some attribute of a substance is not that substance.

  Why A15 stays vacuous here: `IsGod` opens with `absolutelyInfinite`, which
  this world interprets as `False`, so no `IsGod` witness exists and
  `ax_IsGod_has_attribute_of` has no instance to fire on. That is exactly the
  gap 1p11 closes: the collapse is conditionally derivable, not
  unconditionally derivable.

  ⚠ Two degeneracies, both disclosed. **First**: this is NOT a Spinoza
  world — it has no God (`absolutelyInfinite` is `False`), and Spinoza holds
  God to exist necessarily. **Second**: `intellectPerceivesAsEssence :=
  fun s a => a ≠ s` reads "anything distinct from `s` constitutes `s`'s
  essence", which is not a Def. IV-admissible reading (see the field's own
  comment). Neither undercuts this file's claim, which is the
  *non-derivability* of the collapse from the committed axiom set: that
  needs only the class as literally written. Registry row
  `cm-attrCycleWorld`.
-/
import Ethica.Pars1.Definitions
import Ethica.Pars1.Axioms

namespace Ethica.Pars1.Models.AttributeCycle

open Ethica.Pars1

/-- Two things, `false` (read as the substance) and `true` (read as its
    attribute). Everything is in-itself and per-se conceived, so both are
    substances; the two are related only by `intellectPerceivesAsEssence`,
    read as non-identity, so each is the other's attribute. `/-- -/`
    `Attribute a s` then unfolds to `s ≠ a`, and A12 still holds because a
    `Bool` attribute always coincides with one of the two substances. -/
instance attributeCycleWorld : EthicaWorld Bool where
  inItself := fun _ => True
  perSeConceived := fun _ => True
  involvesExistence := fun _ => True
  natureRequiresExistence := fun _ => True
  inAnother := fun _ => False
  conceivedThroughAnother := fun _ => False
  limitedBy := fun _ _ => True
  -- ⚠ SECOND degeneracy (GAP-49's note on this file; the "no God" caveat
  -- above is the first, and it has been disclosed since the file was
  -- written — this one had not been). Read literally, `intellectPerceivesAsEssence
  -- s a := a ≠ s` says: what the intellect perceives as CONSTITUTING s's
  -- essence is exactly what is DISTINCT from s. That is not a
  -- Def. IV-admissible reading — Def. IV has the intellect perceive the
  -- attribute as constituting the substance's essence, an identity claim
  -- about essence-constitution, not a non-identity relation between two
  -- things. Nothing here defends it as exegesis, and nothing should.
  -- It is nonetheless a VALID witness for what this file claims, because
  -- the claim is NON-DERIVABILITY: refuting `∀ a s, Attribute a s → a = s`
  -- as a consequence of `Pars1Axioms` needs only ONE instance of the
  -- class AS LITERALLY WRITTEN, and the class places no constraint on
  -- this field — so a reading the register would refuse as exegesis still
  -- refutes a claim that purports to follow from the axioms alone. What
  -- this world cannot do is carry weight as a Spinoza model (the first
  -- caveat), or as evidence about what attributes "really are" (this one).
  intellectPerceivesAsEssence := fun s a => a ≠ s
  absolutelyInfinite := fun _ => False
  expressesEternalEssence := fun _ => True
  exprimit := fun _ _ => True
  freelyExistent := fun _ => True
  constrained := fun _ => False
  eternal := fun _ => True
  objContinetur := fun _ _ => True

/-- The attribute reading of this world: `a` is an attribute of `s` exactly
    when `a` is not `s`. -/
theorem attributeCycle_attribute (a s : Bool) : Attribute a s ↔ a ≠ s := by
  simp [Attribute, Substance, attributeCycleWorld]

/-- The world satisfies every committed Section III axiom. -/
theorem attributeCycle_pars1Axioms : Pars1Axioms Bool where
  ax1_inItselfOrInAnother := fun _ => Or.inl trivial
  ax1_exclusive := fun _ h => h.2
  ax2_perSeOrThroughAnother := fun _ => Or.inl trivial
  ax3_causationDeterminate := trivial
  ax4_effectKnowledgeFromCause := trivial
  ax5_nothingInCommonNoUnderstanding := trivial
  ax6_trueIdeaAgreesWithIdeatum := trivial
  ax7_conceivableAsNonExistent := fun _ h => h
  ax_inItself_iff_perSeConceived := fun _ => Iff.rfl
  ax_inAnother_iff_conceivedThroughAnother := fun _ => Iff.rfl
  ax_attribute_perSe := fun _ _ _ => trivial
  ax_causaSui_iff := fun _ => Iff.rfl
  ax_eternal_iff_involvesExistence := fun _ => Iff.rfl
  ax_substanceIdByAttribute := by
    intro s₁ s₂ a h₁ h₂
    rw [attributeCycle_attribute] at h₁ h₂
    revert h₁ h₂
    cases s₁ <;> cases s₂ <;> cases a <;> simp
  ax_substance_involves_existence := fun _ _ => trivial
  ax_substance_has_attribute := by
    intro s _
    cases s
    · exact ⟨true, (attributeCycle_attribute true false).mpr (by simp)⟩
    · exact ⟨false, (attributeCycle_attribute false true).mpr (by simp)⟩
  ax_IsGod_has_attribute_of := fun _ _ _ hg _ _ => hg.2.1.elim

/-- The collapse FAILS in this world: `true` is an attribute of `false`, and
    they are distinct. Hence `∀ a s, Attribute a s → a = s` is not a
    consequence of `Pars1Axioms`. -/
theorem attributeCollapse_fails :
    ∃ a s : Bool, Attribute a s ∧ a ≠ s :=
  ⟨true, false, by simp [attributeCycle_attribute], by simp⟩

end Ethica.Pars1.Models.AttributeCycle
