/-
  Spinoza, *Ethica* Pars I — the attribute-collapse hypothesis, isolated.

  *The claim under test* (raised in review of `fa6eb73`): in any
  `Pars1Axioms` world, `Attribute a s → a = s` is derivable, by the chain

    `Attribute a s` → `perSeConceived a` (A10) → `inItself a` (A8)
    → `Substance a` (Def. III) → `∃ b, Attribute b a` (A14)
    → `a = s` (A12).

  *Result of the first pass* (commit `51b2e06`, recorded as D22): even
  granting `perSeConceived a → inItself a` unconditionally, the chain breaks
  at its last link. A12 needs the SAME attribute on both substances, but
  what A14 supplies is an attribute of `a`, namely `Attribute b a`; the
  proof state at that point is

      a b s : Thing
      has : Attribute a s
      hba : Attribute b a
      ⊢ Attribute b s

  and nothing in `Pars1Axioms` yields `Attribute b s` from `Attribute a s`.
  With A15 and the standing 1p11 hypothesis `hexists : ∃ g, IsGod g` the
  missing link is recoverable — A15 pushes both attributes onto God and A12
  then identifies them — which is how `attribute_collapse_if_in_itself`
  below goes through.

  *Result of the second pass* (D23, owner-approved): the **first** link of
  that chain was the one doing interpretive damage. A8 was unconditional
  (`∀ x, inItself x ↔ perSeConceived x`), so A10 + A8 turned every attribute
  into a substance by inference — the step 1p10's Scholium forbids:
  *"quamvis duo attributa realiter distincta concipiantur hoc est unum sine
  ope alterius, non possumus tamen inde concludere ipsa duo entia sive duas
  diversas substantias constituere"* ("although two attributes may be
  conceived as really distinct … we still cannot infer from that that they
  constitute two beings or two different substances"). A8 is now restricted
  to things that are **not** attributes of anything.

  *What this file now proves*, and nothing more:

  - `sameNature_eq` and `no_finitumInSuoGenere` are **unchanged by D23** and
    still hold. They follow from **A12 alone** (`sameNature` is the
    *shared*-attribute form, so A12's precondition is met directly); they
    never touch A8, A10 or any attribute-is-a-substance step.
  - `attribute_collapse_if_in_itself` — the collapse, now **conditional on
    the assumption A8 no longer supplies**: `Attribute a s → inItself a →
    a = s` (plus the standing `hexists`). The assumption "an attribute is in
    itself" *is* the whole of the collapse; nothing else is added, and 1p10s
    is precisely the passage that denies it may be inferred.
  - `distinct_attributes_not_both_inItself` — the honest corollary: two
    *distinct* attributes of one substance cannot both be in themselves.

  What is **no longer** available from `Pars1Axioms` is the unconditional
  `Attribute a s → a = s`, and with it `no_two_attributes` (no two distinct
  attributes of one substance at all). Those were theorems about a register
  in which attributes were substances by inference; under D23 they are gone
  on purpose, and attribute plurality is permitted again (GAP-49).

  *Kernel facts vs. reading.* Everything below is a kernel fact about the
  committed encoding: each statement says what follows from which named
  hypothesis. Whether Spinoza's attributes are also substances is an
  interpretive question this file does **not** decide — 1p4/1p19 read God
  and his attributes as one via *sive*, 1p10s declines to infer substancehood
  from per-se conception, and the literature has no consensus (SEP,
  "Spinoza's Theory of Attributes"; Shein 2009, §1.3–1.4, §1.8). GAP-49
  tracks the open options; D23 records why the axiom was restricted the
  weakest way that removes the forbidden inference.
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
    A12's precondition is met with no auxiliary hypothesis.

    Independent of A8: unchanged by D23. -/
theorem sameNature_eq {x y : Thing} (h : sameNature x y) : x = y := by
  obtain ⟨a, hax, hay⟩ := h
  exact Pars1Axioms.ax_substanceIdByAttribute x y a hax hay

/-- **Def. II has no instances.** Nothing is *finitum in suo genere*: Def. II
    asks for a thing `y ≠ x` of the same nature as `x`, and `sameNature_eq`
    forbids it. A12 — not the attribute-collapse — is what does the work, so
    Def. II's `∃ y` is satisfiable in no `Pars1Axioms` world, and 1p8's
    hypothesis (`prop_8_substanceIsNotFinite`) is satisfied vacuously in
    every such world.

    Independent of A8: unchanged by D23 (`no_finitumInSuoGenere` was already
    an A12-only result). -/
theorem no_finitumInSuoGenere : ¬ ∃ x : Thing, finitumInSuoGenere x := by
  rintro ⟨x, y, hne, hsame, _⟩
  exact hne (sameNature_eq hsame)

/-- **Attribute collapse, conditional on the assumption A8 no longer
    supplies.** An attribute of a substance IS that substance, given (i) the
    standing 1p11 hypothesis `hexists` and (ii) `inItself a`, i.e. that the
    attribute is itself in itself.

    Hypothesis (ii) is not decoration — it is the whole residual. Before D23
    it was discharged by A8 from A10 alone (`perSeConceived a → inItself a`
    unconditionally), which made every attribute a substance by inference;
    1p10's Scholium says exactly that inference is not available. With A8
    restricted to non-attributes, the premise is *stated* instead of
    *derived*, and this theorem isolates it: the collapse is
    "an attribute is in itself", and nothing else.

    Load-bearing steps and their axioms:
    - `a` is a substance: hypothesis `hin` + A10, Def. III;
    - `Attribute a g` from `Attribute a s`: A15;
    - `s = g`: A12 on attribute `a`;
    - `a = g`: A14 gives some `b` with `Attribute b a`, A15 lifts `b` to `g`,
      A12 on attribute `b`.

    A15's hypothesis is `IsGod g` — unoccupied without `hexists`. -/
theorem attribute_collapse_if_in_itself
    (hexists : ∃ g : Thing, IsGod g) (a s : Thing) (h : Attribute a s)
    (hin : inItself a) : a = s := by
  obtain ⟨g, hg⟩ := hexists
  -- `a` is itself a substance: A10 gives per-se conception, `hin` in-itself.
  have hps : perSeConceived a := Pars1Axioms.ax_attribute_perSe a s h
  have hsub : Substance a := ⟨hin, hps⟩
  -- A15 pushes every attribute of a substance onto God.
  have aog : Attribute a g := Pars1Axioms.ax_IsGod_has_attribute_of g s a hg h.1 h
  have sg : s = g := Pars1Axioms.ax_substanceIdByAttribute s g a h aog
  obtain ⟨b, hba⟩ := Pars1Axioms.ax_substance_has_attribute a hsub
  have bog : Attribute b g := Pars1Axioms.ax_IsGod_has_attribute_of g a b hg hsub hba
  have ag : a = g := Pars1Axioms.ax_substanceIdByAttribute a g b hba bog
  exact ag.trans sg.symm

/-- **At most one attribute of a substance is in itself.** The corollary that
    survives: given `hexists`, two *distinct* attributes of one substance
    cannot both satisfy `inItself`. Immediate from
    `attribute_collapse_if_in_itself` — each would be the substance, hence
    each other.

    The positive disjunction ("at least one is in itself") is **not**
    available: it is not derivable from the register, since nothing forces
    either attribute to be in itself. This is the exact shape the change
    leaves: a prohibition, not a forcing. -/
theorem distinct_attributes_not_both_inItself
    (hexists : ∃ g : Thing, IsGod g) {a b s : Thing}
    (hne : a ≠ b) (ha : Attribute a s) (hb : Attribute b s) :
    ¬ (inItself a ∧ inItself b) := by
  rintro ⟨hia, hib⟩
  exact hne ((attribute_collapse_if_in_itself hexists a s ha hia).trans
    (attribute_collapse_if_in_itself hexists b s hb hib).symm)

end collapse

end Ethica.Pars1
