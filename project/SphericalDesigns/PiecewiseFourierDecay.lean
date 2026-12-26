import SphericalDesigns.BetaNormCertificates
import SphericalDesigns.FourierTails
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
namespace SphericalDesigns.Construction.Latitude.Kernel
open Real MeasureTheory Set Complex
noncomputable section
set_option maxHeartbeats 900000
def freq (l:ℤ):ℂ:=(l:ℂ)*(2*(Real.pi:ℂ)*Complex.I)
def phase (l:ℤ)(x:ℝ):ℂ:=Complex.exp (freq l*(x:ℂ))
def coef (l:ℤ)(a b:ℝ)(F:ℝ→ℂ):ℂ:=∫x in a..b,F x*phase l x
lemma phase_diff (l:ℤ)(x:ℝ):HasDerivAt (phase l) (freq l*phase l x) x:=by
  unfold phase;simpa [mul_comm] using (((hasDerivAt_id x).ofReal_comp.const_mul (freq l)).cexp)
@[fun_prop] lemma phase_cont (l:ℤ):Continuous (phase l):=Differentiable.continuous (f:=phase l) (fun x=>(phase_diff l x).differentiableAt)
lemma phase_period (l:ℤ)(x:ℝ):phase l (x+1)=phase l x:=by
  unfold phase;push_cast;rw[mul_add,mul_one,Complex.exp_add,show Complex.exp (freq l)=1 from Complex.exp_int_mul_two_pi_mul_I l,mul_one]
lemma phase_norm (l:ℤ)(x:ℝ):‖phase l x‖=1:=by
  unfold phase freq;convert Complex.norm_exp_ofReal_mul_I ((l:ℝ)*(2*Real.pi)*x) using 1 <;>push_cast <;>ring_nf
lemma freq_norm (l:ℤ):‖freq l‖=2*Real.pi*|(l:ℝ)|:=by
  unfold freq;rw[norm_mul,norm_mul,norm_mul]
  simp[Complex.norm_real,Real.norm_eq_abs,abs_of_pos Real.pi_pos];ring

theorem segment {l:ℤ}{a b:ℝ}(ab:a≤b){F D:ℝ→ℂ}(fc:Continuous F)(dc:Continuous D)
    (d:∀x∈Set.Ioo a b,HasDerivAt F (D x) x):
    coef l a b D + freq l*coef l a b F= F b*phase l b-F a*phase l a:=by
  have g:=intervalIntegral.integral_deriv_mul_eq_sub_of_hasDerivAt (a:=a) (b:=b)
    fc.continuousOn (phase_cont l).continuousOn
    (fun x hx=>d x (by simpa[min_eq_left ab,max_eq_right ab] using hx))
    (fun x _=>phase_diff l x) (dc.intervalIntegrable ..) ((continuous_const.mul (phase_cont l)).intervalIntegrable ..)
  rw[intervalIntegral.integral_add ((dc.mul (phase_cont l)).intervalIntegrable ..)
     ((fc.mul (continuous_const.mul (phase_cont l))).intervalIntegrable ..)] at g
  have eq:(fun x=>F x*(freq l*phase l x))=(fun x=>freq l*(F x*phase l x)):=by ext x;ring
  rw[eq,intervalIntegral.integral_const_mul] at g
  exact g

def combined (l:ℤ)(F:Fin 3→ℝ→ℂ):ℂ:=
    coef l (-(1/2)) (-(1/20)) (F 0)+coef l (-(1/20)) (1/20) (F 1)+coef l (1/20) (1/2) (F 2)
def knots (i:Fin 3):ℝ × ℝ:= ![( -(1/2:ℝ), -(1/20:ℝ)),(-(1/20:ℝ),1/20),(1/20,1/2)] i
def glue (F:Fin 3→ℝ→ℂ):Prop:=
    F 0 (-(1/20))=F 1 (-(1/20)) ∧ F 1 (1/20)=F 2 (1/20) ∧ F 0 (-(1/2))=F 2 (1/2)
theorem by_parts {l:ℤ}{F D:Fin 3→ℝ→ℂ}(fc:∀i,Continuous (F i))(dc:∀i,Continuous (D i))
   (d:∀i x,x∈Set.Ioo (knots i).1 (knots i).2→HasDerivAt (F i) (D i x) x)(g:glue F):
    combined l D= -(freq l)*combined l F:=by
  have a:=segment (l:=l) (a:=-(1/2)) (b:=-(1/20)) (by norm_num) (fc 0) (dc 0) (d 0)
  have b:=segment (l:=l) (a:=-(1/20)) (b:=1/20) (by norm_num) (fc 1) (dc 1) (d 1)
  have c:=segment (l:=l) (a:=1/20) (b:=1/2) (by norm_num) (fc 2) (dc 2) (d 2)
  have p:phase l (1/2)=phase l (-(1/2)):=by rw[←phase_period l (-(1/2))];norm_num
  rcases g with ⟨g0,g1,ge⟩;rw[g0] at a;rw[g1] at b;rw[←ge,p] at c
  unfold combined;linear_combination a+b+c

/-- Twelve integrations by parts, with periodicity at the endpoints and the
joints only through the eleventh derivative. No nonexistent global C¹²
hypothesis is required. -/
theorem integration_decay (J:ℕ)(l:ℤ)(f:ℕ→Fin 3→ℝ→ℂ)
   (fc:∀j≤J,∀i,Continuous (f j i))
   (diff:∀j<J,∀i x,x∈Set.Ioo (knots i).1 (knots i).2→HasDerivAt (f j i) (f (j+1) i x) x)
   (matchj:∀j<J,glue (f j)):
    (2*Real.pi*|(l:ℝ)|)^J*‖combined l (f 0)‖=‖combined l (f J)‖:=by
  have recu (n:ℕ)(hn:n≤J):combined l (f n)=(-(freq l))^n*combined l (f 0):=by
    induction n with
    | zero=>simp
    | succ k ih=>rw[by_parts (fc k (by omega)) (fc (k+1) hn) (diff k (by omega)) (matchj k (by omega)),ih (by omega),pow_succ];ring
  rw[recu J le_rfl,norm_mul,norm_pow,norm_neg,freq_norm]

lemma segment_norm (l:ℤ){a b:ℝ}(ab:a≤b)(F:ℝ→ℂ)(fc:Continuous F):
    ‖coef l a b F‖≤∫x in a..b,‖F x‖:=by
  unfold coef;apply intervalIntegral.norm_integral_le_of_norm_le ab _ (fc.norm.intervalIntegrable ..)
  exact Filter.Eventually.of_forall (fun x _=>by rw[norm_mul,phase_norm,mul_one])

def totalL1 (f:Fin 3→ℝ→ℂ):ℝ:=
    (∫x in (-(1/2):ℝ)..(-(1/20)),‖f 0 x‖)+(∫x in (-(1/20):ℝ)..1/20,‖f 1 x‖)
     +(∫x in (1/20:ℝ)..1/2,‖f 2 x‖)
theorem full_bound (J:ℕ){l:ℤ}(nz:l≠0)(f:ℕ→Fin 3→ℝ→ℂ)
   (fc:∀j≤J,∀i,Continuous (f j i))
   (diff:∀j<J,∀i x,x∈Set.Ioo (knots i).1 (knots i).2→HasDerivAt (f j i) (f (j+1) i x) x)
   (matchj:∀j<J,glue (f j)):
    ‖combined l (f 0)‖≤totalL1 (f J)/(2*Real.pi*|(l:ℝ)|)^J:=by
  have hp:0 < |(l:ℝ)|:=abs_pos.mpr (by exact_mod_cast nz)
  apply (le_div_iff₀ (by positivity)).mpr;rw[mul_comm,integration_decay J l f fc diff matchj]
  unfold combined totalL1;apply (norm_add_le ..).trans
  apply add_le_add _ (segment_norm l (by norm_num) _ (fc J le_rfl 2))
  exact (norm_add_le ..).trans (add_le_add (segment_norm l (by norm_num) _ (fc J le_rfl 0)) (segment_norm l (by norm_num) _ (fc J le_rfl 1)))
end
end SphericalDesigns.Construction.Latitude.Kernel
