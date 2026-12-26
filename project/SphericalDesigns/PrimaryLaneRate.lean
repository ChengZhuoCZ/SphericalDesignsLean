import SphericalDesigns.GenericLaneRate
namespace SphericalDesigns.Polar
open Real
noncomputable section
set_option maxRecDepth 16384
set_option maxHeartbeats 1500000
theorem primary_rate:exp (((49/20:ℝ)-1/(49/20))/(143/100))/(49/20)^2≤87/125:=by
 let x:ℝ:=(((49/20:ℝ)-1/(49/20))/(143/100))/1024
 have p:0<1-x:=by norm_num[x]
 have e:exp x≤1/(1-x):=by
  rw[le_div_iff₀ p]
  have t:=Real.add_one_le_exp (-x)
  have u:1-x≤exp (-x):=by linarith only[t]
  simpa only[←exp_add,add_neg_cancel,exp_zero] using mul_le_mul_of_nonneg_left u (exp_pos x).le
 have v:=pow_le_pow_left₀ (exp_pos x).le e 1024
 rw[←exp_nat_mul,show (((1024:ℕ):ℝ)*x)=(((49/20:ℝ)-1/(49/20))/(143/100)) by norm_num[x]] at v
 apply (div_le_iff₀ (by norm_num)).mpr
 apply v.trans
 norm_num[x]
 rw[div_pow,div_le_div_iff₀ (by positivity) (by norm_num)]
 exact_mod_cast (show 7175168^1024*50000 ≤ (208887:Nat)*7165163^1024 by decide +kernel)
#print axioms primary_rate
end
end SphericalDesigns.Polar
