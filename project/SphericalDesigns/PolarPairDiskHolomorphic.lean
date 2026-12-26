import SphericalDesigns.PolarPairAnalytic
import SphericalDesigns.PolarCauchy
namespace SphericalDesigns.Construction.PolarSinc
open Complex Real Metric Set
open Latitude.Kernel.Characteristic.Wide.PolarGrid
noncomputable section
set_option maxHeartbeats 1700000
theorem Gdiff {L H a:ℝ}(lo:950≤L)(hp:0≤H)(hu:H≤149/100){x:ℂ}(hx:‖(a:ℂ)*x‖<181/100):
 DifferentiableAt ℂ (smoothG L H a) x:=by
 have pl:0<L:=by linarith
 have q:=quotient_holo hp hu (one_div_nonneg.mpr pl.le) (one_div_le_one_div_of_le (by norm_num) lo) ((xStar L H (1/L):ℝ):ℂ)
 have v:=q.differentiableAt (isOpen_ball.mem_nhds (mem_ball_zero_iff.mpr hx))
 have u:=v.comp x (show DifferentiableAt ℂ (fun z:ℂ=>(a:ℂ)*z) x by fun_prop)
 exact (show DifferentiableAt ℂ (fun z:ℂ=>I*Complex.exp (-3*I*(π:ℂ)*z/2)) x by fun_prop).mul u
lemma mdiff(s:Bool)(a:ℝ)(z:ℂ):DifferentiableAt ℂ (merPart s a) z:=by cases s <;>unfold merPart <;>simp only[Bool.false_eq_true,if_false,if_true] <;> fun_prop
theorem local_pair_diff(s:Bool){L H a:ℝ}(lo:950≤L)(hp:0≤H)(hu:H≤149/100){z:ℂ}
 (p:‖(a:ℂ)*z‖<181/100)(m:‖(a:ℂ)*(z-1)‖<181/100):
 DifferentiableAt ℂ (pairG s L H a) z:=by
 have hm:DifferentiableAt ℂ (fun x:ℂ=>x-1) z:=by fun_prop
 exact (((mdiff s a z).mul ((Gdiff lo hp hu m).comp z hm)).sub (((mdiff s a (z-1)).comp z hm).mul (Gdiff lo hp hu p))).const_mul _
theorem cauchy_pair (s:Bool){L H a:ℝ}(lo:950≤L)(hp:7/5≤H)(hu:H≤149/100)
 (ap:0≤a)(au:a≤106/100)(sa:1/2<Real.sin (a/2)){t:ℝ}(tl: -(1/20)≤t)(tu:t≤21/20)(n:ℕ):
 ‖iteratedDeriv n (pairG s L H a) (t:ℂ)‖≤(n.factorial:ℝ)*4536*2^n:=by
 apply cauchy_half_bound
 · intro x hx;have h:=mem_closedBall_iff_norm.mp hx
   have p:=complex_arg (s:=t) (abs_le.mpr ⟨by linarith,tu⟩) h
   have m:=complex_arg (s:=t-1) (abs_le.mpr ⟨by linarith,by linarith⟩) (x:=x-1)
     (by push_cast;rw[show x-1-((t:ℂ)-1)=x-t by ring];exact h)
   have a1(y:ℂ)(hy:‖y‖≤31/20):‖(a:ℂ)*y‖<181/100:=by
     rw[norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg ap]
     exact (mul_le_mul au hy (norm_nonneg _) (by norm_num)).trans_lt (by norm_num)
   exact (local_pair_diff s lo (by linarith) hu (a1 _ p.1) (a1 _ m.1)).differentiableWithinAt
 · intro x hx;exact true_pair_disk lo hp hu ap au sa s tl tu (mem_closedBall_iff_norm.mp hx)
#print axioms cauchy_pair
end
end SphericalDesigns.Construction.PolarSinc
