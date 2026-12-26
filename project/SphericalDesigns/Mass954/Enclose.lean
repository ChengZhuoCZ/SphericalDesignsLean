import SphericalDesigns.Mass954.Sum
import SphericalDesigns.Interval.FastBoxes
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Real SphereCert.Support
noncomputable section
set_option maxHeartbeats 1000000
set_option maxRecDepth 32768
def U : ℕ := 10^21
def D : ℤ := 10^9
def pbox : ZBox := ⟨3141592653589793238460,3141592653589793238470⟩
lemma pok : pbox.Holds U π := by
 norm_num[pbox,ZBox.Holds,U];constructor <;> linarith only[pi_gt_d20,pi_lt_d20]
def angle(q:ℕ) := divPos (intMulB pbox (4*(q:ℤ)+1)) 2018
lemma aok(q:ℕ) : (angle q).Holds U ((4*(q:ℝ)+1)*α) := by
 have z:=divPos_sound (d:=2018) (by decide) (intMulB_sound (4*(q:ℤ)+1) pok)
 convert z using 1;unfold α;push_cast;ring
def cb(q:ℕ) := padOne (trigScan U (angle q) 52).2.2
theorem cok(q:ℕ)(h:q≤504) : (cb q).Holds U (cos ((4*(q:ℝ)+1)*α)) := by
 have bu:(q:ℝ)≤504:=by exact_mod_cast h
 have az:0<(4*(q:ℝ)+1)*α:=mul_pos (by positivity) αpos
 have ag:(4*(q:ℝ)+1)*α≤4:=by
   unfold α;rw[←mul_div_assoc,div_le_iff₀ (by norm_num)]
   calc _ ≤ (4*504+1)*(4:ℝ):=mul_le_mul (by linarith) pi_lt_four.le pi_pos.le (by norm_num)
        _ ≤ _ :=by norm_num
 have b:=verifiedTrig (b:=U) (n:=52) (by decide) (aok q) az ag (by decide +kernel)
 simpa only[cb,trigScan_eq] using b.2
lemma b0 : (cb 0).Holds U (cos α) := by simpa using cok 0 (by decide)
def diff(q:ℕ)(z:ℤ) := plusB (intMulB (cb 0) (D*910116-2*z)) (intMulB (cb q) (-(D*910116)))
def check(q:ℕ)(z:ℤ) : Bool :=
 let e:=diff q z
 (-9*(U:ℤ) < 5*e.lo) && (5*e.hi < 9*(U:ℤ))
lemma c09 : (9:ℝ)/10<cos α:=by
 have l:=b0.1
 have h:(9:ℝ)*(U:ℝ)<10*((cb 0).lo:ℝ):=by exact_mod_cast (show 9*(U:ℤ)<10*(cb 0).lo by decide +kernel)
 norm_num [U] at h l;linarith
theorem check_sound(q:ℕ)(h:q≤504)(z:ℤ)(p:check q z) :
 |cumulative q - (z:ℝ)/D| < 1/(D:ℝ) := by
 have zz:=plusB_sound (intMulB_sound (D*910116-2*z) b0) (intMulB_sound (-(D*910116)) (cok q h))
 have pp : -9*(U:ℤ)<5*(diff q z).lo ∧ 5*(diff q z).hi<9*(U:ℤ) :=by simpa [check] using p
 have pl:(-9:ℝ)*(U:ℝ)<5*((diff q z).lo:ℝ):=by exact_mod_cast pp.1
 have pu:5*((diff q z).hi:ℝ)<9*(U:ℝ):=by exact_mod_cast pp.2
 change ((diff q z).lo:ℝ)≤_ ∧ _≤((diff q z).hi:ℝ) at zz
 push_cast at zz
 have ul:(0:ℝ)<U:=by norm_num [U]
 have zl := lt_of_lt_of_le pl (mul_le_mul_of_nonneg_left zz.1 (by norm_num:0≤(5:ℝ)))
 have zu := lt_of_le_of_lt (mul_le_mul_of_nonneg_left zz.2 (by norm_num:0≤(5:ℝ))) pu
 rw[telescoping,abs_lt];have hz:=c09
 constructor <;> field_simp [cospos.ne',show (D:ℝ)≠0 by norm_num[D],cospos] <;>
    norm_num[D,U] at zl zu ⊢ <;> nlinarith
#print axioms check_sound
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
