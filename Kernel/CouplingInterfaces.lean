import Kernel.SilenceTheorem
import Kernel.ProductFormula_Cpow

/-!
# The two couplings as interfaces on the spectral parameter

Act b783, ruling (R393)(4)(e), row 10. `techne_kernel_cross_exclusion.all_pairs_excluded` (Bridge/CrossClassExclusion.lean
:76) takes the silence of the two couplings by definition: `kappa_product_formula` and `kappa_distributive` (Kernel/Kappa.lean
:26, :35) are each defined as `0`. On the configuration space whose points are the complex numbers `s`:
(i) for a nonzero rational `q`, the interface whose action at `s` is the adelic norm of `q` raised to `s` is universal, by
`ProductFormula.adelic_norm_cpow_eq_one` (Kernel/ProductFormula_Cpow.lean :19), and so silent by
`SilenceTheorem.silence_universal` (Kernel/SilenceTheorem.lean :74);
(ii) for integers `a, b, c`, the interface whose action at `s` is `a(b + c) − (ab + ac)` is universal, by the distributive law,
and so silent.
The statements are about rational numbers and integers and not about idele classes. Nothing in Kappa.lean or
CrossClassExclusion.lean is edited.
-/

namespace CouplingInterfaces

open SilenceTheorem

/-- The configuration space whose points are the complex numbers `s`. -/
def SpectralConfig : ConfigurationSpace :=
  { α := ℂ, nonempty := ⟨0⟩ }

/-- **(i) The product formula at `q`, as an interface:** the action at `s` is the adelic norm of `q` (the archimedean norm
times the `p`-adic norms over the primes of its numerator and denominator), cast to `ℂ` and raised to `s`. -/
noncomputable def productFormulaInterface (q : ℚ) : Interface SpectralConfig ℂ :=
  { action := fun (s : ℂ) => (((|q| * (q.num.natAbs.factorization.support ∪ q.den.factorization.support).prod
        (fun p => padicNorm p q) : ℚ) : ℂ)) ^ s,
    essential := True }

/-- (i) For a nonzero rational `q` the product-formula interface is universal: its action is `1` at every `s`. -/
theorem productFormulaInterface_universal (q : ℚ) (hq : q ≠ 0) :
    (productFormulaInterface q).is_universal := by
  intro s₁ s₂
  exact (ProductFormula.adelic_norm_cpow_eq_one q hq s₁).trans
    (ProductFormula.adelic_norm_cpow_eq_one q hq s₂).symm

/-- **(i) SILENT.** For a nonzero rational `q` the product-formula interface has `κ = 0`, by `silence_universal`. -/
theorem productFormulaInterface_silent (q : ℚ) (hq : q ≠ 0) :
    (productFormulaInterface q).kappa_zero :=
  silence_universal (productFormulaInterface q) (productFormulaInterface_universal q hq)

/-- **(ii) The distributive law at `a, b, c`, as an interface:** the action at `s` is `a(b + c) − (ab + ac)`. -/
def distributiveInterface (a b c : ℤ) : Interface SpectralConfig ℤ :=
  { action := fun (_ : ℂ) => a * (b + c) - (a * b + a * c),
    essential := True }

/-- (ii) The action is `0` at every `s`, by the distributive law. -/
theorem distributiveInterface_action (a b c : ℤ) (s : ℂ) : (distributiveInterface a b c).action s = 0 := by
  show a * (b + c) - (a * b + a * c) = 0
  rw [Int.mul_add, Int.sub_self]

/-- (ii) For integers `a, b, c` the distributive interface is universal. -/
theorem distributiveInterface_universal (a b c : ℤ) : (distributiveInterface a b c).is_universal := by
  intro s₁ s₂
  exact (distributiveInterface_action a b c s₁).trans (distributiveInterface_action a b c s₂).symm

/-- **(ii) SILENT.** For integers `a, b, c` the distributive interface has `κ = 0`, by `silence_universal`. -/
theorem distributiveInterface_silent (a b c : ℤ) : (distributiveInterface a b c).kappa_zero :=
  silence_universal (distributiveInterface a b c) (distributiveInterface_universal a b c)

end CouplingInterfaces
