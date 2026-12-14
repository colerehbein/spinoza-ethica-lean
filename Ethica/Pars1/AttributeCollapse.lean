/-
  Spinoza, *Ethica* Pars I — kernel test of the attribute-collapse claim.

  *The claim under test* (raised in review of `fa6eb73`): in any
  `Pars1Axioms` world, `Attribute a s → a = s` is derivable, by the chain

    `Attribute a s` → `perSeConceived a` (A10) → `inItself a` (A8)
    → `Substance a` (Def. III) → `∃ b, Attribute b a` (A14)
    → `a = s` (A12).

  *Result of this file*: the chain breaks at its last link. A12 needs the
  SAME attribute on both substances, but what A14 supplies is an attribute of
  `a`, namely `Attribute b a`; the proof state at that point is

      a b s : Thing
      has : Attribute a s
      hba : Attribute b a
      ⊢ Attribute b s

  and nothing in `Pars1Axioms` yields `Attribute b s` from `Attribute a s`.
  So the claim as stated — for `[Pars1Axioms Thing]` alone — is FALSE, and
  `Models/AttributeCycle.lean` refutes it at kernel level: a two-element
  `Pars1Axioms` world whose attribute reading is non-identity.

  *What does go through*: the repair is one further application of A15 to the
  attribute `a` read as a substance, and it needs the standing 1p11
  hypothesis `hexists : ∃ g, IsGod g` — the premise every existence statement
  in `Propositions6.lean` / `Propositions7.lean` already carries. Under it the
  collapse is derivable (`attribute_eq_substance`), with A15 and A12
  load-bearing and A10/A8 load-bearing only for turning `a` into a substance.
  Correction to the chain's attribution: A12 alone suffices for the
  `sameNature` and `finitumInSuoGenere` corollaries, and for nothing more.

  *Interpretive status*: the statements below are kernel facts about the
  committed encoding. Whether "an attribute of a substance IS that substance"
  is Spinoza's meaning — attributes are what the intellect perceives as
  constituting a substance's essence (Def. IV), not further things beside it
  (1p11s) — is an interpretive question this file does NOT decide; GAP-49
  records the fact and the open options.
-/
import Ethica.Pars1.Definitions
import Ethica.Pars1.Axioms

namespace Ethica.Pars1

universe u

section collapse
variable {Thing : Type u} [EthicaWorld Thing] [Pars1Axioms Thing]
open EthicaWorld

/-- **Same-nature collapse.** Two things of the same nature are identical.
    This is A12 read through `sameNature`'s Della-Rocca definition
    (`∃ a, Attribute a x ∧ Attribute a y`) — the attribute is *shared*, so
    A12's precondition is met with no auxiliary hypothesis. -/
theorem sameNature_eq {x y : Thing} (h : sameNature x y) : x = y := by
  obtain ⟨a, hax, hay⟩ := h
  exact Pars1Axioms.ax_substanceIdByAttribute x y a hax hay

/-- **Def. II has no instances.** Nothing is *finitum in suo genere*: Def. II
    asks for a thing `y ≠ x` of the same nature as `x`, and `sameNature_eq`
    forbids it. A12 — not the attribute-collapse — is what does the work, so
    Def. II's `∃ y` is satisfiable in no `Pars1Axioms` world, and 1p8's
    hypothesis (`prop_8_substanceIsNotFinite`) is satisfied vacuously in
    every such world. -/
theorem no_finitumInSuoGenere : ¬ ∃ x : Thing, finitumInSuoGenere x := by
  rintro ⟨x, y, hne, hsame, _⟩
  exact hne (sameNature_eq hsame)

/-- **Attribute collapse (conditional).** An attribute of a substance IS that
    substance, given the standing 1p11 hypothesis `hexists`.

    Load-bearing steps and their axioms:
    - `a` is a substance: A10, A8, Def. III;
    - `Attribute a g` from `Attribute a s`: A15;
    - `s = g`: A12 on attribute `a`;
    - `a = g`: A14 gives some `b` with `Attribute b a`, A15 lifts `b` to `g`,
      A12 on attribute `b`.

    Note the asymmetry against the chain under test: the collapse does not
    follow from A12 alone, and the axiom that carries it is A15, whose
    hypothesis is `IsGod g` — unoccupied without `hexists`. -/
theorem attribute_eq_substance
    (hexists : ∃ g : Thing, IsGod g) (a s : Thing) (h : Attribute a s) : a = s := by
  obtain ⟨g, hg⟩ := hexists
  obtain ⟨hs, hpe⟩ := h
  have ha : Attribute a s := ⟨hs, hpe⟩
  -- `a` is itself a substance: A10 gives per-se conception, A8 in-itself.
  have hps : perSeConceived a := Pars1Axioms.ax_attribute_perSe a s ha
  have hips : inItself a := (Pars1Axioms.ax_inItself_iff_perSeConceived a).mpr hps
  have hsub : Substance a := ⟨hips, hps⟩
  -- A15 pushes every attribute of a substance onto God.
  have aog : Attribute a g := Pars1Axioms.ax_IsGod_has_attribute_of g s a hg hs ha
  have sg : s = g := Pars1Axioms.ax_substanceIdByAttribute s g a ha aog
  obtain ⟨b, hba⟩ := Pars1Axioms.ax_substance_has_attribute a hsub
  have bog : Attribute b g := Pars1Axioms.ax_IsGod_has_attribute_of g a b hg hsub hba
  have ag : a = g := Pars1Axioms.ax_substanceIdByAttribute a g b hba bog
  exact ag.trans sg.symm

/-- **No two distinct attributes of one substance** — conditional on
    `hexists`, hence on 1p11. Immediate from `attribute_eq_substance`: both
    attributes are the substance, so they are each other. Without `hexists`
    the statement is *false*: see `Models/AttributeCycle.lean`,
    `attributeCollapse_fails`. -/
theorem no_two_attributes (hexists : ∃ g : Thing, IsGod g) :
    ¬ ∃ a b s : Thing, a ≠ b ∧ Attribute a s ∧ Attribute b s := by
  rintro ⟨a, b, s, hne, has, hbs⟩
  exact hne ((attribute_eq_substance hexists a s has).trans
    (attribute_eq_substance hexists b s hbs).symm)

end collapse

end Ethica.Pars1
