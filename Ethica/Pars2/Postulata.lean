/-
  Spinoza, *Ethica* Pars II — the POSTULATA (the "physical interlude"
  postulates that follow Prop. II.13's scholium).

  The text's own pointer at the AXIOMATA marker reads *"Postulata vide
  post 13 propositionem"* — the six postulates are stated AFTER P2p13
  (between the 2p13 scholium and 2p14), as the premises Spinoza
  promises there (*"Eam autem hic explicare nec possum … Hoc tamen in
  genere dico quo corpus aliquod reliquis aptius est … In order to do
  so, I must premise a few propositions concerning the nature of
  bodies"*). This module registers them as STATED POSTULATES —
  Spinoza's own statements at the POSTULATA marker, NOT Section III
  commitments and NOT new auxiliary axioms: they need no
  `auxiliary_axioms.md` entry (that register is for commitments made
  *on Spinoza's behalf* beyond the stated register), exactly the
  `Pars2Axioms` status for 2a1–2a5. Registry rows `2post1`–`2post6`
  (kind `axiom`, pars 2).

  **The interpretive debt (disclosed up front)**: the postulates are
  the physical-basis commitments of the mind = idea-of-its-body
  reading — Spinoza's description of what the human body IS, so that
  2p12/2p13's perception claims and the downstream 2p14–2p19 arc have
  content. Their encoding choices (motion/rest, individuation,
  ratios of motion-and-rest) exceed the base layer everywhere, and
  the flattening disclosures are priced at GAP-41 (the GAP-37
  precedent: the stated-axiom encoding-shortfall register for
  Pars II). In brief, per postulate:
  - post. 1: "plurimis" (very many) → two distinct witnesses (2a4's
    "multis modis" two-witness precedent); "diversæ naturæ" →
    distinctness; "unumquodque valde compositum est" (each part
    itself very composite) → unencoded (no recursive composition
    operator).
  - post. 2: the three kinds carried as three witnessed parts.
  - post. 3: "plurimis modis" → two distinct external bodies; the
    parts-level affection carried once alongside the body-level.
  - post. 4: "plurimis aliis corporibus" → two distinct bodies;
    "continuo quasi regeneratur" (continual regeneration) →
    unencoded (no preservation-over-time machinery).
  - post. 5: the impinging relational core carried; "sæpe" (often)
    → unencoded (iteration/frequency machinery absent); the
    surface-change and imprint machinery ("ejus planum mutat et
    veluti … vestigia imprimit") → unencoded (GAP-41).
  - post. 6: "potest" (can) → the capability reading (the modal
    reading waits for a Pars II possibility layer — GAP-37's
    family); "plurimis modis … plurimisque modis" → two distinct
    external bodies moved AND arranged.

  **Satisfiability witness (M2 Task 5, GAP-41's constructibility note
  discharged)**: `Models/PostulateWitness.lean` builds a SEVEN-element
  world (`god`; the human `body`; the three post. 2 kinds
  `fluid`/`soft`/`hard`; two distinct external bodies `ext1`/`ext2`)
  over which ALL SIX postulate fields are discharged NON-VACUOUSLY
  (every "plurimis" gets distinct witnesses, the 2a4 two-witness
  precedent), over the FULL committed register (`Pars1Axioms` +
  `CausalAxioms` + `Pars2Axioms` on the D10 hub — the
  `ParallelismBench` pattern; kernel-checked rows
  `model-pars2PostulateWitness` / `cm2post_*`).
  **Airtight caveat (disclosed)**: the set is satisfiable TODAY; a
  future constraint on the still-unconstrained vocabulary could still
  make it jointly inconsistent — rerun this witness after any such
  change. The witness satisfies the ENCODED postulate fields, not the
  text's full content (motion/rest mechanics, recursive composition,
  surface-change machinery — GAP-41's flattening disclosures are
  unaffected).

  Sources: `texts/ethica2_la.txt` (POSTULATA marker, after the 2p13
  scholium) and `texts/en_part2_elwes.txt` (the `<div id="post
  N">` anchors). Exact quotes verified against both files.
-/
import Ethica.Pars2.Ontology

namespace Ethica.Pars2

open Ethica.Pars1
open Pars2World

universe u

/-- Pars II's six stated POSTULATA (after P2p13), as typeclass fields
    (the `Pars2Axioms` pattern: a `Prop` class parameterised by the
    vocabulary world, not extending it). These are Spinoza's own
    statements at the POSTULATA marker of Pars II — *stated
    postulates*, not Section III commitments; registered as rows
    `2post1`–`2post6` and carrying no `auxiliary_axioms.md` entry.

    Where a postulate exceeds the base vocabulary — motion/rest,
    individuation, ratios — the field encodes the mechanisable half
    (the existential / distinct-witness structure over the postulate
    vocabulary) and the shortfall is disclosed in the field's doc
    comment and priced at GAP-41 (the GAP-37 precedent). The
    postulates are the physical-basis commitments of the mind =
    idea-of-its-body reading: registered with that interpretive debt
    noted. -/
class Pars2Postulata (Thing : Type u) [Pars2World Thing] : Prop where
  /-- Post. 1 — the human body is composed of a number of individuals
      of diverse nature, each one of which is in itself extremely
      complex.

      LA: *Corpus humanum componitur ex plurimis (diversæ naturæ)
      individuis quorum unumquodque valde compositum est.*
      EN (Elwes): "The human body is composed of a number of
      individual parts, of diverse nature, each one of which is in
      itself extremely complex."

      Encoding: there is a human body, itself a particular thing
      (D7), with at least two DISTINCT component individuals, each
      itself a particular thing. Flattening (disclosed, GAP-41):
      "plurimis" (very many) → two distinct witnesses (the 2a4
      "multis modis" two-witness precedent); "diversæ naturæ" (of
      diverse nature) → distinctness — nature-diversity over modes
      needs a nature-comparison the register lacks (`sameNature` is
      substance-only, GAP-2's scope); "unumquodque valde compositum
      est" (each part itself very composite) → unencoded — no
      recursive composition operator exists at this layer. -/
  ax2post1_compositumExIndividuis :
    ∃ c : Thing, CorpusHumanum c ∧ ResSingularis c ∧
      ∃ p₁ p₂ : Thing, parsCorporis p₁ c ∧ parsCorporis p₂ c ∧
        p₁ ≠ p₂ ∧ ResSingularis p₁ ∧ ResSingularis p₂

  /-- Post. 2 — of the individuals composing the human body some are
      fluid, some soft, some hard.

      LA: *Individuorum ex quibus corpus humanum componitur quædam
      fluida, quædam mollia et quædam denique dura sunt.*
      EN (Elwes): "Of the individual parts composing the human body
      some are fluid, some soft, some hard."

      Encoding: the three kinds are witnessed — a fluid part, a soft
      part and a hard part of the same human body (the *quædam …
      quædam … quædam* existential structure). Flattening
      (disclosed, GAP-41): the motion/rest mechanics behind
      fluidity/softness/hardness (Lemma 3's territory: the
      slowest-moving parts determine hardness) are absent; the kinds
      travel as the `Fluidum`/`Molle`/`Durum` primitives. -/
  ax2post2_quaedamFluidaQuaedamMolliaDura :
    ∃ c p q r : Thing, CorpusHumanum c ∧
      parsCorporis p c ∧ parsCorporis q c ∧ parsCorporis r c ∧
      Fluidum p ∧ Molle q ∧ Durum r

  /-- Post. 3 — the individuals composing the human body, and
      consequently the human body itself, are affected by external
      bodies in a variety of ways.

      LA: *Individua corpus humanum componentia et consequenter ipsum
      humanum corpus a corporibus externis plurimis modis afficitur.*
      EN (Elwes): "The individual parts composing the human body, and
      consequently the human body itself, are affected in a variety
      of ways by external bodies."

      Encoding: a human body with a component part, affected by two
      DISTINCT external bodies — one at the part level, one at the
      body level. Flattening (disclosed, GAP-41): "plurimis modis"
      (variety of ways) → two distinct affector witnesses (the 2a4
      two-witness precedent); the "et consequenter" (and
      consequently) derivation from parts to whole is not mechanised
      — the body-level affection is stated alongside the part-level
      one, not derived from it. -/
  ax2post3_afficiturABExternis :
    ∃ c p e₁ e₂ : Thing, CorpusHumanum c ∧ parsCorporis p c ∧
      Corpus e₁ ∧ Corpus e₂ ∧ e₁ ≠ e₂ ∧
      afficiturExterno p e₁ ∧ afficiturExterno c e₂

  /-- Post. 4 — the human body needs, for its preservation, a number
      of other bodies, by which it is continually, so to speak,
      regenerated.

      LA: *Corpus humanum indiget ut conservetur plurimis aliis
      corporibus a quibus continuo quasi regeneratur.*
      EN (Elwes): "The human body stands in need for its preservation
      of a number of other bodies, by which it is continually, so to
      speak, regenerated."

      Encoding: a human body needing (at least) two DISTINCT other
      bodies for its preservation. Flattening (disclosed, GAP-41):
      "plurimis aliis corporibus" → two distinct witnesses (the 2a4
      precedent); the "continuo quasi regeneratur" (continual
      regeneration) half is unencoded — preservation-over-time is
      duration territory (D5's family), no machinery at this layer. -/
  ax2post4_indigetMultisCorporibus :
    ∃ c y₁ y₂ : Thing, CorpusHumanum c ∧
      Corpus y₁ ∧ Corpus y₂ ∧ y₁ ≠ y₂ ∧
      indigetAdConservandum c y₁ ∧ indigetAdConservandum c y₂

  /-- Post. 5 — when the fluid part of the human body is determined
      by an external body to impinge often on another soft part, it
      changes the surface of the latter and, as it were, leaves the
      impression thereupon of the external body which impels it.

      LA: *Cum corporis humani pars fluida a corpore externo
      determinatur ut in aliam mollem sæpe impingat, ejus planum
      mutat et veluti quædam corporis externi impellentis vestigia
      eidem imprimit.*
      EN (Elwes): "When the fluid part of the human body is
      determined by an external body to impinge often on another
      soft part, it changes the surface of the latter, and, as it
      were, leaves the impression thereupon of the external body
      which impels it."

      Encoding: the impinging relational core — a human body with a
      fluid part, a soft part, and an external body relative to
      which the fluid part impinges on the soft part. Flattening
      (disclosed, GAP-41): the surface-change and imprint machinery
      ("ejus planum mutat et veluti … vestigia imprimit") is
      unencoded — it is exactly the mechanical imagery the
      downstream 2p17c corollary runs on, and no plane/trace
      vocabulary exists; "sæpe" (often) is unencoded — iteration /
      frequency machinery absent. This is the postulate whose
      physical-individuation content most exceeds the layer. -/
  ax2post5_parsFluidaImpingitInMollem :
    ∃ c p q y : Thing, CorpusHumanum c ∧
      parsCorporis p c ∧ parsCorporis q c ∧
      Fluidum p ∧ Molle q ∧ ExternumAd y c ∧ impingit p q

  /-- Post. 6 — the human body can move external bodies and arrange
      them in a variety of ways.

      LA: *Corpus humanum potest corpora externa plurimis modis
      movere plurimisque modis disponere.*
      EN (Elwes): "The human body can move external bodies, and
      arrange them in a variety of ways."

      Encoding: a human body that can move and can arrange two
      DISTINCT external bodies (both verbs witnessed on both). 
      Flattening (disclosed, GAP-41): "potest" (can) → the
      capability reading carried by the relation names
      (`movetPotest`/`disponitPotest`); the modal reading waits for
      a Pars II possibility layer (GAP-37's family); "plurimis modis
      … plurimisque modis" (variety of ways) → two distinct witnesses
      (the 2a4 precedent). -/
  ax2post6_potestMovereEtDisponere :
    ∃ c y₁ y₂ : Thing, CorpusHumanum c ∧
      Corpus y₁ ∧ Corpus y₂ ∧ y₁ ≠ y₂ ∧
      ExternumAd y₁ c ∧ ExternumAd y₂ c ∧
      movetPotest c y₁ ∧ movetPotest c y₂ ∧
      disponitPotest c y₁ ∧ disponitPotest c y₂

end Ethica.Pars2
