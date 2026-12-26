import SphericalDesigns.FullPole.Inverse
import SphericalDesigns.LatitudePulseProfile
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Full Finset Real Complex
noncomputable section
set_option maxHeartbeats 850000
set_option maxRecDepth 14000
lemma g_id:middle 4=255:=by decide +kernel
lemma p_id:modulus (middle 4)=1009:=by rw[g_id];decide
abbrev Node:=Ext (middle (4:Fin 50))
def negbin(i:Node):ℤ:=if site i=504 then 504 else -(site i:ℤ)-1
lemma smax(i:Node):site i≤504:=by have q:=site_lt i;have e:=g_id;omega
lemma negbin_congr(i:Node):(1009:ℤ)∣negbin i-(-(site i:ℤ)-1):=by
 unfold negbin;split <;>rename_i h
 · rw[h];decide
 · simp
lemma neg_range(i:Node):2*|negbin i|≤1009:=by
 have m:=smax i;unfold negbin;split
 · norm_num
 · have b:-(site i:ℤ)-1 ≤0:=by omega
   rw[abs_of_nonpos b];omega
def northExtend (v:I250→ℝ):Node→ℝ
| .inl i=>v i
| .inr _=>0
lemma north_neg (i:I250):negbin (.inl i)= -(i.val%125:ℕ)-1:=by
 unfold negbin;simp only[site];push_cast;rw[if_neg (by omega)]
lemma remote_big (i:I250 ⊕ (Bool×Fin (middle 4))):125≤|negbin (.inr i)|:=by
 have m:=smax (.inr i);have ge:125≤site (.inr i):=by
  rcases i with x|y <;> simp only[site,g_id] <;> omega
 unfold negbin;split
 · norm_num
 · rw[abs_of_nonpos (show -(site (.inr i):ℤ)-1≤0 by omega)];omega
def taggedPulse (sector:Bool):ℤ→ℂ:=anchorCoeff (!sector) (Operator.realRatio 4)
def wrappedPulse(i:Node):ℝ:=sgn i*(Operator.sourcePeriod (taggedPulse (sector i)) 1009 (negbin i)).re
/-- The ‘cosine’ tag of the compact null pulse belongs to the second
meridional output, unlike the Boolean tag used for the pole defect. -/
theorem pulse_exterior {b:I250→ℝ}{err:ℝ}(he:0≤err)
 (h:∀i:I250,|(taggedPulse (block i) (-(i.val%125:ℕ)-1)).re-b i|≤err):
 ‖wrappedPulse-northExtend b‖≤max (8/10^14+err) (14/10^9):=by
 apply (pi_norm_le_iff_of_nonneg (le_max_of_le_left (by positivity))).mpr;intro i
 have pair:=Pulse.true_pulse_profile (!(sector i)) 4 1009 (negbin i) (by decide) (neg_range i)
 rcases i with i|i
 · simp only[Pi.sub_apply,wrappedPulse,Full.sgn,northExtend,one_mul,Real.norm_eq_abs];change |(Operator.sourcePeriod (taggedPulse (block i)) 1009 (negbin (.inl i))).re-b i|≤_
   apply le_max_of_le_left
   apply (abs_sub_le _ (taggedPulse (block i) (negbin (.inl i))).re _).trans
   apply add_le_add
   · exact (Complex.abs_re_le_norm _).trans pair.1
   · rw[north_neg];exact h i
 · change |sgn (.inr i)*(Operator.sourcePeriod (taggedPulse (sector (.inr i))) 1009 (negbin (.inr i))).re-0|≤_
   rw[sub_zero,abs_mul,abs_sgn,one_mul];apply le_max_of_le_right
   exact (Complex.abs_re_le_norm _).trans (pair.2 (remote_big i))
#print axioms pulse_exterior
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
