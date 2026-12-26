import SphericalDesigns.WindMasks.Bindone
import SphericalDesigns.WindMasks.Bindtwo
import SphericalDesigns.WindMasks.Bindbase
import SphericalDesigns.WindMasks.Targets
namespace SphericalDesigns.Mask.Coefficients
noncomputable section
set_option maxHeartbeats 500000
lemma den_pos:0<(den:ℝ):=by norm_num[den]
def Mone(x:ℝ):ℝ:=eval x mone/den
def Mtwo(x:ℝ):ℝ:=eval x mtwo/den
def Bwin(x:ℝ):ℝ:=eval x mbase/den
def Qone(x:ℝ):ℝ:=eval x mone.tail/den
def Qtwo(x:ℝ):ℝ:=eval x mtwo.tail/den
def Mone'(x:ℝ):ℝ:=eval x (slope mone)/den
def Mtwo'(x:ℝ):ℝ:=eval x (slope mtwo)/den
lemma original_one(x:ℝ):Mone x=src 0 x cone/10^14:=by
 rw[Mone,bound_one,show cone.length=151 by decide +kernel];norm_num only[den,Int.cast_mul,Int.cast_pow,Int.cast_ofNat];ring
lemma original_two(x:ℝ):Mtwo x=src 0 x ctwo/10^14:=by
 rw[Mtwo,bound_two,show ctwo.length=151 by decide +kernel];norm_num only[den,Int.cast_mul,Int.cast_pow,Int.cast_ofNat];ring
lemma original_base(x:ℝ):Bwin x=src 0 x cbase/10^14:=by
 rw[Bwin,bound_base,show cbase.length=151 by decide +kernel];norm_num only[den,Int.cast_mul,Int.cast_pow,Int.cast_ofNat];ring
lemma derivative_one(x:ℝ):HasDerivAt Mone (Mone' x) x:=by
 simpa only[Mone,Mone',slope_eval] using (deriv_word mone x).div_const (den:ℝ)
lemma derivative_two(x:ℝ):HasDerivAt Mtwo (Mtwo' x) x:=by
 simpa only[Mtwo,Mtwo',slope_eval] using (deriv_word mtwo x).div_const (den:ℝ)
lemma quotients(x:ℝ):Mone x=x*Qone x ∧ Mtwo x=x*Qtwo x:=by
 have h (a:ZWord)(zero:a=0::a.tail):eval x a=x*eval x a.tail:=by
  calc
   eval x a=eval x (0::a.tail):=congrArg (eval x) zero
   _=x*eval x a.tail:=by simp[eval]
 constructor
 · rw[Mone,Qone,h mone (by decide +kernel)];ring
 · rw[Mtwo,Qtwo,h mtwo (by decide +kernel)];ring
#print axioms derivative_one
#print axioms original_base
end
end SphericalDesigns.Mask.Coefficients
