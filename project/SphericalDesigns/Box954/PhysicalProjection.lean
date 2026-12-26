import SphericalDesigns.Box954.ProjectionSplit
import SphericalDesigns.Box954.Dual.Action
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Real Complex Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 1100000
set_option maxRecDepth 65536
def linNoise (r:ℕ):ℝ:=
 ((1+|(muQ r:ℝ)|)*42/10^8+(wnum[r]!:ℝ)/10^12*(421/10^9)+7/10^11)*(295/100)*(ext:ℝ)
lemma real_cutoff(c:Bool)(d:ℤ)(u:Node→ℝ):
 |(body c d u).re-(wholeBody c d u).re|≤42/10^8*‖u‖:=by
 have a:=all_body_error c d u u (e:=0) (p:=‖u‖) (by simp) le_rfl
 have b:=(Complex.abs_re_le_norm (body c d u-wholeBody c d u)).trans a
 simpa only[Complex.sub_re,add_zero,mul_zero,show (10:ℝ)^8=100000000 by norm_num] using b
lemma truncate_signed (r:Fin 116)(u:Node→ℝ):
 |((body (decide (r.val<58)) (rowD r.val:ℤ) u).re-
   (muQ r.val:ℝ)*(body false 0 u).re)-nearFull r u|≤
 (1+|(muQ r.val:ℝ)|)*(42/10^8)*‖u‖:=by
 let c:=decide (r.val<58);let d:ℤ:=rowD r.val
 let μ:ℝ:=muQ r.val
 let v:=fun (c:Bool)(d:ℤ)=>(body c d u).re-(wholeBody c d u).re
 rw[←whole_formula]
 change |((body c d u).re-μ*(body false 0 u).re)-
   ((wholeBody c d u).re-μ*(wholeBody false 0 u).re)|≤_
 rw[show ((body c d u).re-μ*(body false 0 u).re)-
   ((wholeBody c d u).re-μ*(wholeBody false 0 u).re)=v c d-μ*v false 0 by dsimp[v];ring]
 apply (abs_sub ..).trans;rw[abs_mul]
 have a:=real_cutoff c d u
 have b:=mul_le_mul_of_nonneg_left (real_cutoff false 0 u) (abs_nonneg μ)
 change |v c d|≤_ at a
 change |μ| * |v false 0|≤_ at b
 change _≤(1+|μ|)*(42/10^8)*‖u‖;linarith only[a,b]
/-- Projection of the true infinite convolution, not its truncation, onto a
numeric adjoint witness at a genuine end of a single unreflected exterior solve. -/
theorem true_physical_projection(r:Fin 116)(a:FastDual.RawRow)(good:FastDual.Numeric r.val a)
 {z side}(guard:NearPartial.guardedWith r.val z side=true)
 (u x:Node→ℝ)(sol:trueOperator 4 u=x)(smallU:‖u‖≤(295/100)*(ext:ℝ))(smallX:‖x‖≤(ext:ℝ)):
 |((body (decide (r.val<58)) (rowD r.val:ℤ) u).re-(muQ r.val:ℝ)*(body false 0 u).re)-
 rowCL (wr (FastDual.witness a.x a.y a.n a.s)) x|≤linNoise r.val+1/10^5:=by
 let W:=FastDual.witness a.x a.y a.n a.s
 let μ:ℝ:=muQ r.val
 let V:ℝ:=(body (decide (r.val<58)) (rowD r.val:ℤ) u).re-μ*(body false 0 u).re
 let B:=rowCL (sr (decide (r.val<58)) (rowD r.val) muls[r.val]!) u
 let L:=rowCL (wr W) x
 have k:=truncate_signed r u
 have e:nearFull r u=B+middleAction r u:=projected_middle ..
 have b:=all_middle_ignored_cost r u guard smallU
 have h:=FastDual.on_same_solution r a good sol
 change |B-L|≤_ at h
 change |V-nearFull r u|≤_ at k
 have posw:(0:ℝ)≤(wnum[r.val]!:ℝ):=by exact_mod_cast good.2.2.1.2
 have h1:=mul_le_mul_of_nonneg_left smallU (by positivity : 0≤(1+|μ|)*(42/10^8:ℝ))
 have h2:=mul_le_mul_of_nonneg_left smallX
  (by positivity : 0≤(7/10^11+(wnum[r.val]!:ℝ)/10^12*(421/10^9))*(295/100))
 change |V-L|≤_;rw[show V-L=(V-nearFull r u)+(B-L)+middleAction r u by rw[e];ring]
 apply (abs_add_le ..).trans;apply (add_le_add_right (abs_add_le ..) _).trans
 unfold linNoise;change _≤((1+|μ|)*42/10^8+(wnum[r.val]!:ℝ)/10^12*(421/10^9)+7/10^11)*(295/100)*(ext:ℝ)+1/10^5
 linarith only[k,h,b,h1,h2]
#print axioms true_physical_projection
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
