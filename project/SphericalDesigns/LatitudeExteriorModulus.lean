import SphericalDesigns.LatitudeExteriorContinuity
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Finset
noncomputable section
set_option maxHeartbeats 1800000
def cot2(a:ℝ):ℝ:=cos (a/2)/sin (a/2)
lemma cot2_bound {a:ℝ}(da:1/2<sin (a/2)):|cot2 a|≤2:=by
 unfold cot2;rw[abs_div,abs_of_pos (show 0<sin (a/2) by linarith),div_le_iff₀ (by linarith:0<sin (a/2))];linarith [abs_cos_le_one (a/2)]
lemma cot2_diff {a b:ℝ}(da:1/2<sin (a/2))(db:1/2<sin (b/2)):
 |cot2 a-cot2 b|≤2 * |a-b|:=by
 have za:sin (a/2)≠0:=by linarith
 have zb:sin (b/2)≠0:=by linarith
 have f:cot2 a-cot2 b=sin (b/2-a/2)/(sin (a/2)*sin (b/2)):=by
  unfold cot2;rw[sin_sub];field_simp <;> ring
 have zp:(1/2:ℝ)*(1/2)≤sin (a/2)*sin (b/2):=mul_le_mul da.le db.le (by norm_num) (by linarith)
 have positive:0<sin (a/2)*sin (b/2):=mul_pos (by linarith) (by linarith)
 rw[f,abs_div,abs_of_pos positive,div_le_iff₀ positive]
 have e:|b/2-a/2|=|a-b|/2:=by rw[show b/2-a/2=(b-a)/2 by ring,abs_div,abs_sub_comm b a,abs_of_pos (show (0:ℝ)<2 by norm_num)]
 have z:=mul_le_mul_of_nonneg_left zp (show 0≤2 * |a-b| by positivity)
 linarith only[e,abs_sin_le_abs (x:=b/2-a/2),z]
def u(r c:Bool):ℝ:=if r=c then 1 else if r then -2 else -(1/2)
def v(r c:Bool):ℝ:=if r=c then -1 else if r then -2 else -(1/2)
def w(r c:Bool):ℝ:=if r=c then 0 else if r then 4 else -1
def sumH (r c:Bool)(a:ℝ)(k:ℤ):ℝ:=u r c*H a k+v r c*H (-a) k+w r c*H 0 k
lemma split_H(r c:Bool)(a:ℝ)(k:ℤ):coefficient r c a k=cot2 a*sumH r c a k:=by
 cases r <;>cases c <;>simp only[coefficient,cot2,sumH,u,v,w,ite_true,ite_false,Bool.false_eq_true,Bool.true_eq_false] <;>ring
lemma wbound(r c:Bool):|u r c| + |v r c|≤4 ∧ |u r c| + |v r c| + |w r c|≤8:=by
 cases r <;>cases c <;>norm_num[u,v,w]
lemma sumH_size(r c:Bool)(j:ℕ){a:ℝ}(ba:|a|≤106/100):|sumH r c a (-(j:ℤ)-1)|≤8/(denMajor j):=by
 have z := H_size j 0 (by norm_num)
 have p := H_size j a ba;have q:=H_size j (-a) (by rwa[abs_neg])
 obtain ⟨_,ts⟩:=wbound r c;unfold sumH
 apply (abs_add_le ..).trans;rw[abs_mul]
 apply (add_le_add (abs_add_le ..) (mul_le_mul_of_nonneg_left z (abs_nonneg _))).trans
 rw[abs_mul,abs_mul]
 apply (add_le_add_right (add_le_add (mul_le_mul_of_nonneg_left p (abs_nonneg _)) (mul_le_mul_of_nonneg_left q (abs_nonneg _))) _).trans
 calc _ = (|u r c| + |v r c| + |w r c|)/(denMajor j):=by ring
      _ ≤ _:=div_le_div_of_nonneg_right ts (den_pos _).le
lemma sumH_lip(r c:Bool)(j:ℕ){a b:ℝ}(ba:|a|≤106/100)(bb:|b|≤106/100):
 |sumH r c a (-(j:ℤ)-1)-sumH r c b (-(j:ℤ)-1)|≤4*deltaMajor j * |a-b|:=by
 let k:= -(j:ℤ)-1
 have d:=H_diff j a b ba bb;have e:=H_diff j (-a) (-b) (by rwa[abs_neg]) (by rwa[abs_neg])
 rw[show -a - -b= -(a-b) by ring,abs_neg (a-b)] at e
 have z:sumH r c a k-sumH r c b k=u r c*(H a k-H b k)+v r c*(H (-a) k-H (-b) k):=by unfold sumH;ring
 change |sumH r c a k-sumH r c b k|≤_
 rw[z];apply (abs_add_le ..).trans;rw[abs_mul,abs_mul]
 apply (add_le_add (mul_le_mul_of_nonneg_left d (abs_nonneg _)) (mul_le_mul_of_nonneg_left e (abs_nonneg _))).trans
 calc _ = (|u r c| + |v r c|) * (deltaMajor j * |a-b|):=by ring
      _ ≤ 4*(deltaMajor j * |a-b|):=mul_le_mul_of_nonneg_right (wbound r c).1 (mul_nonneg (add_nonneg (div_nonneg dpos.le (den_pos _).le) (by positivity : 0≤1/(denMajor j)^2)) (abs_nonneg _))
      _ = _:=by ring
def extMajor(j:ℕ):ℝ:=8*deltaMajor j+16/(denMajor j)
theorem symbol_lip(r c:Bool)(j:ℕ){a b:ℝ}(ba:|a|≤106/100)(bb:|b|≤106/100)
 (da:1/2<sin (a/2))(db:1/2<sin (b/2)):
 |coefficient r c a (-(j:ℤ)-1)-coefficient r c b (-(j:ℤ)-1)|≤extMajor j * |a-b|:=by
 let k:= -(j:ℤ)-1
 rw[split_H,split_H]
 change |cot2 a*sumH r c a k-cot2 b*sumH r c b k|≤_
 rw[show cot2 a*sumH r c a k-cot2 b*sumH r c b k=
   (cot2 a-cot2 b)*sumH r c a k+cot2 b*(sumH r c a k-sumH r c b k) by ring]
 apply (abs_add_le ..).trans;rw[abs_mul,abs_mul]
 apply (add_le_add (mul_le_mul (cot2_diff da db) (sumH_size r c j ba) (abs_nonneg _) (by positivity))
    (mul_le_mul (cot2_bound db) (sumH_lip r c j ba bb) (abs_nonneg _) (by norm_num))).trans
 unfold extMajor;ring_nf; exact le_refl _
#print axioms symbol_lip
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
