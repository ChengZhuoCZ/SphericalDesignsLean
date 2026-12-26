import SphericalDesigns.LatitudeMomentCells
import SphericalDesigns.LatitudeGridCells
import SphericalDesigns.Interval.WaveRecurrences
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Finset Set MeasureTheory SphereCert.Support
noncomputable section
set_option maxHeartbeats 1400000
theorem lipschitz_rc(v w:ℝ):|rc v-rc w|≤|v-w| * D:=by
 have hd:(∫x in -D..D,dens x)=1:=by simpa only[mom,pow_zero,mul_one] using mom_zero
 have f(y:ℝ):Continuous (fun x=>dens x*Real.cos (y*x)):=by unfold dens;fun_prop
 let R:=|v-w| * D
 have rm:(∫x in -D..D,dens x*R)=R:=by rw[intervalIntegral.integral_mul_const,hd,one_mul]
 unfold rc
 rw[←intervalIntegral.integral_sub ((f v).intervalIntegrable ..) ((f w).intervalIntegrable ..),←Real.norm_eq_abs]
 change _≤R
 rw[←rm]
 apply intervalIntegral.norm_integral_le_of_norm_le (by linarith[dpos]) _ ((dens_ct.mul continuous_const).intervalIntegrable ..)
 apply Filter.Eventually.of_forall;intro x hx
 have h:x∈Icc (-D) D:=⟨hx.1.le,hx.2⟩
 rw[←mul_sub,Real.norm_eq_abs,abs_mul,abs_of_nonneg (dens_pos h)]
 apply mul_le_mul_of_nonneg_left _ (dens_pos h)
 have l:=BoxFFT.Param.source_series false 0 w x (v-w)
 rw[show w+(v-w)=v by ring] at l
 simp only[BoxFFT.Param.tf,BoxFFT.Param.trigPoly,Finset.sum_range_succ,Finset.sum_range_zero,
  pow_zero,zero_add,Nat.factorial_zero,Nat.cast_one,div_one,BoxFFT.Param.angleTerms,
  Bool.false_eq_true,ite_false,one_mul,pow_one,Nat.factorial_one,abs_mul] at l
 exact l.trans (mul_le_mul_of_nonneg_left (abs_le.mpr h) (abs_nonneg _))
def Q128:ℕ:=2^128
def ratCell(Q:ℕ)(r:ℚ):ZBox:=divPos ⟨(Q:ℤ)*r.num,(Q:ℤ)*r.num⟩ r.den
theorem ratCell_sound(Q:ℕ)(r:ℚ):(ratCell Q r).Holds Q (r:ℝ):=by
 have h:(⟨(Q:ℤ)*r.num,(Q:ℤ)*r.num⟩:ZBox).Holds Q (r.num:ℝ):=by simp[ZBox.Holds]
 have d:(0:ℤ)<r.den:=by exact_mod_cast r.den_pos
 have z:=divPos_sound d h;simpa only[Int.cast_natCast,Rat.cast_def] using z
def rcExact(r:ℚ):ZBox:=
 let c:=ratCell Q128 r
 padOne (directScan Q128 (mulOut Q128 c c) 99).2
theorem rcExact_sound{r:ℚ}(h:|r|≤800):(rcExact r).Holds Q128 (rc r):=by
 apply direct_sound (by decide) (ratCell_sound ..) (by exact_mod_cast h)
 decide +kernel
def widenBy(Q:ℕ)(b:ZBox)(d:ℚ):ZBox:=let m:=(ratCell Q d).hi;⟨b.lo-m,b.hi+m⟩
theorem widenBy_sound {Q:ℕ}{b:ZBox}{d:ℚ}{x y:ℝ}(hb:b.Holds Q x)(hd:|y-x|≤(d:ℝ)):
 (widenBy Q b d).Holds Q y:=by
 have h:=(ratCell_sound Q d).2
 have q:(0:ℝ)≤Q:=by positivity
 have e:=abs_le.mp hd
 have u:=mul_le_mul_of_nonneg_left e.2 q;have l:=mul_le_mul_of_nonneg_left e.1 q
 rcases hb with ⟨a,b'⟩;simp only[ZBox.Holds,widenBy,Int.cast_sub,Int.cast_add,Int.cast_natCast] at *
 constructor <;> nlinarith only[a,b',h,u,l]
def midπ:ℚ:=314159265358979323846/10^20
def centerV(k:ℤ)(s:ℚ):ℚ:= -(1+2*(k:ℚ))*midπ+s
def errV(k:ℤ):ℚ:=|(1+2*(k:ℚ))|/10^20
theorem true_frequency_center(k:ℤ)(s:ℚ):
 |ν k (-π+(s:ℝ)) - (centerV k s:ℝ)|≤(errV k:ℝ):=by
 have p:|π-(midπ:ℝ)|≤1/10^20:=by
  rw[abs_le];norm_num[midπ];constructor <;> linarith only [Real.pi_gt_d20,Real.pi_lt_d20]
 unfold centerV errV ν;push_cast
 rw[show -π+(s:ℝ)-2*π*(k:ℝ)-(-(1+2*(k:ℝ))*(midπ:ℝ)+(s:ℝ))=
    -(1+2*(k:ℝ))*(π-(midπ:ℝ)) by ring,abs_mul,abs_neg,div_eq_mul_inv]
 exact mul_le_mul_of_nonneg_left (by simpa only[one_div] using p) (abs_nonneg _)
def trueCharBox(k:ℤ)(s:ℚ):ZBox:=
 widenBy Q128 (rcExact (centerV k s)) (errV k/20)
theorem trueCharBox_sound(k:ℤ)(s:ℚ)(h:|centerV k s|≤800):
 (trueCharBox k s).Holds Q128 (rc (ν k (-π+(s:ℝ)))):=by
 apply widenBy_sound (rcExact_sound h)
 apply (lipschitz_rc ..).trans
 calc _ ≤ (errV k:ℝ)*D:=mul_le_mul_of_nonneg_right (true_frequency_center ..) dpos.le
      _ = _:=by unfold D;push_cast;ring
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
