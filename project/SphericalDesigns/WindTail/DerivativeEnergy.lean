import SphericalDesigns.WindTail.SpectralLap
import SphericalDesigns.WindTail.BochnerMode
namespace SphericalDesigns.Mask.Tail
open Real MeasureTheory Finset SphericalDesigns.Polar
open scoped Interval
noncomputable section
set_option maxHeartbeats 1400000
def modeSum(r k:ℕ)(a:Fin (k+1)→ℝ)(F:ℕ→ℕ→ℝ→ℝ)(t:ℝ):ℝ:=
 ∑i,(a i*gradNorm (r+2) i.val)*F r ((r+2)+i.val) t
lemma sum_der (r k:ℕ)(a:Fin (k+1)→ℝ)(t:ℝ):
 HasDerivAt (fun z=>(sin z)^2*modeSum r k a pg z) (sin t*modeSum r k a ph t) t ∧
 HasDerivAt (fun z=>(sin z)*modeSum r k a ph z) (modeSum r k a pw t) t:=by
 have D:=HasDerivAt.fun_sum (u:=univ) (fun (i:Fin (k+1)) _=> (pg_phys r ((r+2)+i.val) t).const_mul (a i*gradNorm (r+2) i))
 have V:=HasDerivAt.fun_sum (u:=univ) (fun (i:Fin (k+1)) _=> (ph_phys r (r+1+i.val) t).const_mul (a i*gradNorm (r+2) i))
 have I(i:Fin (k+1)):r+1+i.val+1=r+2+i.val:=by omega
 simp_rw[I] at V
 constructor
 · convert D using 1
   · funext z;unfold modeSum;rw[mul_sum];apply sum_congr rfl;intro;intro;ring
   · unfold modeSum;rw[mul_sum];apply sum_congr rfl;intro;intro;ring
 · convert V using 1
   funext z;unfold modeSum;rw[mul_sum];apply sum_congr rfl;intro;intro;ring
lemma finite_mode_cont(r k:ℕ)(a:Fin (k+1)→ℝ):
 Continuous (modeSum r k a pg) ∧ Continuous (modeSum r k a ph) ∧ Continuous (modeSum r k a pw):=by
 unfold modeSum; refine ⟨?_,?_,?_⟩ <;>apply continuous_finset_sum <;>intro i _ <;>simp only[pw,ph,pg,rawWave] <;>fun_prop
theorem true_bochner_band {r k L:ℕ}(top:r+2+k<L)(a:Fin (k+1)→ℝ):
 let G:=modeSum r k a pg;let H:=modeSum r k a ph;let W:=modeSum r k a pw
 (∫t in (0:ℝ)..π, sin t*((W t)^2+((r+2:ℝ)*(H t-cos t*G t))^2))≤(L:ℝ)^2*(2*∑i,(a i)^2):=by
 let G:=modeSum r k a pg;let H:=modeSum r k a ph;let W:=modeSum r k a pw
 have ⟨gc,hc,wc⟩:=finite_mode_cont r k a
 have b:=polar_bochner (m:=r+2) G H W gc hc wc (fun t _ _=>(sum_der r k a t).1) (fun t _ _=>(sum_der r k a t).2)
 have s(t):W t+cos t*H t-(r+2:ℝ)^2*G t= -lapSignal (r+2) k a t:=by
   simp only[W,H,G,modeSum,lapSignal,mul_sum,←sum_add_distrib,←sum_sub_distrib,←sum_neg_distrib]
   apply sum_congr rfl;intro i _
   simp only[pw,pg,ph,basis,←mul_assoc,pow_add];ring
 simp_rw[s,neg_sq,lap_squared (r+2) k a (by omega)] at b
 change (∫t in (0:ℝ)..π, sin t*((W t)^2+((r+2:ℝ)*(H t-cos t*G t))^2))≤_
 apply le_trans _ (le_trans (le_of_eq b) _)
 · apply intervalIntegral.integral_mono_on pi_pos.le
   · exact (by fun_prop :Continuous (fun t=>sin t*((W t)^2+((r+2:ℝ)*(H t-cos t*G t))^2))).intervalIntegrable _ _
   · exact (by fun_prop :Continuous (fun t=>sin t*((W t)^2+2*((r+2:ℝ)*(H t-cos t*G t))^2+(cos t*H t-(r+2:ℝ)^2*G t)^2+
           (sin t)^2*((H t)^2+((r+2:ℝ)*G t)^2)))).intervalIntegrable _ _
   · intro t ht
     apply mul_le_mul_of_nonneg_left _ (Real.sin_nonneg_of_nonneg_of_le_pi ht.1 ht.2)
     nlinarith only[sq_nonneg ((r+2:ℝ)*(H t-cos t*G t)),sq_nonneg (cos t*H t-(r+2:ℝ)^2*G t),
      mul_nonneg (sq_nonneg (sin t)) (add_nonneg (sq_nonneg (H t)) (sq_nonneg ((r+2:ℝ)*G t)))]
 · have bound(i:Fin (k+1)):spec (r+2+i.val)≤(L:ℝ)^2:=by
      have h:(r+2+i.val+1:ℕ)≤L:=by have := i.isLt;omega
      have j:((r+2+i.val:ℕ):ℝ)+1≤L:=by exact_mod_cast h
      have jj:((r+2+i.val:ℕ):ℝ)≤L:=by linarith only[j]
      exact (mul_le_mul jj j (by positivity) (by positivity)).trans_eq (sq (L:ℝ)).symm
   calc
    _≤2*∑i:Fin (k+1),(L:ℝ)^2*(a i)^2:=by
      apply mul_le_mul_of_nonneg_left _ (by norm_num)
      exact sum_le_sum fun i _=> (mul_le_mul_of_nonneg_left (bound i) (sq_nonneg (a i))).trans_eq (mul_comm ..)
    _=_:=by rw[←mul_sum];ring
#print axioms true_bochner_band
end
end SphericalDesigns.Mask.Tail
