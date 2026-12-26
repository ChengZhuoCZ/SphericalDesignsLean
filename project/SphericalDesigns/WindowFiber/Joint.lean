import SphericalDesigns.WindowFiber.IdealWings
import SphericalDesigns.WindowFiber.Taylor
namespace SphericalDesigns.Wind
open Finset Real Complex
noncomputable section
set_option maxHeartbeats 1000000
abbrev JointVec(M:ℕ):=EuclideanSpace ℂ (Bool×Bool×ZMod M)
def mixer{M:ℕ}[NeZero M](A:Bool→Bool→SampleVec M):JointVec M:=
 WithLp.toLp 2 fun ⟨i,b,j⟩=>mix b (A i false j) (A i true j)
lemma mixer_square{M:ℕ}[NeZero M](A:Bool→Bool→SampleVec M):
 ‖mixer A‖^2=(∑i:Bool,(‖A i false‖^2+‖A i true‖^2)/2):=by
 rw[EuclideanSpace.norm_sq_eq,Fintype.sum_prod_type]
 apply sum_congr rfl;intro i _
 rw[Fintype.sum_prod_type,Fintype.sum_bool]
 change (∑j,‖mix true (A i false j) (A i true j)‖^2)+(∑j,‖mix false (A i false j) (A i true j)‖^2)=_
 rw[add_comm,←sum_add_distrib]
 simp_rw[mix_sq]
 rw[←sum_div,sum_add_distrib,EuclideanSpace.norm_sq_eq,EuclideanSpace.norm_sq_eq]
lemma mixer_cap{M:ℕ}[NeZero M](A:Bool→Bool→SampleVec M)(g:Bool→ℝ){d:ℝ}(pd:0≤d)(pg:∀i,0≤g i)(cap:∀i b,‖A i b‖≤d*g i):
 ‖mixer A‖≤d*Real.sqrt (∑i,g i^2):=by
 apply (sq_le_sq₀ (norm_nonneg _) (mul_nonneg pd (Real.sqrt_nonneg _))).mp
 rw[mixer_square,mul_pow,Real.sq_sqrt (sum_nonneg (by intros;positivity)),mul_sum]
 apply sum_le_sum;intro i _
 have k(b:Bool):‖A i b‖^2≤d^2*g i^2:=by rw[←mul_pow];exact (sq_le_sq₀ (norm_nonneg _) (mul_nonneg pd (pg _))).mpr (cap _ _)
 linarith only[k false,k true]
lemma mixer_sub{M:ℕ}[NeZero M](A B:Bool→Bool→SampleVec M):
 mixer (fun i b=>A i b-B i b)=mixer A-mixer B:=by ext ⟨i,b,j⟩;apply mix_sub
lemma mixer_add{M:ℕ}[NeZero M](A B:Bool→Bool→SampleVec M):
 mixer (fun i b=>A i b+B i b)=mixer A+mixer B:=by ext ⟨i,b,j⟩;apply mix_add
#print axioms mixer_cap
end
end SphericalDesigns.Wind
