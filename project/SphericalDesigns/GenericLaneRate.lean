import SphericalDesigns.TrueLanePower
namespace SphericalDesigns.Polar
open Finset Real
noncomputable section
theorem measured_lane_general (L j:ℕ)(Lp:0<L)(θ φ:ℝ){u r b:ℝ}
 (up:0<u)(r1:1≤r)(ur:2≤u*r)(bp:0≤b)(rb:exp ((r-1/r)/u)/r^2≤b)
 (cap:u*L*|sin θ|≤((j+1:ℕ):ℝ)):
 (∑l∈Ico (j+1) L,‖measuredMode (j+1) (l-(j+1)) (latlon θ φ)‖^2)
 ≤ 2*(2/((j:ℝ)+1)*b^(j+1)):=by
 let Q:=fun (l:ℕ)=>actualWave (j+1) (l-(j+1)) (sin θ) (cos θ)
 have c(l:ℕ)(hl:l∈Ico (j+1) L):Q l^2≤(2*(l:ℝ)+1)*((l:ℝ)/L*b)^(j+1):=by
  have hj:=(mem_Ico.mp hl).1;have hh:=(mem_Ico.mp hl).2
  obtain ⟨n,rfl⟩:=Nat.exists_eq_succ_of_ne_zero (show l≠0 by omega)
  have h:=cone_decay (n:=n) (j:=j) (L:=L) (by omega) (by omega) θ up r1 ur cap
  dsimp[Q];rw[show n+1-(j+1)=n-j by omega]
  apply h.trans;apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply pow_le_pow_left₀ (by positivity)
  exact mul_le_mul_of_nonneg_left rb (by positivity)
 have base:=fixed_mode_cap Lp b bp Q c
 calc _ = 2*(∑l∈Ico (j+1) L,Q l^2/((l:ℝ)*(l+1))):=by
       rw[mul_sum];apply sum_congr rfl;intro l hl
       have add:j+1+(l-(j+1))=l:=by have h:=(mem_Ico.mp hl).1;omega
       have ac:((j+1:ℕ):ℝ)+((l-(j+1):ℕ):ℝ)=(l:ℝ):=by exact_mod_cast add
       rw[measured_sq,ac];dsimp[Q];ring
      _≤_:=mul_le_mul_of_nonneg_left base (by norm_num)
theorem strong_rate:exp (((11/2:ℝ)-1/(11/2))/(143/50))/(11/2)^2≤43/200:=by
 let x:ℝ:=(((11/2:ℝ)-1/(11/2))/(143/50))/256
 have p:0<1-x:=by norm_num[x]
 have e:exp x≤1/(1-x):=by
  rw[le_div_iff₀ p]
  have t:=Real.add_one_le_exp (-x)
  have u:1-x≤exp (-x):=by linarith only[t]
  simpa only[←exp_add,add_neg_cancel,exp_zero] using mul_le_mul_of_nonneg_left u (exp_pos x).le
 have v:=pow_le_pow_left₀ (exp_pos x).le e 256
 rw[←exp_nat_mul,show (((256:ℕ):ℝ)*x)=(((11/2:ℝ)-1/(11/2))/(143/50)) by norm_num[x]] at v
 apply (div_le_iff₀ (by norm_num)).mpr
 apply v.trans
 norm_num[x]
#print axioms measured_lane_general
#print axioms strong_rate
end
end SphericalDesigns.Polar
