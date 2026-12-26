import SphericalDesigns.Box954.StrongCone
import SphericalDesigns.DiagonalBand
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
noncomputable section
def signedDisplacement(q:chartCell)(j:Fin 504)(b:Bool):ℝ:=chartSign j
 (siteZ j (q.val true j)+(if b then physicalSpread j (q.val true j) (q.val false j) else -physicalSpread j (q.val true j) (q.val false j)))
lemma displacement_budget(q:chartCell)(j:Fin 504)(b:Bool):
 |signedDisplacement q j b|≤(Transition.Geom.Raw.threshold (distIx j).val:ℝ):=by
 rw[signedDisplacement,chartSign_abs]
 have h:=(offsets_in_band j (in_physical q.property j) (spread_shape j (in_physical q.property j))).le
 cases b <;>simp only[Bool.false_eq_true,if_false,if_true]
 · exact (abs_add_le ..).trans (by simpa only[abs_neg] using h)
 · exact (abs_add_le ..).trans h
lemma displacement_band(q:chartCell)(j:Fin 504)(b:Bool):
 |signedDisplacement q j b|≤9/10:=by
 have h:=displacement_budget q j b
 have a:=(Rat.cast_le (K:=ℝ)).2 (actual_threshold j)
 split_ifs at a <;>norm_num at a ⊢ <;>linarith
lemma source_angles_positive(q:chartCell)(j:Fin 504)(b:Bool):0<siteAngle q j b ∧ siteAngle q j b<π:=by
 have h:=true_clear j (displacement_budget q j b)
 change 0<phi j (signedDisplacement q j b) ∧ phi j (signedDisplacement q j b)<π
 constructor <;>linarith[h.1,h.2]
theorem within_pair(q:chartCell)(j:Fin 504):|siteAngle q j true-siteAngle q j false|≤(18/10)/954:=by
 change |phi j (signedDisplacement q j true)-phi j (signedDisplacement q j false)|≤_
 have h:=abs_sub (signedDisplacement q j true) (signedDisplacement q j false)
 have e:phi j (signedDisplacement q j true)-phi j (signedDisplacement q j false)=(signedDisplacement q j true-signedDisplacement q j false)/954:=by unfold phi;ring
 rw[e,abs_div,abs_of_pos (by norm_num:0<(954:ℝ))]
 exact div_le_div_of_nonneg_right (by linarith only [h,displacement_band q j true,displacement_band q j false]) (by norm_num)
theorem four_center(q:chartCell)(j:Fin 504)(lo:250≤j.val)(hi:j.val≤253)(b:Bool):
 94/100≤(sin (siteAngle q j b))^952 ∧ 9/10≤sin (siteAngle q j b):=by
 let c := siteAngle q j b
 have jo:(250:ℝ)≤(j.val:ℝ):=by exact_mod_cast lo
 have ji:(j.val:ℝ)≤253:=by exact_mod_cast hi
 have hbase:|((j.val:ℝ)*2+3/2-1009/2)*π|≤3*π:=by
  rw[abs_mul,abs_of_pos pi_pos];apply mul_le_mul_of_nonneg_right _ pi_pos.le;exact abs_le.mpr ⟨by linarith,by linarith⟩
 have ea:c-π/2=((j.val:ℝ)*2+3/2-1009/2)*π/1009+signedDisplacement q j b/954:=by
  change phi j (signedDisplacement q j b)-π/2=_;unfold phi;ring
 have ha:|c-π/2|≤11/1000:=by
  rw[ea];apply (abs_add_le ..).trans
  rw[abs_div,abs_div,abs_of_pos (by norm_num:0<(1009:ℝ)),abs_of_pos (by norm_num:0<(954:ℝ))]
  linarith only[hbase,displacement_band q j b,Real.pi_lt_d2]
 have hh:sin c=cos (c-π/2):=by rw[Real.cos_sub,Real.cos_pi_div_two,Real.sin_pi_div_two];ring
 have hsq: (c-π/2)^2 ≤ (11/1000:ℝ)^2 :=by
  have p:=(sq_le_sq₀ (abs_nonneg _) (by norm_num)).mpr ha;simpa only[sq_abs] using p
 have sc : 1-(11/1000:ℝ)^2/2≤sin c:=by rw[hh];linarith only[one_sub_sq_div_two_le_cos (x:=c-π/2),hsq]
 have law:=one_add_mul_le_pow (a:= -(11/1000:ℝ)^2/2) (by norm_num) 952
 have lower := pow_le_pow_left₀ (by norm_num:0≤1-(11/1000:ℝ)^2/2) sc 952
 constructor
 · apply le_trans _ lower
   rw[show (1-(11/1000:ℝ)^2/2)=(1+ -(11/1000:ℝ)^2/2) by ring]
   exact (show (94/100:ℝ)≤1+(952:ℕ)*(-(11/1000:ℝ)^2/2) by norm_num).trans law
 · linarith only[sc]
#print axioms within_pair
#print axioms four_center
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
