import SphericalDesigns.SourceSolve954.NullCoarse
import SphericalDesigns.SourceSolve954.NullSolve
import SphericalDesigns.SourceSolve954.Origin
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Full Finset Real Complex Wide
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 1600000
def resultNull (k:ℤ)(u:Node→ℝ):ℂ:=Operator.sourcePeriod (taggedPulse false) 1009 k + body false k u
theorem diagonal_nonzero :
 ∃u:Node→ℝ,trueOperator 4 u=wrappedPulse ∧
 (1087/10^6:ℝ)<(resultNull 0 u).re ∧ |(resultNull 504 u).re|<45/10^8:=by
 obtain ⟨u,hu,e⟩:=null_full_solve
 have hp:‖northExtend (sol Av)‖≤203/10000:=(north_norm_bound _).trans Apeak
 have be(k:ℤ):‖body false k u-approximateBody false k (sol Av)‖≤435/10^9:=
   (body_error false k u (sol Av) e hp).trans (by norm_num)
 have T:rowTotal Av false true+rowTotal Av false false= -5905040376762909420764949:=origin_A
 have bo:=be 0;rw[origin_word,T] at bo
 rw[show ((-5905040376762909420764949:ℤ):ℂ)=(-5905040376762909420764949:ℂ) by norm_num] at bo
 have bRe:=Complex.abs_re_le_norm (body false 0 u-((-5905040376762909420764949:ℂ)/(2^48*10^12)))
 have qo:=Pulse.true_pulse_profile true 4 1009 0 (by decide) (by decide)
 have C:=Null954.F125 true
 have d:Null954.F125c true=(22066627050,0):=by decide +kernel
 rw[d] at C
 have rC:=Complex.abs_re_le_norm (anchorCoeff true (Operator.realRatio 4) 0-number (22066627050,0))
 have w:=Complex.abs_re_le_norm (Operator.sourcePeriod (taggedPulse false) 1009 0-taggedPulse false 0)
 have a:=abs_le.mp (w.trans qo.1)
 have b:=abs_le.mp (rC.trans C)
 have c:=abs_le.mp (bRe.trans bo)
 have nC:(number (22066627050,0)).re=(22066627050:ℝ)/10^12:=rfl
 simp only[Complex.sub_re] at a b c
 rw[nC] at b
 have nr:((-5905040376762909420764949:ℂ)/(2^48*10^12)).re=(-5905040376762909420764949:ℝ)/(2^48*10^12):=by norm_num
 rw[nr] at c
 have d0:1087/10^6 < (resultNull 0 u).re:=by
  unfold resultNull;rw[Complex.add_re]
  have n:taggedPulse false 0=anchorCoeff true (Operator.realRatio 4) 0:=rfl
  rw[n] at a;linarith only[a.1,b.1,c.1]
 have bu:=be 504;rw[opposite_word,sub_zero] at bu
 have away:=Pulse.true_pulse_profile true 4 1009 504 (by decide) (by decide)
 refine ⟨u,hu,d0,?_⟩
 apply (Complex.abs_re_le_norm _).trans_lt;apply (norm_add_le ..).trans_lt
 exact (add_le_add (away.2 (by decide)) bu).trans_lt (by norm_num)
#print axioms diagonal_nonzero
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
