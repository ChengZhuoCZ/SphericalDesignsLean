import SphericalDesigns.WindTail.GridPerturbation
namespace SphericalDesigns.Construction.Window
open Finset Real MeasureTheory Sampling MeridianFourier
noncomputable section
set_option maxHeartbeats 650000
/-- Both lattices, with arbitrary sitewise excursions. No signed-density argument
or frequency folding is postulated: the function is the true windowed physical
meridian polynomial. h/2=π/a is the original physical sampling weight. -/
theorem true_sample_stability {a D:ℝ}(lo:(661/1250:ℝ)≤a/2)(hi:a/2≤π/2)(d0:0≤D)(pos:0≤remaining D)
 (τ:ℝ)(d:Grid→ℝ)(hd:∀i,|d i|≤D)(b:Bool){L n:ℕ}(hl:0<L)(nL:n≤L)(A:ℕ→ℝ)(z:ℝ):
 let p:=fun y=> (profile b L n A y)^2*(K (y-z))^2
 let j:=fun i=>p (idealSite a τ i+d i)
 Summable j ∧ (remaining D)^2*(∫y:ℝ,p y)≤(π/a)*∑'i,j i :=by
 intro p j
 have ha:0<a:=by linarith only[lo]
 let B:ℝ:=1+speed
 have ba:B≤a:=by dsimp[B,speed];linarith only[lo]
 have b0:0≤B:=by norm_num[B,speed]
 let F:=spectralProfile b L n A z
 let E:=∫x in -a..a,‖F x‖^2
 have ep:0≤E:=intervalIntegral.integral_nonneg (by linarith) (fun _ _=>sq_nonneg _)
 have h:=perturbed_packets lo hi ba b0 d0 τ F (spectral_cont ..) (spectral_support (a:=B) (by rfl) b hl nL A z) d hd
 obtain ⟨v,hv,hb⟩:=h
 have ev(i:Grid):‖v i‖^2=j i:=by
   rw[hv,show packet a F _= _ from windowed_profile ba b hl nL A z _,norm_mul,mul_pow]
   simp only[Complex.norm_real,Real.norm_eq_abs,sq_abs];rfl
 have S:Summable (fun i=>‖v i‖^2):=by simpa using (lp.memℓp v).summable (by norm_num)
 refine ⟨S.congr ev,?_⟩
 have V:‖v‖^2=∑'i,j i:=by rw[grid_norm];simp_rw[ev]
 have c:0≤1-cos (661/1250:ℝ):=sub_nonneg.mpr (cos_le_one _)
 have k:0≤2*a*E:=by positivity
 have t1:√(2*a*(1-cos (661/1250:ℝ))*E)=√(2*a*E)*√(1-cos (661/1250:ℝ)):=by
   rw[←Real.sqrt_mul k];congr 1;ring
 have t2:√(4*a*E)=√(2*a*E)*√2:=by rw[←Real.sqrt_mul k];congr 1;ring
 change √(2*a*(1-cos (661/1250:ℝ))*E)- (Real.exp (B*D)-1)*√(4*a*E)≤‖v‖ at hb
 rw[t1,t2] at hb
 have be:B=(1057/1000:ℝ):=by norm_num[B,speed]
 rw[be] at hb
 have ub:√(2*a*E)*remaining D≤‖v‖:=by unfold remaining;linear_combination hb
 have ub2:=pow_le_pow_left₀ (mul_nonneg (Real.sqrt_nonneg _) pos) ub 2
 rw[mul_pow,Real.sq_sqrt k,V] at ub2
 have P:(∫y:ℝ,p y)=2*π*E:=physical_plancherel ba b hl nL A z
 rw[P]
 have vv:=mul_le_mul_of_nonneg_left ub2 (show 0≤π/a by positivity)
 convert vv using 1;field_simp <;>ring
#print axioms true_sample_stability
end
end SphericalDesigns.Construction.Window
