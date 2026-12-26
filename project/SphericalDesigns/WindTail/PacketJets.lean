import SphericalDesigns.WindTail.LocalParseval
import Mathlib.MeasureTheory.Integral.DominatedConvergence
namespace SphericalDesigns.Construction.Sampling
open Finset Real Set MeasureTheory
noncomputable section
set_option maxHeartbeats 1000000
def freqJet (n:ℕ)(F:ℝ→ℂ)(x:ℝ):ℂ:=((x:ℂ)*Complex.I)^n*F x
lemma jet_cont (n:ℕ){F:ℝ→ℂ}(cf:Continuous F):Continuous (freqJet n F):=by unfold freqJet;fun_prop
lemma jet_norm (n:ℕ)(F:ℝ→ℂ)(x:ℝ):‖freqJet n F x‖=|x|^n*‖F x‖:=by simp [freqJet,norm_mul,norm_pow,Complex.norm_real]
theorem packet_taylor (a y d:ℝ)(F:ℝ→ℂ)(cf:Continuous F):
 HasSum (fun n:ℕ=>(d:ℂ)^n/(n.factorial:ℂ)*packet a (freqJet n F) y) (packet a F (y+d)):=by
 let h(n:ℕ)(x:ℝ):ℂ:=(d:ℂ)^n/(n.factorial:ℂ)*osc (freqJet n F) y x
 let b(n:ℕ)(x:ℝ):ℝ:=((|d|) * (|x|))^n/(n.factorial:ℝ)*‖F x‖
 have nh(n:ℕ)(x:ℝ):‖h n x‖=b n x:=by
   simp [h,b,osc,norm_mul,norm_div,norm_pow,phase_norm,jet_norm,mul_pow,Complex.norm_real]
   ring
 have sb(x:ℝ):HasSum (fun n=>b n x) (Real.exp ((|d|) * (|x|))*‖F x‖):=by
   simpa only[b,Real.exp_eq_exp_ℝ] using (NormedSpace.expSeries_div_hasSum_exp ℝ ((|d|) * (|x|))).mul_right (‖F x‖)
 have sh(x:ℝ):HasSum (fun n=>h n x) (osc F (y+d) x):=by
   let v:ℂ:=(d:ℂ)*(x:ℂ)*Complex.I
   have he:=((NormedSpace.expSeries_div_hasSum_exp ℂ v).mul_right (osc F y x))
   have heq(n:ℕ):h n x=v^n/(n.factorial:ℂ)*osc F y x:=by
     simp only[h,osc,freqJet,v,mul_pow];ring
   simp_rw[heq];convert he using 1
   rw[←Complex.exp_eq_exp_ℂ];unfold osc
   rw[mul_add,phase_add];dsimp[v,phase];push_cast;ring_nf
 have H:=intervalIntegral.hasSum_integral_of_dominated_convergence (a:= -a) (b:=a) (μ:=volume) (F:=h) (f:=osc F (y+d)) b
   (fun n=>(continuous_const.mul (osc_cont (jet_cont n cf) y)).aestronglyMeasurable)
   (fun n=>ae_of_all _ (fun x _=>(nh n x).le))
   (ae_of_all _ (fun x _=>(sb x).summable))
   (by simp_rw[(sb _).tsum_eq];exact (Real.continuous_exp.comp (continuous_const.mul continuous_abs)).mul cf.norm |>.intervalIntegrable ..)
   (ae_of_all _ (fun x _=>sh x))
 simpa only[h,intervalIntegral.integral_const_mul,packet] using H
lemma square_summable {a:ℝ}(ha:0<a)(F:ℝ→ℂ)(hf:Continuous F)(l:F (-a)=0)(r:F a=0)(y:ℝ):
 Summable (fun j:ℤ=>‖packet a F (y-2*π/a*j)‖^2):=by
 letI :Fact (0<a):=⟨ha⟩
 let f:=folded a y F
 let g:C(AddCircle a,ℂ):=⟨AddCircle.liftIoc a 0 f,AddCircle.liftIoc_zero_continuous (folded_endpoints a y l r) (folded_cont hf ..).continuousOn⟩
 let G:=ContinuousMap.toLp (E:=ℂ) 2 AddCircle.haarAddCircle ℂ g
 have ec(j:ℤ):fourierCoeff G j=fourierCoeffOn ha f j:=by
   rw[fourierCoeff_toLp];simpa[g,zero_add] using fourierCoeff_liftIoc_eq (T:=a) (a:=0) f j
 have hs:Summable (fun j:ℤ=>‖fourierCoeff G j‖^2):=by
   simp_rw[←fourierBasis_repr]
   apply_mod_cast (lp.memℓp (fourierBasis.repr G)).summable (by norm_num)
 have he(j:ℤ):a^2*‖fourierCoeff G j‖^2=‖packet a F (y-2*π/a*j)‖^2:=by
   rw[ec,coefficient_sample ha F hf,norm_smul,Real.norm_eq_abs,abs_of_pos (one_div_pos.mpr ha)]
   field_simp
 exact (hs.mul_left (a^2)).congr (fun i=>he i)
lemma jet_energy {a B:ℝ}(ha:0≤a)(hb:0≤B){F:ℝ→ℂ}(cf:Continuous F)(spt:∀ x,B≤|x|→F x=0)(n:ℕ):
 (∫x in -a..a,‖freqJet n F x‖^2)≤(B^n)^2*(∫x in -a..a,‖F x‖^2):=by
 rw[←intervalIntegral.integral_const_mul]
 apply intervalIntegral.integral_mono_on (by linarith) (((jet_cont n cf).norm.pow 2).intervalIntegrable ..)
   ((continuous_const.mul (cf.norm.pow 2)).intervalIntegrable ..)
 intro x _;rw[jet_norm,mul_pow]
 by_cases h:B≤|x|
 · simp[spt x h]
 · apply mul_le_mul_of_nonneg_right _ (sq_nonneg _)
   exact pow_le_pow_left₀ (by positivity) (pow_le_pow_left₀ (abs_nonneg _) (le_of_not_ge h) _) 2
#print axioms packet_taylor
#print axioms square_summable
#print axioms jet_energy
end
end SphericalDesigns.Construction.Sampling
