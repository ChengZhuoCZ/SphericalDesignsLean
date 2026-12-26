import SphericalDesigns.Direct954.Parameters
import SphericalDesigns.Direct954.TightData
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
open Finset Real EndpointMatrix
noncomputable section
set_option maxHeartbeats 350000
set_option maxRecDepth 30000
def deltaQ(j:ℕ):ℚ:=let d:ℚ:=2+6*j;(1/20)/d+1/d^2
lemma deltaQR(j:ℕ):(deltaQ j:ℝ)=deltaMajor j:=by unfold deltaQ deltaMajor denMajor D;push_cast;rfl
lemma sum_delta:(∑j:Fin 250,deltaMajor (j.val%125))≤7/10:=by
 have q: (∑j:Fin 250,deltaQ (j.val%125))≤7/10:=by decide +kernel
 have p := (Rat.cast_le (K:=ℝ)).mpr q
 push_cast at p;simpa only[deltaQR] using p
lemma delta_decl(i j:ℕ)(h:i≤j):deltaMajor j≤deltaMajor i:=by
 have x:denMajor i≤denMajor j:=by unfold denMajor;gcongr
 exact add_le_add (div_le_div_of_nonneg_left dpos.le (den_pos i) x)
  (div_le_div_of_nonneg_left (by norm_num) (pow_pos (den_pos i) 2) (pow_le_pow_left₀ (den_pos i).le x 2))
lemma cot_big:1≤cot2 (Operator.realRatio 4):=by
 have z:=Operator.true_parameters (4:Fin 50)
 unfold cot2;apply (le_div_iff₀ (by linarith[z.2.2.1])).mpr
 rw[one_mul,←Real.cos_pi_div_two_sub]
 apply Real.cos_le_cos_of_nonneg_of_le_pi (by linarith[z.1,z.2.1,pi_gt_three]) (by linarith[z.1,z.2.1,pi_gt_three])
 linarith[z.1,z.2.1,pi_gt_three]
lemma better_term(r c:Bool)(j:ℕ)(a:ℝ)(ba:|a|≤106/100)(da:1/2<sin (a/2)):
 |coefficient r c a (-(j:ℤ)-1)-coefficient r c (Operator.realRatio 4) (-(j:ℤ)-1)|≤
  (2*|coefficient r c (Operator.realRatio 4) (-(j:ℤ)-1)|+8*deltaMajor j)*|a-Operator.realRatio 4|:=by
 let b:=Operator.realRatio 4
 let k:=-(j:ℤ)-1
 have par:=Operator.true_parameters (4:Fin 50)
 have bb:|b|≤106/100:=by rw[abs_of_pos par.1];exact par.2.1
 have sb:|sumH r c b k|≤|coefficient r c b k|:=by
  rw[split_H,abs_mul,abs_of_pos (lt_of_lt_of_le zero_lt_one cot_big)]
  exact le_mul_of_one_le_left (abs_nonneg _) cot_big
 change |coefficient r c a k-coefficient r c b k|≤_
 rw[split_H,split_H]
 rw[show cot2 a*sumH r c a k-cot2 b*sumH r c b k=
   (cot2 a-cot2 b)*sumH r c b k+cot2 a*(sumH r c a k-sumH r c b k) by ring]
 apply (abs_add_le ..).trans;rw[abs_mul,abs_mul]
 apply (add_le_add (mul_le_mul (cot2_diff da par.2.2.1) sb (abs_nonneg _) (by positivity))
    (mul_le_mul (cot2_bound da) (sumH_lip r c j ba bb) (abs_nonneg _) (by norm_num))).trans
 rw[split_H r c b k]; dsimp only[b]; apply le_of_eq;ring
lemma base_eq(r c:Bool)(k:ℤ):coefficient r c (Operator.realRatio 4) k=cm r c k:=by
 have z:=Operator.true_parameters (4:Fin 50);unfold cm
 rw[physical_scalar r c z.1 (by linarith [pi_gt_three,z.2.1]),Complex.ofReal_re]
theorem tight_lip(a:ℝ)(ba:|a|≤106/100)(da:1/2<sin (a/2)):‖op (nearbyT a)-op Ttrue‖≤12*|a-Operator.realRatio 4|:=by
 rw[←op_sub];apply from_rows _ (by positivity);intro i
 let e:=|a-Operator.realRatio 4|
 let wgt (j:I250):ℝ:=if d i j≤125 then cm (block i) (block j) (-(d i j:ℤ)) else 0
 calc
  ∑j:I250, |(nearbyT a-Ttrue) i j| ≤ ∑j:I250,(2*|wgt j|+8*deltaMajor (j.val%125))*e:=by
   apply sum_le_sum;intro j _
   simp only[Matrix.sub_apply,nearbyT,Ttrue,wgt,sub_sub_sub_cancel_left]
   by_cases h:d i j≤125
   · simp only[h,ite_true,←base_eq]
     rw[abs_sub_comm]
     have f:-(d i j:ℤ)= -((i.val%125+j.val%125:ℕ):ℤ)-1:=by unfold d;push_cast;ring
     rw[f]
     have del:deltaMajor (i.val%125+j.val%125)≤deltaMajor (j.val%125):=delta_decl _ _ (by omega)
     exact (better_term (block i) (block j) (i.val%125+j.val%125) a ba da).trans (mul_le_mul_of_nonneg_right
       (add_le_add_left (mul_le_mul_of_nonneg_left del (by norm_num:(0:ℝ)≤8)) _) (abs_nonneg _))
   · simp only[h,ite_false,sub_self,abs_zero,mul_zero,zero_add];exact mul_nonneg (mul_nonneg (by norm_num) (deltaPos _)) (abs_nonneg _)
  _ ≤ _:=by
   rw[←sum_mul,sum_add_distrib,←mul_sum,←mul_sum];apply mul_le_mul_of_nonneg_right _ (abs_nonneg _)
   have z:(∑ j,|wgt j|)≤16/5:=headRow i
   linarith only[z,sum_delta]
#print axioms tight_lip
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
