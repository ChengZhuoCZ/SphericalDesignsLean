import SphericalDesigns.SourceSolve954.PhysicalAnchors
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Finset Real Complex Full
noncomputable section
set_option maxHeartbeats 950000
set_option maxRecDepth 20000
def viewed(s:Bool)(u:Node→ℝ):Node→ℝ:=if s then mirror u else u
def direction(s c:Bool):ℝ:=if s then poleSign c else 1
def realSlot(s:Bool)(j:ℤ):ℤ:=if s then 503-j else j
lemma signed_unit(i:Node):|orient i|=1:=by
 unfold orient;rw[abs_mul,abs_mul,abs_sgn,abs_sgn,one_mul,one_mul]
 cases h:sector i <;>simp[poleSign]
lemma mirror_twice(u:Node→ℝ):mirror (mirror u)=u:=by
 funext i;unfold mirror;rw[other_id,orient_other,←mul_assoc,os,one_mul]
lemma viewed_same_norm(s:Bool)(u:Node→ℝ):‖viewed s u‖=‖u‖:=by
 have h(x:Node→ℝ):‖mirror x‖≤‖x‖:=by
   apply (pi_norm_le_iff_of_nonneg (norm_nonneg _)).2;intro i
   change |orient i*x (other i)|≤_
   rw[abs_mul,signed_unit,one_mul];exact norm_le_pi_norm x _
 cases s
 · rfl
 · change ‖mirror u‖=_
   exact le_antisymm (h u) (by simpa only[mirror_twice] using h (mirror u))
lemma viewed_operator(s:Bool)(u x:Node→ℝ)(eq:trueOperator 4 u=x):
 trueOperator 4 (viewed s u)=viewed s x:=by
 cases s <;>simp only[viewed,Bool.false_eq_true,↓reduceIte,operator_commutes,eq]
lemma physical_side(s c:Bool)(d:ℤ)(u:Node→ℝ):
 (body c d (viewed s u)).re=direction s c*(body c (realSlot s d) u).re:=by
 cases s
 · simp[viewed,direction,realSlot]
 · change (body c d (mirror u)).re=poleSign c*(body c (503-d) u).re
   have H:=flip_body c (503-d) u;rw[show 503-(503-d)=d by ring] at H
   rw[H,Complex.mul_re];simp
lemma north_reflected_bin(i:I250):1009∣(realSlot true (-1-(i.val%125:ℕ)))-negbin (other (.inl i)):=by
 have h:=negbin_partner (.inl i:Node)
 rw[north_neg] at h
 simpa only[realSlot,↓reduceIte,sub_eq_add_neg,add_comm,add_left_comm,add_assoc] using h
#print axioms viewed_same_norm
#print axioms physical_side
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
