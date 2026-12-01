import Kernel.ProductFormula_Clean
import Mathlib.Analysis.SpecialFunctions.Pow.Complex

/-!
# The product formula over ℚ, raised to a complex power

Beside `ProductFormula.product_formula_rat` (`Kernel/ProductFormula_Clean.lean`): the archimedean norm of a
nonzero rational times the product of its `p`-adic norms over the primes of its numerator and denominator is `1`,
so that product, cast to `ℂ` and raised to any complex power `s`, is `1`.

This file imports `Kernel.ProductFormula_Clean` and not `Kernel.ProductFormula_Rat`: the two files declare
`valRat_eq_factorization`, `nat_eq_factorization_prod` and `coprime_prime_pow_norm` in one namespace.
-/

namespace ProductFormula

/-- The adelic norm of a nonzero rational, at the primes of its numerator and denominator and at the
archimedean place, raised to a complex power `s`, is `1`. -/
theorem adelic_norm_cpow_eq_one (q : ℚ) (hq : q ≠ 0) (s : ℂ) :
    (((|q| * (q.num.natAbs.factorization.support ∪ q.den.factorization.support).prod
        (fun p => padicNorm p q) : ℚ) : ℂ)) ^ s = 1 := by
  rw [product_formula_rat q hq]
  simp

end ProductFormula
