import SphericalDesigns.Direct954.Matrix
import SphericalDesigns.LatitudeExteriorModulus
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
open Finset Real EndpointMatrix
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 20000
def extQ(j:ℕ):ℚ:=let d:ℚ:=2+6*j;8*((1/20)/d+1/d^2)+16/d
lemma extQR(j:ℕ):(extQ j:ℝ)=extMajor j:=by unfold extQ extMajor deltaMajor denMajor D;push_cast;rfl
theorem major_sum: (∑j:Fin 250,extMajor (j.val%125))≤48:=by
 have q: (∑j:Fin 250,extQ (j.val%125))≤48:=by decide +kernel
 have h:((∑j:Fin 250,extQ (j.val%125)):ℝ)≤48:=by exact_mod_cast q
 simpa only[Rat.cast_sum,extQR] using h
lemma deltaPos(j:ℕ):0≤deltaMajor j:=add_nonneg (div_nonneg dpos.le (den_pos _).le) (by positivity)
lemma majorPos(j:ℕ):0≤extMajor j:=by unfold extMajor;exact add_nonneg (mul_nonneg (by norm_num) (deltaPos _)) (div_nonneg (by norm_num) (den_pos _).le)
lemma decl (i j:ℕ)(ij:i≤j):extMajor j≤extMajor i:=by
 have x:denMajor i≤denMajor j:=by unfold denMajor;gcongr
 have a:=div_le_div_of_nonneg_left dpos.le (den_pos i) x
 have b:=div_le_div_of_nonneg_left (show (0:ℝ)≤1 by norm_num) (pow_pos (den_pos i) 2) (pow_le_pow_left₀ (den_pos i).le x 2)
 have c:=div_le_div_of_nonneg_left (show (0:ℝ)≤16 by norm_num) (den_pos i) x
 unfold extMajor deltaMajor;linarith
def nearbyT(a:ℝ):Matrix I250 I250 ℝ:=fun i j=>(diag i j:ℝ)-
 (if d i j≤125 then coefficient (block i) (block j) a (-(d i j:ℤ)) else 0)
lemma at954:nearbyT (Operator.realRatio 4)=Ttrue:=by
 ext i j;unfold nearbyT Ttrue cm
 have z:=Operator.true_parameters (4:Fin 50)
 rw[physical_scalar _ _ z.1 (by linarith [Real.pi_gt_three,z.2.1])];rfl
theorem parameter_matrix_lip(a b:ℝ)(ba:|a|≤106/100)(bb:|b|≤106/100)
 (da:1/2<sin (a/2))(db:1/2<sin (b/2)):
 ‖op (nearbyT a)-op (nearbyT b)‖≤48 * |a-b|:=by
 rw[←op_sub];apply from_rows _ (by positivity);intro i
 calc
  ∑j:Fin 250,|((nearbyT a)-(nearbyT b)) i j| ≤ ∑j:Fin 250,extMajor (j.val%125) * |a-b|:=by
   apply sum_le_sum;intro j _
   simp only[Matrix.sub_apply,nearbyT,sub_sub_sub_cancel_left]
   by_cases e:d i j≤125
   · simp only[if_pos e]
     have dform:-(d i j:ℤ)= -((i.val%125+j.val%125:ℕ):ℤ)-1:=by unfold d;push_cast;ring
     rw[dform,abs_sub_comm]
     exact (symbol_lip _ _ (i.val%125+j.val%125) ba bb da db).trans
       (mul_le_mul_of_nonneg_right (decl _ _ (by omega)) (abs_nonneg _))
   · simp only[if_neg e,sub_self,abs_zero];exact mul_nonneg (majorPos _) (abs_nonneg _)
  _ ≤ _:=by rw[←sum_mul];exact mul_le_mul_of_nonneg_right major_sum (abs_nonneg _)
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
