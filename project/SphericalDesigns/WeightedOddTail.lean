import SphericalDesigns.OddLatitudeMoments
import SphericalDesigns.LatitudePhysicalTail
namespace SphericalDesigns.Construction.Latitude
open Real
noncomputable section
/-- The allowance 20*(9/10)^n is valid even beyond the manuscript's 100th
power cutoff. No finite truncation is used here. -/
lemma odd_margin (n:ℕ):(1+(101/100:ℝ)*n)*(62/100:ℝ)^n≤20*(9/10:ℝ)^n:=by
  by_cases h:n<2
  · interval_cases n <;>norm_num
  · obtain ⟨k,rfl⟩:∃k,n=k+2:=⟨n-2,by omega⟩
    induction k with
    | zero=>norm_num
    | succ k ih=>
      change _≤20*(9/10:ℝ)^(k+2+1)
      rw[show k+1+2=k+2+1 by omega,pow_succ,pow_succ (9/10:ℝ)]
      have a:((1:ℝ)+101/100*(k+2+1))*(62/100)≤(1+101/100*(k+2))*(9/10):=by
        linarith[Nat.cast_nonneg (α:=ℝ) k]
      have b:=mul_le_mul_of_nonneg_right a (by positivity : 0≤(62/100:ℝ)^(k+2))
      have c:=mul_le_mul_of_nonneg_right (ih (by omega)) (by norm_num : 0≤(9/10:ℝ))
      push_cast at *;nlinarith only[b,c]

theorem odd_cell_all {m z s:ℝ}(hi:680<m)(s0:0≤s)
    (spread:|z|+sqrt ((m+1)/(m-1))*s≤62/100)(n:ℕ):
    |oddDiff n m z s (sqrt ((m+1)/(m-1)))|/n.factorial≤20*(9/10:ℝ)^n/n.factorial:=by
  obtain ⟨p,_,dif,_⟩:=odd_scale hi
  exact div_le_div_of_nonneg_right ((odd_difference_bound n (by linarith) p s0 spread dif.le).trans (odd_margin n)) (by positivity)

theorem odd_cell_small {m z s:ℝ}(hi:680<m)(s0:0≤s)
    (spread:|z|+sqrt ((m+1)/(m-1))*s≤62/100)(n:ℕ)(hn:n≤100):
    |oddDiff n m z s (sqrt ((m+1)/(m-1)))|/n.factorial≤((n:ℝ)+2)*(62/100:ℝ)^n/n.factorial:=by
  obtain ⟨p,_,dif,_⟩:=odd_scale hi
  have h:=odd_difference_bound n (by linarith) p s0 spread dif.le
  have v:(n:ℝ)≤100:=by exact_mod_cast hn
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact h.trans (mul_le_mul_of_nonneg_right (by linarith) (by positivity))
end
end SphericalDesigns.Construction.Latitude
