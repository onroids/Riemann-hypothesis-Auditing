import Lean

/-!
Small counterexamples to general claims in the audit's Section 5.
These do not disprove RH or model the released RH proof.
Checked with official Lean 4.35.0; no Mathlib dependency.
-/
namespace InvalidityCubed

-- Weakening a premise to True does not make its conclusion free.
theorem true_imp_iff (P : Prop) : (True → P) ↔ P :=
  ⟨fun h => h True.intro, fun hp _ => hp⟩

theorem not_true_imp_false : ¬ (True → False) :=
  fun h => h True.intro

theorem false_imp (P : Prop) : False → P := False.elim

-- A reflexivity proof can refer to a definition in its type and value.
def namedNumber : Nat := 42
theorem named_reflexivity : namedNumber = namedNumber := rfl

-- Universal quantification does not discharge predicate-dependent premises.
theorem generic_uses_property (Γ : Nat → Prop) (hΓ : Γ 0) : Γ 0 := hΓ

theorem cannot_drop_premise : ¬ (∀ Γ : Nat → Prop, Γ 0) :=
  fun h => h (fun _ => False)

-- Equal proofs and replaceable witnesses do not make their proposition optional.
theorem proof_irrelevance (P : Prop) (p q : P) : p = q := rfl
theorem consumes_proposition (P : Prop) (h : P) : P := h

-- A term can carry arbitrarily extensible, mathematically unnecessary padding.
theorem padding0 : True := True.intro
theorem padding1 : True := padding0
theorem padding2 : True := padding1
theorem padding3 : True := padding2
theorem keep_second (_padding : True) (result : True) : True := result
theorem padded_truth : True := keep_second padding3 True.intro
theorem unpadded_truth : True := True.intro

-- Reflexivity can even have project THEOREMS in its transitive cone.
def chosenNumber : Nat := @ite Nat True (isTrue padding3) 42 0
theorem padded_reflexivity : chosenNumber = chosenNumber := rfl

-- A syntactically constant result type can itself abbreviate an implication.
-- The audit's identification of the actual Mathlib definition is therefore
-- important; the outer expression constructor alone is not a sufficient test.
def Alias : Prop := False → False
theorem alias_identity : Alias := fun h => h

#print true_imp_iff
#print not_true_imp_false
#print named_reflexivity
#print generic_uses_property
#print cannot_drop_premise
#print proof_irrelevance
#print consumes_proposition
#print padded_truth
#print unpadded_truth
#print padded_reflexivity
#print alias_identity

#print axioms true_imp_iff
#print axioms not_true_imp_false
#print axioms named_reflexivity
#print axioms generic_uses_property
#print axioms cannot_drop_premise
#print axioms proof_irrelevance
#print axioms consumes_proposition
#print axioms padded_truth
#print axioms unpadded_truth
#print axioms padded_reflexivity
#print axioms alias_identity

-- This reports syntax, not semantic necessity. Inspecting a proof equality
-- would be uninformative here because Lean has proof irrelevance.
open Lean Elab Command in
run_cmd do
  let env ← getEnv
  for name in [``named_reflexivity, ``padded_truth, ``padded_reflexivity,
      ``chosenNumber, ``alias_identity] do
    let some info := env.find? name | throwError "missing declaration {name}"
    logInfo m!"{name}: type constants = {info.type.getUsedConstants}"
    if let some value := info.value? (allowOpaque := true) then
      logInfo m!"{name}: value constants = {value.getUsedConstants}"

end InvalidityCubed
