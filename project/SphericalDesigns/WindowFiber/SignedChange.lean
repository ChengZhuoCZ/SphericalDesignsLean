import SphericalDesigns.WindowFiber.Cost
import Mathlib.Analysis.InnerProductSpace.PiL2
namespace SphericalDesigns.Wind
open Finset Real
open scoped RealInnerProductSpace
noncomputable section
set_option maxHeartbeats 880000
/-- Unconditional perturbation estimate including negative diagonal weights.
X is the unmoved vector, Y its actual increment, T its first Taylor term. -/
theorem signed_change {J:Type*}[Fintype J](w:J→ℝ){W:ℝ}(hW:0≤W)(hw:∀j,|w j|≤W)
 (X Y T:EuclideanSpace ℂ J):
 (∑j,w j*(‖X j‖^2+2*(inner ℝ (X j) (T j))))-2*W*‖X‖*‖Y-T‖-W*‖Y‖^2
 ≤∑j,w j*‖X j+Y j‖^2:=by
 have point(j:J): w j*(‖X j‖^2+2*(inner ℝ (X j) (T j)))-2*W*(‖X j‖*‖(Y-T) j‖)-W*‖Y j‖^2≤w j*‖X j+Y j‖^2:=by
   have b:|w j*(inner ℝ (X j) (Y j-T j))|≤W*(‖X j‖*‖Y j-T j‖):=by
     rw[abs_mul];exact mul_le_mul (hw j) (abs_real_inner_le_norm _ _) (abs_nonneg _) hW
   have lo: -W≤w j:=(abs_le.mp (hw j)).1
   have k:=mul_le_mul_of_nonneg_right lo (sq_nonneg ‖Y j‖)
   rw[norm_add_sq_real,PiLp.sub_apply]
   rw[inner_sub_right] at b
   have u:=(abs_le.mp b).1
   linarith only[u,k]
 have all:=sum_le_sum (s:=univ) (fun j _=>point j)
 simp only[sum_sub_distrib,←mul_sum] at all
 have cs:=Real.sum_mul_le_sqrt_mul_sqrt univ (fun j=>‖X j‖) (fun j=>‖(Y-T) j‖)
 rw[←EuclideanSpace.norm_sq_eq X,←EuclideanSpace.norm_sq_eq (Y-T),Real.sqrt_sq (norm_nonneg _),Real.sqrt_sq (norm_nonneg _)] at cs
 rw[←EuclideanSpace.norm_sq_eq Y] at all
 have e:=mul_le_mul_of_nonneg_left cs (mul_nonneg (by norm_num: (0:ℝ)≤2) hW)
 linarith only[all,e]
lemma linear_discount (i:Bool)(c d cp dp:ℂ)(z s:ℝ)(hz:|z|≤Z)(hs:|s|≤S):
 realCoeff i false false*‖c‖^2+realCoeff i true false*‖d‖^2+realCoeff i false true*‖cp‖^2+realCoeff i true true*‖dp‖^2≤
 γ i*(‖c‖^2+2*(inner ℝ (c) (z • cp+s • dp)))-η i*(‖d‖^2+2*(inner ℝ (d) (z • dp+s • cp))):=by
 have bound(a b:ℂ)(w W:ℝ)(p:|w|≤W):|(inner ℝ (a) (w • b))|≤W*(‖a‖*‖b‖):=by
   rw[real_inner_smul_right,abs_mul];exact mul_le_mul p (abs_real_inner_le_norm _ _) (abs_nonneg _) ((abs_nonneg _).trans p)
 have b1:=(abs_le.mp (bound c cp z Z hz)).1
 have b2:=(abs_le.mp (bound c dp s S hs)).1
 have b3:=(abs_le.mp (bound d dp z Z hz)).2
 have b4:=(abs_le.mp (bound d cp s S hs)).2
 have g:0≤γ i:=by cases i <;>norm_num[γ]
 have e:0≤η i:=by cases i <;>norm_num[η]
 have a1:=mul_le_mul_of_nonneg_left b1 g
 have a2:=mul_le_mul_of_nonneg_left b2 g
 have a3:=mul_le_mul_of_nonneg_left b3 e
 have a4:=mul_le_mul_of_nonneg_left b4 e
 rw[inner_add_right,inner_add_right]
 linarith only[a1,a2,a3,a4,dealt i _ _ _ _ (norm_nonneg c) (norm_nonneg d) (norm_nonneg cp) (norm_nonneg dp)]
#print axioms signed_change
#print axioms linear_discount
end
end SphericalDesigns.Wind
