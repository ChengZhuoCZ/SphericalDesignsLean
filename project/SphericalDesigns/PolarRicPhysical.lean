import SphericalDesigns.PolarRicEnergy
import SphericalDesigns.TrueLanePower
namespace SphericalDesigns.Polar.RicCert
open Real Finset
noncomputable section
set_option maxHeartbeats 700000
lemma parity_pair (m k:ℕ) (x:ℝ):
 rawWave m (m+k) (-x)=(-1:ℝ)^k*rawWave m (m+k) x ∧
 rawWave m (m+k+1) (-x)=(-1:ℝ)^(k+1)*rawWave m (m+k+1) x:=by
 induction k with
 | zero=>have t:rawWave m m (-x)=rawWave m m x:=(raw_constant m _).trans (raw_constant m _).symm
         simp[raw_first_step,t]
 | succ k h=>
   refine ⟨h.2,?_⟩
   have rhs:=raw_bonnet m k x
   have lhs:=raw_bonnet m k (-x)
   rw[h.1,h.2] at lhs
   have pos:(k:ℝ)+2≠0:=by positivity
   rw[show m+(k+1)+1=m+k+2 by omega]
   apply (mul_left_cancel₀ pos)
   simp only[pow_succ] at lhs ⊢
   linear_combination lhs-((-1:ℝ)^k)*rhs

lemma true_cell{m a b:ℕ}(m0:60≤m)(k:ℕ)(lim:m+k≤953)(hab:2*a≤Q ∧ 2*b≤Q)
 {θ η φ:ℝ}(ss:sin θ=sin η)(cc:cos θ=cos η ∨ cos θ= -cos η)
 (lo:(a:ℝ)/Q≤(1-cos η)/2)(hi:(1-cos η)/2≤(b:ℝ)/Q)
 (pos:4993/5000≤cos η):
 ‖measuredMode m k (latlon θ φ)‖^2≤mass m a b k:=by
 have g:cos η≤ztop a:=by
  unfold ztop;rw[Nat.cast_sub hab.1];push_cast
  apply (le_div_iff₀ qf).mpr
  have t:=(div_le_iff₀ qf).mp lo
  linarith only[t]
 have upp:=Forbidden.raw_mono m0 lim (show cos η∈Set.Ici (4993/5000:ℝ) from pos) (pos.trans g) g
 have rawsq: (rawWave m (m+k) (cos θ))^2≤(rawWave m (m+k) (ztop a))^2:=by
  have v:=(sq_le_sq₀ (Forbidden.nonnegative m0 lim pos) (Forbidden.nonnegative m0 lim (pos.trans g))).mpr upp
  rcases cc with h|h
  · rwa[h]
  · rw[h,(parity_pair m k _).1,mul_pow,show ((-1:ℝ)^k)^2=1 by rw[pow_right_comm];norm_num];simpa using v
 have sp:sin θ^2≤ampCap b:=by
  let u:ℝ:=(1-cos η)/2
  have up:u≤(b:ℝ)/Q:=hi
  have hhalf:(b:ℝ)/Q≤1/2:=by
   apply (div_le_iff₀ qf).mpr
   have w:2*(b:ℝ)≤Q:=by exact_mod_cast hab.2
   linarith only[w]
  have pd:=mul_nonneg (sub_nonneg.mpr up) (show 0≤1-(b:ℝ)/Q-u by linarith only[hhalf,up])
  have relation:sin η^2=4*u*(1-u):=by dsimp[u];nlinarith only [sin_sq_add_cos_sq η]
  rw[ss,relation];unfold ampCap;rw[Nat.cast_sub (by omega:b≤Q)]
  have eq:(4*(b:ℝ)*(Q-b))/(Q:ℝ)^2=4*((b:ℝ)/Q)*(1-(b:ℝ)/Q):=by field_simp[qf.ne'] <;>ring
  rw[eq];linarith only[pd]
 have deg:0<m:=by omega
 obtain ⟨j,rfl⟩:=Nat.exists_eq_succ_of_ne_zero deg.ne'
 rw[measured_sq];unfold mass
 have mult:=mul_le_mul (pow_le_pow_left₀ (sq_nonneg _) sp (j+1)) rawsq (sq_nonneg _) (pow_nonneg (amp_non b) _)
 calc _ = pref (j+1) k*((sin θ^2)^(j+1)*(rawWave (j+1) (j+1+k) (cos θ))^2):=by unfold actualWave pref;simp only [mul_pow];rw[pow_right_comm (sin θ) (j+1) 2];ring
      _ ≤_:=by rw[mul_assoc];exact mul_le_mul_of_nonneg_left mult (pref_non ..)
#print axioms true_cell
end
end SphericalDesigns.Polar.RicCert
