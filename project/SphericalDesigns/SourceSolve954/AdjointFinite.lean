import SphericalDesigns.SourceSolve954.AdjointHankel
import SphericalDesigns.SourceSolve954.Adjoint
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Finset Real Full EndpointMatrix ContinuousLinearMap
noncomputable section
set_option maxHeartbeats 2200000
set_option maxRecDepth 32000
def rowCL(g:I250→ℝ):E 4→L[ℝ]ℝ:=∑i,g i • (ContinuousLinearMap.proj (Sum.inl i:Node))
lemma rowCL_eval(g:I250→ℝ)(x:E 4):rowCL g x=∑i,g i*x (.inl i):=by simp[rowCL,ContinuousLinearMap.sum_apply]
lemma rowCL_bound(g:I250→ℝ):‖rowCL g‖≤∑i,|g i|:=by
 apply ContinuousLinearMap.opNorm_le_bound _ (sum_nonneg (fun _ _=>abs_nonneg _));intro x
 rw[rowCL_eval,Real.norm_eq_abs,sum_mul]
 apply (abs_sum_le_sum_abs ..).trans;apply sum_le_sum;intro i _
 rw[abs_mul];apply mul_le_mul_of_nonneg_left _ (abs_nonneg _);exact norm_le_pi_norm x (.inl i)
lemma northProject(i:I250)(x:E 4):reference 4 x (.inl i)=∑j:I250,Tm i j*x (.inl j):=by
 simp[reference,op_eval,Full.liftM,Fintype.sum_sum_type,Matrix.fromBlocks]
theorem row_diff(g h:I250→ℝ):
 rowCL g-(rowCL h).comp (reference 4)=rowCL (fun i=>g i-∑j,h j*Tm j i):=by
 apply ContinuousLinearMap.ext;intro x
 simp only[ContinuousLinearMap.sub_apply,comp_apply,rowCL_eval,northProject]
 rw[show (∑i:I250,(g i-∑j,h j*Tm j i)*x (.inl i))=
  (∑i:I250,g i*x (.inl i))-(∑i:I250,∑j:I250,(h j*Tm j i)*x (.inl i)) by simp_rw[sub_mul,sum_mul,sum_sub_distrib]]
 congr 1
 simp_rw[mul_sum];rw[sum_comm]
 apply sum_congr rfl;intro i _;apply sum_congr rfl;intro j _;ring
def wr(a:AWitness)(i:I250):ℝ:=(a.w i:ℝ)/10^12
def sr(c:Bool)(d:ℕ)(μ:ℤ)(i:I250):ℝ:=(adjSeed c d μ i:ℝ)/(2^20*2^48)
theorem adj_unit(a:AWitness)(c:Bool)(d:ℕ)(μ:ℤ)(i:I250)(ok:∀b:Bool,a.check b):
 sr c d μ i-∑j,wr a j*Tm j i = -(adjResidual a μ c d i.val:ℝ)/(2^20*2^48*10^12):=by
 have h:=adj_residual_semantics a c d μ i (ok _)
 rw[←Fin.sum_univ_eq_sum_range (fun j=>cellT j i.val*a.w j) 250] at h
 rw[h];unfold sr wr Tm realM
 simp_rw[EqT]
 push_cast
 simp only[sc,Int.cast_pow,Int.cast_ofNat]
 simp_rw[show ∀u v:ℝ,u/10^12*(v/2^48)=v*u/(2^48*10^12) by intro u v;ring]
 rw[←sum_div];ring
lemma abs_digit_sum(a:AWitness)(μ:ℤ)(c:Bool)(d:ℕ):
 (adjResidualSum a μ c d:ℝ)=∑i:I250,|(adjResidual a μ c d i.val:ℝ)|:=by
 unfold adjResidualSum;rw[finite_sum];simp only[Nat.cast_sum,Int.cast_natAbs,Int.cast_abs]
lemma digit_row_sum(a:AWitness)(h:((List.range 250).map (fun j=>(a.w j).natAbs)).sum≤60*10^12):
 ‖rowCL (wr a)‖≤60:=by
 apply (rowCL_bound _).trans;unfold wr;simp_rw[abs_div,abs_of_pos (by norm_num:0<(10:ℝ)^12)]
 rw[←sum_div,div_le_iff₀ (by norm_num)];rw[finite_sum] at h
 have t:∑i:I250,((a.w i).natAbs:ℝ)≤60*(10:ℝ)^12:=by exact_mod_cast h
 simpa only[Int.cast_natAbs,Int.cast_abs] using t
theorem adjoint_discrete(a:AWitness)(μ:ℤ)(c:Bool)(d:ℕ)(ok:∀b:Bool,a.check b)
 (res:adjResidualSum a μ c d≤70*2^20*2^48):
 ‖rowCL (sr c d μ)-(rowCL (wr a)).comp (reference 4)‖≤7/10^11:=by
 rw[row_diff];apply (rowCL_bound _).trans
 simp_rw[adj_unit a c d μ _ ok,abs_div,abs_neg,abs_of_pos (by norm_num:0<(2:ℝ)^20*2^48*10^12)]
 rw[←sum_div,←abs_digit_sum,div_le_iff₀ (by norm_num)]
 have r: (adjResidualSum a μ c d:ℝ)≤70*2^20*2^48:=by exact_mod_cast res
 linarith only[r]
#print axioms adjoint_discrete
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
