import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Real.Sqrt
import Kernel.Voice1

/-!
# FixedPoint: the fixed point of `m ↦ x / m`, and the balance over the reals

THIS PROGRAMME'S WORK (act b785, ruling (R395)(4)(d)), beside `Kernel/Voice1.lean`, whose `balance_theorem` is stated for a
prime. Here the two statements over the reals:

* `fixed_point_div`: for real `x` and `m` with `0 < x` and `0 < m`, `x / m = m` exactly when `m = √x`;
* `balance_real`: for real `x > 1` and real `u`, `x ^ (−u) = x ^ (−(1 − u))` exactly when `u = 1/2`;

and `balance_theorem_of_real`, Voice1's `balance_theorem` read as the instance of `balance_real` at a prime. No statement of
`Voice1.lean` is edited.
-/

namespace techne_kernel_fixedpoint

open Real

/-- **The fixed point of `m ↦ x / m`**: for `0 < x` and `0 < m`, `x / m = m` exactly when `m = √x`. -/
theorem fixed_point_div (x m : ℝ) (hx : 0 < x) (hm : 0 < m) : x / m = m ↔ m = Real.sqrt x := by
  rw [div_eq_iff hm.ne']
  constructor
  · intro h
    rw [h]
    exact (Real.sqrt_mul_self hm.le).symm
  · intro h
    rw [h, Real.mul_self_sqrt hx.le]

/-- **The balance over the reals**: for `x > 1`, `x ^ (−u) = x ^ (−(1 − u))` exactly when `u = 1/2`. -/
theorem balance_real (x u : ℝ) (hx : 1 < x) : x ^ (-u) = x ^ (-(1 - u)) ↔ u = 1 / 2 := by
  constructor
  · intro h
    have hexp : -u = -(1 - u) := by
      rcases lt_trichotomy (-u) (-(1 - u)) with hlt | heq | hgt
      · exact absurd h (ne_of_lt ((Real.rpow_lt_rpow_left_iff hx).mpr hlt))
      · exact heq
      · exact absurd h (ne_of_gt ((Real.rpow_lt_rpow_left_iff hx).mpr hgt))
    linarith
  · intro h
    rw [h]
    ring_nf

/-- Voice1's `balance_theorem`, at a prime, as the instance of `balance_real`. -/
theorem balance_theorem_of_real (p : ℕ) (hp : Nat.Prime p) (s : ℝ) :
    (techne_kernel_voice1.prime_as_real p hp) ^ (-s) = (techne_kernel_voice1.prime_as_real p hp) ^ (-(1 - s))
      ↔ s = 1 / 2 :=
  balance_real _ s (techne_kernel_voice1.prime_gt_one hp)

end techne_kernel_fixedpoint
