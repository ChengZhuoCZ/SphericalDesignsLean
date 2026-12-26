import SphericalDesigns.PolarRicAdvance
import SphericalDesigns.TrueLanePower
namespace SphericalDesigns.Polar.RicCert
open Real Finset
noncomputable section
set_option maxHeartbeats 700000
theorem sum_amp(m a b:ℕ)(m0:60≤m)(cap:4993/5000≤ztop a)(K:ℕ)(hi:m+K≤954):
 ∑k∈range K,mass m a b k ≤ ((state m a b K).acc:ℝ)/B:=by
 induction K with
 |zero=>rw[sum_range_zero];change (0:ℝ)≤((0:ℕ):ℝ)/B;rw[Nat.cast_zero,zero_div]
 |succ K ih=>
  rw[sum_range_succ]
  have v:=add_le_add (ih (by omega)) (state_amp m a b K m0 (by omega) cap)
  change _≤(((state m a b K).acc+(state m a b K).amp:ℕ):ℝ)/B
  push_cast;rw[add_div];exact v
theorem accepted{m a b c:ℕ}(m0:60≤m)(mm:m≤953)(cap:4993/5000≤ztop a)(cert:good m a b c):
  (4*(m:ℝ))^2*∑k∈range (954-m),mass m a b k ≤ ((c:ℝ)/1000000)^2:=by
 have s:=sum_amp m a b m0 cap (954-m) (by omega)
 have g:16*(m:ℝ)^2*((state m a b (954-m)).acc:ℝ)*10^12 ≤ (c:ℝ)^2*B:=by exact_mod_cast cert
 apply (mul_le_mul_of_nonneg_left s (sq_nonneg _)).trans
 apply (mul_le_mul_left bf).mp
 calc _ = (4*(m:ℝ))^2*(state m a b (954-m)).acc:=by
        rw[show (B:ℝ)*((4*(m:ℝ))^2*((state m a b (954-m)).acc/B))=(4*(m:ℝ))^2*((B:ℝ)*((state m a b (954-m)).acc/B)) by ring, mul_div_cancel₀ _ bf.ne']
      _ ≤_:=by linarith only[g]
#print axioms accepted
end
end SphericalDesigns.Polar.RicCert
