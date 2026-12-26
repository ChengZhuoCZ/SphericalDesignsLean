import SphericalDesigns.WindowFiber.Jets
namespace SphericalDesigns.Wind
open Finset Complex ZMod NormedSpace
noncomputable section
set_option maxHeartbeats 1000000
/-- True shifted sample vector. The shift may vary from point to point. -/
def moved {L M:ℕ}[NeZero M](B:Frequencies L→ℂ)(d:ZMod M→ℝ):SampleVec M:=
 WithLp.toLp 2 fun j=>∑i,Complex.exp ((d j:ℂ)*(Complex.I*(valK i:ℂ)))*(B i*stdAddChar ((signedK i:ZMod M)*j))
lemma moved_series {L M:ℕ}[NeZero M](B:Frequencies L→ℂ)(d:ZMod M→ℝ):
 HasSum (jetTerm B d) (moved B d):=by
 let e:=PiLp.continuousLinearEquiv 2 ℂ (fun _:ZMod M=>ℂ)
 apply e.hasSum'.mp
 apply Pi.hasSum.mpr
 intro j
 let g(i:Frequencies L):ℂ:=B i*stdAddChar ((signedK i:ZMod M)*j)
 have one(i:Frequencies L):HasSum (fun n:ℕ=>(((d j:ℂ)*(Complex.I*(valK i:ℂ)))^n/(n.factorial:ℂ))*g i)
   (Complex.exp ((d j:ℂ)*(Complex.I*(valK i:ℂ)))*g i):=by
   rw[Complex.exp_eq_exp_ℂ]
   exact (expSeries_div_hasSum_exp ℂ _).mul_right _
 have h:=hasSum_sum (s:=univ) (fun i _=>one i)
 apply h.congr_fun;intro n
 symm
 change (∑i,(((d j:ℂ)*(Complex.I*(valK i:ℂ)))^n/(n.factorial:ℂ))*g i)=(d j:ℂ)^n/(n.factorial:ℂ)*gridValue (jetCoeff B n) j
 unfold gridValue
 rw[mul_sum]
 apply sum_congr rfl;intro i _
 dsimp only[g,jetCoeff];rw[mul_pow];ring
def tailMag(D:ℝ)(p:ℕ):ℝ:=Real.exp D-∑n∈range p,D^n/(n.factorial:ℝ)
theorem moved_tail {L M:ℕ}[NeZero M](l:0<L)(lm:L<M)(B:Frequencies L→ℂ)(d:ZMod M→ℝ)
 {D:ℝ}(hD:0≤D)(hb:∀j,|d j|≤D)(p:ℕ):
 ‖moved B d-∑n∈range p,jetTerm B d n‖≤tailMag D p*energy M B:=by
 have e:HasSum (fun n:ℕ=>D^n/(n.factorial:ℝ)) (Real.exp D):=by
   rw[Real.exp_eq_exp_ℝ];exact expSeries_div_hasSum_exp ℝ D
 have et:=((hasSum_nat_add_iff' p).mpr e).mul_right (energy M B)
 exact ((hasSum_nat_add_iff' p).mpr (moved_series B d)).norm_le_of_bounded et (fun n=>jet_norm l lm B d hD hb (n+p))
theorem first_remainder {L M:ℕ}[NeZero M](l:0<L)(lm:L<M)(B:Frequencies L→ℂ)(d:ZMod M→ℝ)
 {D:ℝ}(hD:0≤D)(hb:∀j,|d j|≤D):
 ‖moved B d-jetTerm B d 0‖≤(Real.exp D-1)*energy M B:=by
 simpa [tailMag] using moved_tail l lm B d hD hb 1
theorem second_remainder {L M:ℕ}[NeZero M](l:0<L)(lm:L<M)(B:Frequencies L→ℂ)(d:ZMod M→ℝ)
 {D:ℝ}(hD:0≤D)(hb:∀j,|d j|≤D):
 ‖moved B d-(jetTerm B d 0+jetTerm B d 1)‖≤(Real.exp D-1-D)*energy M B:=by
 rw[show Real.exp D-1-D=Real.exp D-(1+D) by ring]
 simpa [tailMag,sum_range_succ] using moved_tail l lm B d hD hb 2
#print axioms moved_series
#print axioms second_remainder
end
end SphericalDesigns.Wind
