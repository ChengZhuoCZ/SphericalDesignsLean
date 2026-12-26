import SphericalDesigns.PolarFFTStack
import SphericalDesigns.LatitudeDFTData
namespace SphericalDesigns.Construction.BoxFFT
open Real Complex Finset Latitude.Kernel
noncomputable section
set_option maxRecDepth 12288
set_option maxHeartbeats 1500000
lemma eval_scale_sample(f:ℝ→ℂ)(hf:Continuous f)(g:ℕ→ℂ)(c:ℂ)
 (hg:∀j<1024,g j=c*Operator.blendF f (centered j))(k:Fin 1024):
 (1024:ℂ)⁻¹*eval 10 g k.val=c*Operator.sample f hf 1024 (k:ℤ):=by
 let F:=fun j:ℕ=>Operator.period f hf ((j/1024:ℝ):AddCircle (1:ℝ))
 have h(j:ℕ)(hj:j<1024):g j=c*F j:=by
   rw[hg j hj];congr 1;dsimp[F];rw[←center_point,Operator.period_on hf (cent_rng hj)]
 have eq:Operator.sample f hf 1024 (k:ℤ)=(1024:ℂ)⁻¹*eval 10 F k.val:=by
   unfold Operator.sample eval;norm_num only[Nat.reducePow,Nat.cast_ofNat];congr 1
   apply Finset.sum_congr rfl;intro j _
   change F j*(root 1024 ^ (-(k.val:ℤ)))^j=F j*((root 1024)⁻¹^k.val)^j
   simp only[zpow_neg,zpow_natCast,inv_pow]
 rw[eq,mul_left_comm c]
 congr 1
 unfold eval
 rw[mul_sum];apply sum_congr rfl;intro j hj
 rw[h j (mem_range.mp hj),mul_assoc]
end
end SphericalDesigns.Construction.BoxFFT
