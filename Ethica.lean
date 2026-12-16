/-
  Spinoza, *Ethica Ordine Geometrico Demonstrata* — Lean 4 formalisation.

  Top-level module. Re-exports each Pars in turn. Build with
  `lake build`; check propositions interactively in your editor.
-/

-- Pars I — De Deo
import Ethica.Pars1.Definitions
import Ethica.Pars1.Axioms
import Ethica.Pars1.Causation
import Ethica.Pars1.Propositions
import Ethica.Pars1.AttributeCollapse
import Ethica.Pars1.Ontology2
import Ethica.Pars1.Propositions2
import Ethica.Pars1.Propositions3
import Ethica.Pars1.Propositions4
import Ethica.Pars1.Propositions5
import Ethica.Pars1.Propositions6
import Ethica.Pars1.Propositions7
import Ethica.Pars1.Models.SingleSubstance
import Ethica.Pars1.Models.TwoSubstance
import Ethica.Pars1.ModalForm
import Ethica.Pars1.Models.MultiWorld
import Ethica.Pars1.Models.Counterexamples
import Ethica.Pars1.Models.ExpressionWitness
import Ethica.Pars1.Models.AttributeCycle

-- Pars II — De natura et origine mentis
import Ethica.Pars2.Ontology
import Ethica.Pars2.Composition
import Ethica.Pars2.Propositions
import Ethica.Pars2.Postulata
import Ethica.Pars2.Models.HubUnit
import Ethica.Pars2.Models.ParallelismBench
import Ethica.Pars2.Models.PostulateWitness
import Ethica.Pars2.Models.ReferturWitness
import Ethica.Pars2.Models.IndividuationWitness
import Ethica.Pars2.Models.GapFillWitness
import Ethica.Pars2.Models.CloseWitness

-- Pars III — De origine et natura affectuum
import Ethica.Pars3.Definitions
import Ethica.Pars3.Propositions
import Ethica.Pars3.Models.Witness
import Ethica.Pars3.Models.ExpressionWitness
import Ethica.Pars3.Models.AversioWitness
import Ethica.Pars3.Models.AffectusWitness
import Ethica.Pars3.Models.ImitatioWitness
import Ethica.Pars3.Models.UltimaWitness

-- Pars IV — De servitute humana
import Ethica.Pars4.Definitions
import Ethica.Pars4.Propositions
import Ethica.Pars4.Models.Witness

-- Pars V — De potentia intellectus seu de libertate humana
import Ethica.Pars5.Definitions
import Ethica.Pars5.Propositions
import Ethica.Pars5.Models.Witness

-- Whole-Ethica consistency witness (one finite world satisfying all five Parts' axiom stacks)
import Ethica.Models.EthicaWitness
