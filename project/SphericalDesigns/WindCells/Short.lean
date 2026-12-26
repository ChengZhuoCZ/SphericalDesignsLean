import SphericalDesigns.WindCells.Affine
import SphericalDesigns.Interval.AnalyticToCells
namespace SphericalDesigns.Mask
open SphereCert.Support
set_option maxHeartbeats 800000
def absWords(p:ZWord):ZWord:=p.map abs
lemma abs_profile (p:ZWord){x R:ℝ}(h:|x|≤R):|eval x p|≤eval R (absWords p):=by
 induction p with
 |nil=>simp[eval,absWords]
 |cons a t ih=>
  change |(a:ℝ)+x*eval x t|≤((|a|:ℤ):ℝ)+R*eval R (absWords t)
  rw[Int.cast_abs]
  refine (abs_add_le ..).trans (add_le_add_left ?_ _)
  rw[abs_mul];exact mul_le_mul h ih (abs_nonneg _) ((abs_nonneg _).trans h)
theorem eval_append(p q:ZWord)(x:ℝ):eval x (p++q)=eval x p+x^p.length*eval x q:=by
 induction p with
 |nil=>simp[eval]
 |cons c t ih=>simp only[List.cons_append,eval,ih,List.length_cons,pow_succ];ring
def hornerBox(s:ℤ)(X:ZBox):List ZBox→ZBox
 | []=>⟨0,0⟩
 | h::t=>plusB h (mulOut s X (hornerBox s X t))
def put (s den a:ℤ):ZBox:=divPos ⟨s*a,s*a⟩ den
theorem put_ok {s den:ℤ}(dp:0<den)(a:ℤ):(put s den a).Holds s ((a:ℝ)/den):=by
 apply divPos_sound dp
 simp[ZBox.Holds]
theorem horner_ok {s D:ℤ}(sp:0<s)(dp:0<D)(p:ZWord){X:ZBox}{x:ℝ}(h:X.Holds s x):
 (hornerBox s X (p.map (put s D))).Holds s (eval x p/D):=by
 induction p with
 |nil=>simp[eval,hornerBox,ZBox.Holds]
 |cons a t ih=>
  let z:=plusB_sound (put_ok (s:=s) dp a) (mulOut_sound sp h ih)
  simpa only[List.map_cons,hornerBox,eval,add_div,mul_div_assoc] using z
/-- At most 'n' Horner coefficients on each site, with a rigorously
integrated absolute upper bound on every discarded signed coefficient. -/
theorem trunc_error(p:ZWord)(n:ℕ){x R:ℝ}(h:|x|≤R):
 |eval x p-eval x (p.take n)|≤R^(p.take n).length*eval R (absWords (p.drop n)):=by
 have ew:=eval_append (p.take n) (p.drop n) x
 rw[List.take_append_drop] at ew
 rw[ew,add_sub_cancel_left,abs_mul,abs_pow]
 exact mul_le_mul (pow_le_pow_left₀ (abs_nonneg _) h _) (abs_profile _ h) (abs_nonneg _) (pow_nonneg ((abs_nonneg _).trans h) _)
#print axioms trunc_error
#print axioms horner_ok
end SphericalDesigns.Mask
