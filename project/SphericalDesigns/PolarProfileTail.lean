import SphericalDesigns.PolarManuscriptTail
import SphericalDesigns.LatitudeResidueTail
namespace SphericalDesigns.Construction.PolarSinc
open Real Complex Latitude.Kernel
noncomputable section
set_option maxHeartbeats 1200000
/-- True response to a single periodic residue, with *all* aliases. The exponent
at +125 is handled separately and is not silently exchanged with −125. -/
theorem genuine_profile (s:Bool){L H a:ℝ}(lo:950≤L)(hp:7/5≤H)(hu:H≤149/100)
 (ap:0≤a)(au:a≤106/100)(sa:1/2<Real.sin (a/2))(p r:ℤ)(pp:1000≤p)
 (rr:2*|r|≤p):
 let f:=clippedTrace (pairG s L H a)
 ‖Operator.sourcePeriod (Operator.physCoeff f) p r-Operator.physCoeff f r‖≤14/10^12 ∧
 (125≤|r| → ‖Operator.sourcePeriod (Operator.physCoeff f) p r‖≤243/10^8):=by
 intro f
 have de(k:ℤ)(n:k≠0):‖Operator.physCoeff f k‖≤polarCap/|(k:ℝ)|^12:=
   genuine_symbol_decay s lo hp hu ap au sa n
 have e:=Operator.source_alias_bound de p r (by omega) 499 (by decide) (by omega)
 have ee:‖Operator.sourcePeriod (Operator.physCoeff f) p r-Operator.physCoeff f r‖≤14/10^12:=
   e.trans (by norm_num[polarCap])
 refine ⟨ee,?_⟩;intro hr
 have rn:r≠0:=by intro n;subst r;norm_num at hr
 have absr:(125:ℝ)≤|(r:ℝ)|:=by exact_mod_cast hr
 have near:=de r rn
 have high:‖Operator.physCoeff f r‖≤polarCap/125^12:=
   near.trans (div_le_div_of_nonneg_left (by norm_num[polarCap]) (by norm_num) (pow_le_pow_left₀ (by norm_num) absr 12))
 calc
  _ ≤ ‖Operator.sourcePeriod (Operator.physCoeff f) p r-Operator.physCoeff f r‖+‖Operator.physCoeff f r‖:=norm_le_norm_sub_add ..
  _ ≤ 14/10^12+polarCap/125^12:=add_le_add ee high
  _ ≤ _:=by norm_num[polarCap]
#print axioms genuine_profile
end
end SphericalDesigns.Construction.PolarSinc
