import SphericalDesigns.PolarPairAnalytic
import SphericalDesigns.PolarGridBlend
namespace SphericalDesigns.Construction.PolarSinc
open Complex Real
open Latitude.Kernel.Characteristic.Wide.PolarGrid
open Latitude.Kernel.Characteristic.Wide
noncomputable section
set_option maxHeartbeats 1500000
theorem smooth_eq_physical (L a x:ℝ)(lo:950≤L)(ap:0<a)
 (hp:7/5≤π/(2*a))(hu:π/(2*a)≤149/100)
 (p:a*x+1/L≠0)(m:a*x-1/L≠0):
 smoothG L (π/(2*a)) a (x:ℂ)=gRaw L a x:=by
 let H:=π/(2*a);let e:=1/L
 have pl:0<L:=by linarith
 have pos:0<e:=one_div_pos.mpr pl
 have small:e≤1/950:=one_div_le_one_div_of_le (by norm_num) lo
 have hd:Real.cos (e/2)≠0:=(show 0<Real.cos (e/2) by linarith only[d0_real pos.le small]).ne'
 by_cases xo:x=0
 · subst x;unfold smoothG;simp only[ofReal_zero,mul_zero,(actual_physical_disk lo hp hu).2,gRaw,ite_true]
 · have ux:a*x≠0:=mul_ne_zero ap.ne' xo
   have qa:quotient H e (xStar L H e) ((a*x:ℝ):ℂ)=(rawD L H e (a*x)/(a*x):ℝ):=by
     rw[quotient_away (Complex.ofReal_ne_zero.mpr ux) (physical_zero lo hp hu),
      actual_decomp L H e (a*x) (by dsimp[H];positivity) pos.ne' hd p m,Complex.ofReal_div]
   have ph:Complex.exp (-3*I*(π:ℂ)*(x:ℂ)/2)=thetaPhase (-(3/2)*π*x):=by
     rw[show -3*I*(π:ℂ)*(x:ℂ)/2= ((-(3/2)*π*x:ℝ):ℂ)*I by push_cast;ring,Complex.exp_mul_I]
     unfold thetaPhase;push_cast;ring
   unfold smoothG gRaw;rw[if_neg xo,ph,←Complex.ofReal_mul]
   exact congrArg (fun w:ℂ=>I*thetaPhase (-(3/2)*π*x)*w) qa
def α954:ℝ:=1009/954
lemma alpha954params:0<α954 ∧ 7/5≤π/(2*α954) ∧ π/(2*α954)≤149/100 ∧ α954≤106/100 ∧ 1/2<Real.sin (α954/2):=by
 have h:=Latitude.Kernel.Operator.true_parameters (4:Fin 50)
 have ar:Latitude.Kernel.Operator.realRatio (4:Fin 50)=α954:=by norm_num[Latitude.Kernel.Operator.realRatio,Transition.Mass.period,Transition.Mass.frequency,α954]
 rw[ar] at h
 refine ⟨h.1,?_,?_,h.2.1,h.2.2.1⟩
 · rw[le_div_iff₀ (by norm_num[α954]:0<2*α954)];dsimp[α954];linarith only[Real.pi_gt_three]
 · rw[div_le_iff₀ (by norm_num[α954]:0<2*α954)];dsimp[α954];linarith only[Real.pi_lt_d2]
lemma safe_grid(j:ℤ):α954*((j:ℝ)/1024)+1/954≠0 ∧ α954*((j:ℝ)/1024)-1/954≠0:=by
 have neP:(1009:ℤ)*j+1024≠0:=by omega
 have neM:(1009:ℤ)*j-1024≠0:=by omega
 constructor
 · intro h;apply neP;exact_mod_cast (show (1009:ℝ)*j+1024=0 by unfold α954 at h;linear_combination 976896*h)
 · intro h;apply neM;exact_mod_cast (show (1009:ℝ)*j-1024=0 by unfold α954 at h;linear_combination 976896*h)
theorem actual_grid_eq(j:ℤ):smoothG 954 (π/(2*α954)) α954 ((j:ℂ)/1024)=gRaw 954 α954 ((j:ℝ)/1024):=by
 have s:=safe_grid j;have a:=alpha954params
 simpa only[Complex.ofReal_div,Complex.ofReal_intCast,Complex.ofReal_ofNat] using smooth_eq_physical 954 α954 ((j:ℝ)/1024) (by norm_num) a.1 a.2.1 a.2.2.1 s.1 s.2
#print axioms actual_grid_eq
end
end SphericalDesigns.Construction.PolarSinc
