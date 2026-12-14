/-
  Spinoza, *Ethica* Pars I — a two-element world whose attribute reading is
  **non-identity**, i.e. an attribute of a substance is not that substance.

  *Role after D23.* Before D23 this world refuted something: the claim that
  `Attribute a s → a = s` follows from `Pars1Axioms` alone (D22's finding).
  D23 restricted A8 (`perSeConceived → inItself` no longer applies to
  attributes), which **blocks that inference at the axiom**, so the world is
  no longer needed as a refutation of it. It is kept because it now
  witnesses something else, weaker and still worth having:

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

  Why A15 stays vacuous here: `IsGod` opens with `absolutelyInfinite`, which
  this world interprets as `False`, so no `IsGod` witness exists and
  `ax_IsGod_has_attribute_of` has no instance to fire on. That is exactly the
  gap 1p11 closes: the collapse is conditionally derivable, not
  unconditionally derivable.

  ⚠ Two degeneracies, both disclosed. **First**: this is NOT a Spinoza
  world — it has no God (`absolutelyInfinite` is `False`), and Spinoza holds
  God to exist necessarily. Since plurality is the point here, note what
  this costs: the world shows non-identity attribute readings are *admitted*
  by the register, not that God has two attributes. **Second**:
  `intellectPerceivesAsEssence := fun s a => a ≠ s` reads "anything distinct
  from `s` constitutes `s`'s essence", which is not a Def. IV-admissible
  reading (see the field's own comment). Neither undercuts this file's
  claim, which is about what the axiom set *permits*: that needs only the
  class as literally written. Registry row `cm-attrCycleWorld`.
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
  -- A8 is restricted to non-attributes (D23): the hypothesis is exactly
  -- `¬ ∃ s, Attribute x s`, so the field is a function of two arguments.
  -- Here `inItself` and `perSeConceived` are both constantly `True`, so
  -- `Iff.rfl` closes the consequent under any hypothesis.
  ax_inItself_iff_perSeConceived := fun _ _ => Iff.rfl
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

/-- The attribute reading is non-identity here: `true` is an attribute of
    `false` and they are distinct. Under D23 this is a **witness of what the
    restricted register permits** — a non-identity reading of `Attribute` is
    model-consistent, so attribute plurality is not excluded by the axioms —
    rather than a refutation of anything. -/
theorem attributeCollapse_fails :
    ∃ a s : Bool, Attribute a s ∧ a ≠ s :=
  ⟨true, false, by simp [attributeCycle_attribute], by simp⟩

end Ethica.Pars1.Models.AttributeCycle
