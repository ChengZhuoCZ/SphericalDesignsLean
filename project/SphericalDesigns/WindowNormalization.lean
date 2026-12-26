import SphericalDesigns.PeriodEnergy
import SphericalDesigns.PhysicalMoments
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

namespace SphericalDesigns.Construction.Window
open Real MeasureTheory Set Sampling
noncomputable section
set_option maxHeartbeats 1200000

def spectralWindow (x:ℝ):ℂ:=((4/3*cos (π*min 1 |x|/2)^4:ℝ):ℂ)
lemma window_cont : Continuous spectralWindow:=by unfold spectralWindow;fun_prop
lemma window_even (x:ℝ):spectralWindow (-x)=spectralWindow x:=by simp[spectralWindow]
lemma window_zero {x:ℝ}(h:1≤|x|):spectralWindow x=0:=by simp[spectralWindow,min_eq_left h]
lemma window_inner {x:ℝ}(hx:x∈Icc 0 1):spectralWindow x=((4/3*cos (π*x/2)^4:ℝ):ℂ):=by simp[spectralWindow,abs_of_nonneg hx.1,min_eq_right hx.2]

private theorem symmCrop {E:Type*}[NormedAddCommGroup E][NormedSpace ℝ E][CompleteSpace E]
    (f:ℝ→E)(cont:Continuous f)(zero:∀x,1≤|x|→f x=0):
    (∫x in (-2:ℝ)..2,f x)=∫x in (0:ℝ)..1, f (-x)+f x:=by
  have neg: (∫x in (-2:ℝ)..0,f x)=∫x in (0:ℝ)..2,f (-x):=by
    rw[intervalIntegral.integral_comp_neg];simp
  let g:=fun x:ℝ=>f (-x)+f x
  have cg:Continuous g:=(cont.comp continuous_neg).add cont
  have vanish:(∫x in (1:ℝ)..2,g x)=0:=by
    calc _ = ∫x in (1:ℝ)..2,(0:E):=by
          apply intervalIntegral.integral_congr;intro x hx
          have hx':x∈Icc 1 2:=by simpa [uIcc_of_le (by norm_num: (1:ℝ)≤2)] using hx
          have z:1≤|x|:=hx'.1.trans (le_abs_self _)
          simp[g,zero x z,zero (-x) (by simpa using z)]
         _=0:=by simp
  rw[← intervalIntegral.integral_add_adjacent_intervals (cont.intervalIntegrable (μ:=volume) (-2) 0) (cont.intervalIntegrable (μ:=volume) 0 2),neg,
      ←intervalIntegral.integral_add (f:=fun x=>f (-x)) (g:=f) ((cont.comp continuous_neg).intervalIntegrable (μ:=volume) 0 2) (cont.intervalIntegrable (μ:=volume) 0 2)]
  change (∫x in (0:ℝ)..2,g x)=_
  rw[←intervalIntegral.integral_add_adjacent_intervals (cg.intervalIntegrable (μ:=volume) 0 1) (cg.intervalIntegrable (μ:=volume) 1 2),vanish,add_zero]

theorem packet_window (v:ℝ):packet 2 spectralWindow v=(k v:ℂ):=by
  rw[packet,symmCrop _ (osc_cont window_cont v) (by intro x h;simp[osc,window_zero h])]
  have sym (w:ℝ):phase (-w)+phase w=2*(cos w:ℝ):=by
    rw[phase_cis,phase_cis];apply Complex.ext <;> simp [cis, Complex.cos_ofReal_re] <;> ring
  calc _ = ∫s in (0:ℝ)..1,((8/3*cos (π*s/2)^4*cos (v*s):ℝ):ℂ):=by
          apply intervalIntegral.integral_congr;intro s hs
          have hx:s∈Icc 0 1:=by simpa[uIcc_of_le zero_le_one] using hs
          dsimp only
          simp only[osc]
          rw[window_even,neg_mul,←mul_add,sym,window_inner hx]
          rw[mul_comm s v];push_cast;ring
       _ = _ :=by
          rw[intervalIntegral.integral_ofReal,k]
          congr 1
          rw[←intervalIntegral.integral_const_mul]
          apply intervalIntegral.integral_congr;intro x _;ring

lemma window_frequency_mass : (∫x in (-2:ℝ)..2,‖spectralWindow x‖^2)=35/36:=by
  rw[symmCrop _ (window_cont.norm.pow 2) (by intro x h;simp[window_zero h])]
  have reduce:(∫x in (0:ℝ)..1,‖spectralWindow (-x)‖^2+‖spectralWindow x‖^2)=
    (32/9)*∫x in (0:ℝ)..1,cos (π*x/2)^8:=by
    rw[←intervalIntegral.integral_const_mul]
    apply intervalIntegral.integral_congr;intro x hx
    have hi:x∈Icc 0 1:=by simpa[uIcc_of_le zero_le_one] using hx
    dsimp only
    rw[window_even,window_inner hi,Complex.norm_real,Real.norm_eq_abs,sq_abs];ring
  rw[reduce]
  have int:(∫x in (0:ℝ)..(π/2),cos x^8)=35*π/256:=by
    rw[show 8=6+2 by decide,integral_cos_pow,show 6=4+2 by decide,integral_cos_pow,
      show 4=2+2 by decide,integral_cos_pow,integral_cos_sq]
    norm_num[cos_pi_div_two,sin_pi_div_two];ring
  have scale:=intervalIntegral.integral_comp_mul_left (a:=(0:ℝ)) (b:=1) (f:=fun x:ℝ=>cos x^8) (c:=π/2) (by positivity : π/2 ≠ 0)
  simp only [mul_zero,mul_one,smul_eq_mul,int] at scale
  simp_rw [show ∀x:ℝ,π*x/2=(π/2)*x from fun x=>by ring];rw[scale];field_simp;ring

lemma window_K_integrable : Integrable (fun y:ℝ=>(K y)^2):=by
  let f:=fun y:ℝ=>(K y)^2
  have ii:IntegrableOn f (Ioi (130:ℝ)):=by
    simpa [f] using (moments_one_side 0 (by decide) (T:=130) (by unfold speed;linarith[pi_lt_d6])).1
  have neg:IntegrableOn f (Iio (-130:ℝ)):=by
    have i:IntegrableOn f (Ioi (-(-130:ℝ))) := by simpa using ii
    have g:=IntegrableOn.comp_neg_Iio (c:=(-130:ℝ)) (f:=f) i
    simpa only[f, K_even] using g
  have mid:IntegrableOn f (Icc (-130:ℝ) 130):=(K_continuous.pow 2).integrableOn_Icc
  have union:(Iio (-130:ℝ)∪Icc (-130:ℝ) 130)∪Ioi 130=univ:=by
    ext x;simp only[mem_union,mem_Iio,mem_Icc,mem_Ioi,mem_univ,iff_true];rcases lt_or_ge x (-130) with h|h
    · exact Or.inl (Or.inl h)
    · rcases le_or_gt x 130 with g|g
      · exact Or.inl (Or.inr ⟨h,g⟩)
      · exact Or.inr g
  have h:IntegrableOn f univ:=union ▸ (neg.union mid).union ii
  exact integrableOn_univ.mp h
/-- The normalizing factor from p.18 is precisely the square-integral of
the paper's (unnormalized) physical window, hence the actual K has unit mass. -/
theorem physical_unit_mass : (∫y:ℝ,(K y)^2)=1:=by
  have hZ:0<Z:=by linarith[Z_gt]
  have sp:0<speed:=by norm_num[speed]
  have se (y:ℝ):k (speed*y)^2=Z*(K y)^2:=by
    unfold K;rw[div_pow,sq_sqrt hZ.le];field_simp
  have ig:Integrable (fun y:ℝ=>k (speed*y)^2):=
    (window_K_integrable.const_mul Z).congr (ae_of_all _ (fun x=>(se x).symm))
  have raw:Integrable (fun y:ℝ=>k y^2):=
    (integrable_comp_mul_left_iff (fun y:ℝ=>k y^2) sp.ne').mp ig
  have pn (y:ℝ):‖packet 2 spectralWindow y‖^2=k y^2:=by
    rw[packet_window,Complex.norm_real,Real.norm_eq_abs,sq_abs]
  have ps:=packet_plancherel (a:=2) (by norm_num) spectralWindow window_cont
    (window_zero (by norm_num)) (window_zero (by norm_num)) (by
      intro x hx;by_cases h:1≤x
      · left;exact window_zero (h.trans (le_abs_self _))
      · right;apply window_zero;rw[abs_of_nonpos (by linarith)];linarith)
    (by simpa only[pn] using raw)
  simp only[pn,window_frequency_mass] at ps
  have di:(∫y:ℝ,k (speed*y)^2)=speed⁻¹*(∫y:ℝ,k y^2):=by
    have w:=Measure.integral_comp_mul_left (fun y:ℝ=>k y^2) speed
    simpa only[abs_of_pos (inv_pos.mpr sp),smul_eq_mul] using w
  simp_rw[se,integral_const_mul] at di
  rw[ps] at di;apply (mul_left_cancel₀ hZ.ne');rw[mul_one,di,Z];ring
end
end SphericalDesigns.Construction.Window
