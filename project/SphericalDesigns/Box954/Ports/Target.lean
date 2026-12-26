import SphericalDesigns.Box954.RowBudgets
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 1000000
def endpointBand:ℚ:=385/1000+ep+rr 1*(295/100)*ext+eB
lemma endpoint_data (s : Bool) :
    (-(63/10:ℚ) + endpointBand < targetLo - bas 1 (if s then 503 else 0)) ∧
    (targetHi - bas 1 (if s then 503 else 0) < (63/10:ℚ) - endpointBand) := by
  cases s <;> decide +kernel
/-- Bound the two physical right-hand sides separately; no north/south equality
of the population or of the exact (shifted) nonlinear source is required. -/
theorem physical_rhs_budget (s:Bool){target b n a:ℝ}
 (tlo:(targetLo:ℝ)≤target)(thi:target≤(targetHi:ℝ))
 (base:|b-(bas 1 (if s then 503 else 0):ℝ)|≤(eB:ℝ))
 (nonlin:|n|≤385/1000+(ep:ℝ))
 (outside:|a|≤(rr 1:ℝ)*(295/100)*(ext:ℝ)):
 |target-b-n-a|<63/10:=by
 have L:=(Rat.cast_lt (K:=ℝ)).2 (endpoint_data s).1
 have U:=(Rat.cast_lt (K:=ℝ)).2 (endpoint_data s).2
 unfold endpointBand at L U
 push_cast at L U
 rw[abs_lt]
 have B:=abs_le.mp base;have N:=abs_le.mp nonlin;have A:=abs_le.mp outside
 constructor <;>linarith only[tlo,thi,L,U,B.1,B.2,N.1,N.2,A.1,A.2]
#print axioms physical_rhs_budget
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
