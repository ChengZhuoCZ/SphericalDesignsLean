import SphericalDesigns.LatitudeGeneralSymbol
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
namespace SphericalDesigns.Construction.Latitude.Kernel
open Real Complex Set Finset MeasureTheory
noncomputable section
set_option maxHeartbeats 1500000
def tauJ (y:ℝ)(j:ℕ)(x:ℝ):ℂ:=∫t in (0:ℝ)..1,exponentialJet (2*π*t) y j x
lemma tau_point_cont (j:ℕ)(y x:ℝ):Continuous (fun t:ℝ=>exponentialJet (2*π*t) y j x):=by
  unfold exponentialJet;fun_prop
lemma tau_point_bound (j:ℕ)(x y:ℝ){t:ℝ}(ht:t∈Set.uIoc (0:ℝ) 1):‖exponentialJet (2*π*t) y j x‖≤(2*π)^j:=by
  rw[Set.uIoc_of_le zero_le_one] at ht
  have tp : 0≤t := ht.1.le
  rw[exponential_estimate,abs_of_nonneg (by positivity : 0≤2*π*t)]
  exact pow_le_pow_left₀ (by positivity) (by nlinarith only[ht.2,pi_pos,mul_le_mul_of_nonneg_left ht.2 (by positivity:0≤2*π)]) _
lemma tau_chain (y:ℝ):chain (tauJ y):=by
  intro j x
  let F:=fun x t:ℝ=>exponentialJet (2*π*t) y j x
  let F':=fun x t:ℝ=>exponentialJet (2*π*t) y (j+1) x
  exact (intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ:=volume) (a:=0) (b:=1) (F:=F) (F':=F') (x₀:=x) (bound:=fun _=>(2*π)^(j+1))
      (by norm_num:0<(1:ℝ)) (Filter.Eventually.of_forall (fun u=>(tau_point_cont j y u).aestronglyMeasurable))
      ((tau_point_cont j y x).intervalIntegrable ..) (tau_point_cont (j+1) y x).aestronglyMeasurable
      (Filter.Eventually.of_forall (fun t ht u _=>tau_point_bound (j+1) u y ht)) (continuous_const.intervalIntegrable ..)
      (Filter.Eventually.of_forall (fun t _ u _=>exponential_chain (2*π*t) y j u))).2
lemma tau_bound (y:ℝ)(j:ℕ)(x:ℝ):‖tauJ y j x‖≤(2*π)^j:=by
  have h:=intervalIntegral.norm_integral_le_of_norm_le_const (a:=(0:ℝ)) (b:=1) (fun t ht=>tau_point_bound j x y ht)
  simpa only[tauJ,sub_zero,abs_one,mul_one,one_mul] using h
def tauFun (x:ℝ):ℂ:=∫t in (0:ℝ)..1,Complex.exp ((((2*π*t*x):ℝ):ℂ)*I)
lemma tau_zero (y x:ℝ):tauJ y 0 x=tauFun (x-y):=by simp only[tauJ,tauFun,exponentialJet,pow_zero,one_mul]
def innerM (s:Bool)(a y w:ℝ):Jets:=
  prodJet (prodJet (tauJ y) (waveJ false (a/2) y)) (waveJ s (a/2) w)
lemma innerM_chain (s:Bool)(a y w:ℝ):chain (innerM s a y w):=prod_chain (prod_chain (tau_chain y) (wave_chain false (a/2) y)) (wave_chain s (a/2) w)
lemma innerM_bound (s:Bool)(a y w:ℝ)(ap:0≤a)(j:ℕ)(x:ℝ):
  ‖innerM s a y w j x‖≤(2*π+a)^j:=by
  have b(t:Bool)(Y:ℝ)(i:ℕ):‖waveJ t (a/2) Y i x‖≤1*(a/2)^i:=by simpa[abs_of_nonneg (by positivity:0≤a/2)] using wave_norm t (a/2) Y x i
  have inb(i:ℕ):‖prodJet (tauJ y) (waveJ false (a/2) y) i x‖≤1*(2*π+a/2)^i:=by
    have u:=product_estimate (j:=i) (fun k _=>le_trans (tau_bound y k x) (by rw[one_mul]: (2*π)^k≤1*(2*π)^k))
       (fun k _=>b false y k) zero_le_one zero_le_one (by positivity) (by positivity)
    simpa using u
  have both:=product_estimate (j:=j) (fun i _=>inb i) (fun i _=>b s w i) zero_le_one zero_le_one (by positivity) (by positivity)
  simpa only[one_mul,show 2*π+a/2+a/2=2*π+a by ring] using both
def massJet (s:Bool)(a h:ℝ):Jets:=
  mixJ ((h:ℂ)*basePref s/(Real.sin (a/2):ℂ)) (-((h:ℂ)*basePref s/(Real.sin (a/2):ℂ))) (innerM s a 1 0) (innerM s a 0 1)
lemma mass_chain (s:Bool)(a h:ℝ):chain (massJet s a h):=mix_chain _ _ (innerM_chain s a 1 0) (innerM_chain s a 0 1)
lemma mass_bound (s:Bool){a h:ℝ}(ap:0≤a)(au:a≤106/100)(hp:0≤h)(hu:h≤6)(dd:1/2<Real.sin (a/2))(j:ℕ)(x:ℝ):
  ‖massJet s a h j x‖≤24*(15/2:ℝ)^j:=by
  have bp:‖basePref s‖≤1:=by cases s <;>norm_num[basePref,norm_div]
  let z:ℂ:=(h:ℂ)*basePref s/(Real.sin (a/2):ℂ)
  have b:‖z‖≤12:=by unfold z;rw[norm_div,norm_mul,Complex.norm_real,Complex.norm_real,Real.norm_eq_abs,Real.norm_eq_abs,abs_of_nonneg hp,abs_of_pos (by linarith : 0<Real.sin (a/2))];apply (div_le_iff₀ (by linarith)).mpr;nlinarith only[dd,hu,mul_le_mul_of_nonneg_left bp hp]
  have m:=mix_norm z (-z) (innerM s a 1 0) (innerM s a 0 1) j x
  rw[norm_neg] at m
  have u:=mul_le_mul b (innerM_bound s a 1 0 ap j x) (norm_nonneg _) (by norm_num:0≤(12:ℝ))
  have v:=mul_le_mul b (innerM_bound s a 0 1 ap j x) (norm_nonneg _) (by norm_num:0≤(12:ℝ))
  have pw:=pow_le_pow_left₀ (by positivity : 0≤2*π+a) (by linarith[pi_lt_d4] : 2*π+a≤15/2) j
  exact m.trans (by linarith only[u,v,pw])
def massSource (a h u:ℝ):ℂ:=(h:ℂ)*tauFun (u/a)*(Real.cos (u/2):ℂ)
theorem mass_ident (s:Bool){a:ℝ}(ap:0<a)(h x:ℝ):massJet s a h 0 x=component s (pairAt a x (massSource a h)):=by
  unfold massJet mixJ innerM;repeat rw[zero_prod]
  simp only[tau_zero,wave_zero];unfold pairAt twoInverse massSource
  have z:(a*x-a)/a=x-1:=by field_simp <;> ring
  have o:(a*x)/a=x:=by field_simp
  have d:1/2*(a*x-(a*x-a))=a/2:=by ring
  have u:a/2*(x-1)=(a*x-a)/2:=by ring
  have v:a/2*x=a*x/2:=by ring
  rw[z,o,d];cases s <;>simp only[trigFn,basePref,component,ite_true,ite_false,Bool.false_eq_true,sub_zero,u,v] <;>push_cast <;>ring_nf
theorem mass_decay (s:Bool){a h:ℝ}(ap:0≤a)(au:a≤106/100)(hp:0≤h)(hu:h≤6)(dd:1/2<Real.sin (a/2)){l:ℤ}(nz:l≠0):
   ‖combined l (pieces (massJet s a h) 0)‖≤24*shapeR (15/2)/(2*Real.pi*|(l:ℝ)|)^12:=
  general_decay (A:=24) (d:=15/2) (mass_chain s a h) (by norm_num) (by norm_num) (fun _ _ j=>mass_bound s ap au hp hu dd j _) nz
end
end SphericalDesigns.Construction.Latitude.Kernel
