import SphericalDesigns.WindMasks.ProfilesReal
import SphericalDesigns.WindMasks.Bounds
import SphericalDesigns.WindMasks.Energy
namespace SphericalDesigns.Mask.Coefficients
noncomputable section
set_option maxHeartbeats 1800000
def extra(x:ℝ):ℝ:=if x≤45/100 then Bwin x^2 else 0
theorem continuous_certificates(x:ℝ)(hx:0≤x)(hi:x≤116/100):
 Bwin x^2<105/100 ∧ rawZ x<4/10000 ∧
 985/1000<rawU x+extra x ∧ 985/1000<rawW x+extra x:=by
 have dp:0<(den:ℝ)^2:=sq_pos_of_pos den_pos
 have b:=certified_b x (by linarith) (by linarith)
 have z:=certified_z x (by linarith) (by linarith)
 rw[tb,eval_add,constE,eval_scale,exactB] at b
 rw[tz,eval_add,constE,eval_scale,exactZ] at z
 norm_num only[Int.cast_ofNat,Int.cast_mul,Int.cast_pow,Int.cast_neg] at b z
 refine ⟨?_,?_,?_⟩
 · by_contra! h;have e:=mul_le_mul_of_nonneg_left h dp.le;nlinarith
 · by_contra! h;have e:=mul_le_mul_of_nonneg_left h dp.le;nlinarith
 by_cases h:x≤45/100
 · rw[extra,if_pos h]
   have u:=certified_um x (by linarith) (by linarith);have w:=certified_wm x (by linarith) (by linarith)
   simp only[tum,twm,eval_add,eval_scale,exactB,exactU,exactW,constE,Int.cast_neg,Int.cast_ofNat,Int.cast_mul] at u w
   constructor <;> by_contra! l <;> have e:=mul_le_mul_of_nonneg_left l dp.le <;> nlinarith
 · rw[extra,if_neg h,add_zero,add_zero]
   have u:=certified_ur x (by linarith) (by linarith);have w:=certified_wr x (by linarith) (by linarith)
   simp only[tur,twr,eval_add,eval_scale,exactU,exactW,constE,Int.cast_neg,Int.cast_ofNat,Int.cast_mul] at u w
   constructor <;> by_contra! l <;> have e:=mul_le_mul_of_nonneg_left l dp.le <;> nlinarith
theorem negative_certificates(x:ℝ)(hx:0≤x)(hi:x≤116/100):
 -(rawU (-x)+rawW (-x)+rawZ (-x)) < 1/(10^8:ℝ) := by
 have z:=certified_neg x (by linarith) (by linarith)
 simp only[tneg,constE,eval_add,eval_twist,eval_scale,exactU,exactW,exactZ,Int.cast_neg,Int.cast_mul,Int.cast_pow,Int.cast_ofNat] at z
 by_contra! l;have e:=mul_le_mul_of_nonneg_left l (sq_nonneg (den:ℝ));nlinarith
/-- (10), divided by the true positive weight w=m/x. Here rho is the
actual cosine, or any smaller real coefficient. -/
theorem equation_ten {E:Type*}[SeminormedAddCommGroup E][NormedSpace ℝ E]
 (V H:E)(x rho m:ℝ)(hx:0≤x)(hi:x≤116/100)(hr:|rho|≤1)(hm:310≤m):
 94/100*(‖V‖^2+‖H‖^2)≤x*(‖Mone x•V-(rho*x*Mone' x/m)•H‖^2+
 ‖Mtwo x•V-(rho*x*Mtwo' x/m)•H‖^2+‖(29/100*Qone x)•H‖^2+
 ‖(118/100*Qtwo x)•H‖^2)+extra x*(‖V‖^2+‖H‖^2):=by
 obtain ⟨_,d,v,h⟩:=continuous_certificates x hx hi
 apply compare_tangent _ _ _ _ _ _ _ _ _ _ _ _ hx _ hr hm v.le h.le d.le
 unfold extra;split <;> positivity
#print axioms equation_ten
#print axioms negative_certificates
end
end SphericalDesigns.Mask.Coefficients
