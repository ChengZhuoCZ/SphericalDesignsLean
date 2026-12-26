import SphericalDesigns.Box954.RowBudgets
import SphericalDesigns.Box954.Near.Guard
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real NearPartial
noncomputable section
set_option maxHeartbeats 950000
set_option maxRecDepth 65536
def midQ(r:ℕ):ℚ := (income (rowC r) (rowD r) muls[r]!:ℚ)/(ss*mux)
def guardBudget(r:ℕ)(z:Low):ℚ:=
  1/10^5+outerErrorQ r+(z.mot:ℚ)/rowScale+(1+absR (muQ r))*eB+anchorBudgetQ r
lemma guard_budget(r:ℕ)(z:Low):guardBudget r z=rowBudgetQ r z+1/10^5:=by
 unfold guardBudget rowBudgetQ;ring
theorem valid_guard {r z s} (h:guardedWith r z s=true):
 0≤midQ r ∧ midQ r≤2/10^6 ∧ (wnum[r]!:ℚ)/dex≤60 ∧ (
 (r=58 ∧ (rangeNearQ r).1=0 ∧ (rangeNearQ r).2=0) ∨
 ((rangeNearQ r).1<nearBaseQ r s+(z.lo:ℚ)/rowScale+min (muQ r*targetLo) (muQ r*targetHi)-guardBudget r z ∧
 nearBaseQ r s+(z.hi:ℚ)/rowScale+max (muQ r*targetLo) (muQ r*targetHi)+guardBudget r z<(rangeNearQ r).2)):=
 of_decide_eq_true h
/-- Rational inward validations act on real signed coordinates, including either
pole label. The two target channels remain a coupled port: one cannot independently
choose the data in the sign of each coefficient. At a collapsed port, exact
compatibility is required rather than demanding a strictly interior singleton. -/
theorem accepted_guard {r z s}(h:guardedWith r z s=true){x port:ℝ}
 (collapsed:r=58→x=0)
 (lo:(nearBaseQ r s:ℝ)+(z.lo:ℝ)/(rowScale:ℝ)-(guardBudget r z:ℝ)≤x-(muQ r:ℝ)*port)
 (hi:x-(muQ r:ℝ)*port≤(nearBaseQ r s:ℝ)+(z.hi:ℝ)/(rowScale:ℝ)+(guardBudget r z:ℝ))
 (ports:(targetLo:ℝ)≤port ∧ port≤(targetHi:ℝ)):
 (r=58 ∧ x=0 ∧ (rangeNearQ r).1=0 ∧ (rangeNearQ r).2=0) ∨
 (((rangeNearQ r).1:ℝ)<x ∧ x<((rangeNearQ r).2:ℝ)):=by
 rcases (valid_guard h).2.2.2 with H|H
 · exact Or.inl ⟨H.1,collapsed H.1,H.2⟩
 · right
   have low:((rangeNearQ r).1:ℝ)<(nearBaseQ r s:ℝ)+(z.lo:ℝ)/(rowScale:ℝ)+min ((muQ r:ℝ)*targetLo) ((muQ r:ℝ)*targetHi)-(guardBudget r z:ℝ):=by exact_mod_cast H.1
   have high:(nearBaseQ r s:ℝ)+(z.hi:ℝ)/(rowScale:ℝ)+max ((muQ r:ℝ)*targetLo) ((muQ r:ℝ)*targetHi)+(guardBudget r z:ℝ)<((rangeNearQ r).2:ℝ):=by exact_mod_cast H.2
   by_cases t:0≤(muQ r:ℝ)
   · have a:=mul_le_mul_of_nonneg_left ports.1 t
     have b:=mul_le_mul_of_nonneg_left ports.2 t
     have c:=min_le_left ((muQ r:ℝ)*targetLo) ((muQ r:ℝ)*targetHi)
     have d:=le_max_right ((muQ r:ℝ)*targetLo) ((muQ r:ℝ)*targetHi)
     constructor <;>linarith only[a,b,c,d,low,high,lo,hi]
   · have a:=mul_le_mul_of_nonpos_left ports.1 (le_of_not_ge t)
     have b:=mul_le_mul_of_nonpos_left ports.2 (le_of_not_ge t)
     have c:=min_le_right ((muQ r:ℝ)*targetLo) ((muQ r:ℝ)*targetHi)
     have d:=le_max_left ((muQ r:ℝ)*targetLo) ((muQ r:ℝ)*targetHi)
     constructor <;>linarith only[a,b,c,d,low,high,lo,hi]

/-- Do not pretend the exact global inverse acts as identity on its middle block. The
retained physical row on this entire block is smaller than 2e-6. Bounded by the
global true-inverse norm, its full contribution fits the separately verified 1e-5. -/
theorem middle_room {r z s}(h:guardedWith r z s=true) {u m:ℝ}
 (sol:u≤295/100*(ext:ℝ))(pm:|m|≤(midQ r:ℝ)*u) : |m|≤1/10^5 :=by
 have w:=valid_guard h
 have pos:0≤(midQ r:ℝ):=by exact_mod_cast w.1
 have bd:(midQ r:ℝ)≤2/10^6:=by
  simpa only[Rat.cast_div,Rat.cast_pow,Rat.cast_ofNat] using (Rat.cast_le (K:=ℝ)).2 w.2.1
 have extpos:0≤(295/100:ℝ)*(ext:ℝ):=by norm_num[ext]
 exact pm.trans ((mul_le_mul_of_nonneg_left sol pos).trans
  ((mul_le_mul_of_nonneg_right bd extpos).trans (by norm_num[ext])))
#print axioms accepted_guard
#print axioms middle_room
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
