/-
SIDE-kernel -- Bridge/OnePageStatement.lean
THIS PROGRAMME'S WORK (act b774, ruling (R384)(4), clause (L)(m), W-ORD-STATEMENT-FILE) -- NOT VENDORED.

THE STATEMENT LAYER OF ONE PAGE, ITS THREE ROWS IN THIS KERNEL. The page's Correspondence table names three rows here,
`Bridge/TheBridgeComplete.lean`: the seven classes (`MechanismClass`, `seven_classes`, :20, :25), each class's condition on a
real sigma (`produces_offline`, :157) and that no class's condition holds (`none_produce`, :198). Each is stated here apart
from its proof, as a declaration closed by the name that proves it, in the form of SIDE-explicit-formula's
SIDEExplicitFormula/OnePageStatement.lean, which states the table's other rows. The row that is a definition is stated as its
unfolding at each class, closed by `Iff.rfl`. Nothing here is proved anew: each proof is the cited name.

THE DEFINITIONS THESE STATEMENTS REST ON, by file and line in this kernel:
  `MechanismClass` Bridge/TheBridgeComplete.lean :20 ; `produces_offline` :157 ; `hadamard_contrib` :138 ;
  `techne_kernel_voice3b.zero_codimension` Kernel/Voice3b.lean :109.

What the rows say, read at their statements: six of the seven conditions name an equation in a real sigma that holds at
sigma = 1/2 alone, and the seventh compares a constant function at two points. `none_produce` is a statement about these
seven conditions; it names no zero of any function.
-/
import Bridge.TheBridgeComplete

namespace OnePage

/-- The seven classes (Bridge/TheBridgeComplete.lean :20, :25): the defined type has seven elements. -/
theorem seven_classes : Fintype.card MechanismClass = 7 :=
  _root_.seven_classes

/-- Each class's condition on a real sigma (Bridge/TheBridgeComplete.lean :157), its definition unfolded at each class. -/
theorem produces_offline_def :
    (produces_offline .C1_schwarz ↔ ∃ σ : Real, σ ≠ 1 / 2 ∧ σ = 1 - σ) ∧
    (produces_offline .C2_euler ↔ ∃ σ : Real, σ ≠ 1 / 2 ∧ -σ = -(1 - σ)) ∧
    (produces_offline .C3_functional_eq ↔ ∃ σ : Real, σ ≠ 1 / 2 ∧ (1 - σ) = σ) ∧
    (produces_offline .C4_modular ↔ ∃ σ : Real, σ ≠ 1 / 2 ∧ 1 - σ = σ) ∧
    (produces_offline .C5_spectral ↔ ∃ σ : Real, σ ≠ 1 / 2 ∧ σ - 1 / 2 = 0) ∧
    (produces_offline .C6_cauchy_riemann ↔
      ∃ σ : Real, σ ≠ 1 / 2 ∧ techne_kernel_voice3b.zero_codimension σ = 1) ∧
    (produces_offline .C7_hadamard ↔ ∃ σ : Real, hadamard_contrib σ ≠ hadamard_contrib (1 / 2)) :=
  ⟨Iff.rfl, Iff.rfl, Iff.rfl, Iff.rfl, Iff.rfl, Iff.rfl, Iff.rfl⟩

/-- No class's condition holds (Bridge/TheBridgeComplete.lean :198). -/
theorem none_produce : ∀ c : MechanismClass, ¬ produces_offline c :=
  _root_.none_produce

end OnePage
