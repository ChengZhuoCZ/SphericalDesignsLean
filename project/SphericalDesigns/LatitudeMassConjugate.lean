import SphericalDesigns.LatitudeJetReflection
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Complex Finset
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 520000
def averaged(k:ℤ)(v:ℝ):ℂ:=∑ j∈range 64,((2*(π:ℂ))^j/((j:ℂ)+1))*
  conv (intervalCoeff (ν k v)) (betaSeries (ν k v)) j
lemma at_zero(r:ℕ)(v:ℝ):expSeries 0 v r=if r=0 then 1 else 0:=by
 by_cases h:r=0
 · subst r;simp[expSeries,W]
 · simp[expSeries,W,zero_pow h,h]
lemma only_interval(k:ℤ)(v:ℝ)(j:ℕ):gradChar j 0 k v/(j.factorial:ℂ)=conv (intervalCoeff (ν k v)) (betaSeries (ν k v)) j:=by
 rw[true_normalized];unfold gradSeries;unfold conv
 simp only[at_zero,ite_mul,one_mul,zero_mul]
 rw[sum_ite_eq'];simp
theorem scalar_zero(k:ℤ)(v:ℝ):moment64 0 k v=averaged k v:=by
 unfold moment64 averaged;apply sum_congr rfl;intro r hr
 rw[←only_interval,tauWeight,Nat.factorial_succ];push_cast;simp only[div_eq_mul_inv,mul_inv_rev];ring
theorem scalar_one(k:ℤ)(v:ℝ):moment64 1 k v=conj (averaged k v):=by
 rw[←scalar_zero];unfold moment64;rw[map_sum];apply sum_congr rfl;intro j hj
 rw[reflected_jets,map_mul];congr 1
 have h:(conj (2:ℂ))=2:=Complex.conj_ofReal (2:ℝ)
 simp only[tauWeight,map_div₀,map_pow,map_mul,h,Complex.conj_ofReal,map_natCast]
/-- Both polarizations and both source locations use just three scalar averages
at 0,+a,-a, retaining the phases from y-w. -/
def triple(s:Bool)(a:ℝ)(k:ℤ)(b:Bool):ℂ:=
 let h:ℝ:=if b then 1 else -1
 let p:=(quarter s).1/2*W (a/2) h
 let q:=(quarter s).2/2*W (-(a/2)) h
 let avg:=fun v:ℝ=>if b then conj (averaged k v) else averaged k v
 p*avg a+(p+q)*avg 0+q*avg (-a)
theorem mass_three(s:Bool){a:ℝ}(pa:0<a)(sa:1/2<Real.sin (a/2))(h:ℝ)(k:ℤ):
 ‖Operator.physCoeff (fun x=>component s (pairAt a x (massSource a h))) k-
 ((h:ℂ)*basePref s/(Real.sin (a/2):ℂ))*(triple s a k true-triple s a k false)‖≤4*|h|/10^24:=by
 have e:=true_massP s pa sa h k
 simpa only[massP,innerP,sub_zero,zero_sub,scalar_one,scalar_zero,triple,ite_true,Bool.false_eq_true,ite_false] using e
#print axioms mass_three
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
