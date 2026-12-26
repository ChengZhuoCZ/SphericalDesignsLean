import SphericalDesigns.Discrepancy
import SphericalDesigns.Mass954.Sum
import SphericalDesigns.PolarDefectGrid
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Finset Real SphericalDesigns.Grid Kernel.Characteristic.Wide.PolarGrid
noncomputable section
set_option maxHeartbeats 650000
def H0:ℝ:=winH 954 1009
def C0:ℝ:=cPrime 954 H0 (1/954)
def X0:ℝ:=xStar 954 H0 (1/954)
/-- For the genuine non-reflection-rounded profile the unrounded part alone
uses this even grid. No symmetry is assumed of the integer masses. -/
lemma nominal_weight(j:ℕ):ideal j=C0*sin (sampleθ 504 j):=by
 unfold ideal C0 cPrime H0 winH sampleθ pitch α
 norm_num;congr 2 <;>ring
lemma scaled_S(m:ℤ):Scoef 504 m=sfun H0 ((m:ℝ)/954):=by
 unfold Scoef sfun H0 winH pitch
 norm_num;congr 3 <;>ring
def preliminary954(k:ℤ):ℝ:=
 preliminary 504 k C0 (((k:ℝ)/954)*X0) (cos (((k:ℝ)/954)/2))
theorem true_nominal_even{k:ℤ}(ev:Even k)(band:-953≤k ∧ k≤953):
 preliminary954 k-(954:ℝ)^2*((∫θ:ℝ in 0..π,sin θ*cos ((k:ℝ)*θ))/2)=
  2*rawD 954 H0 (1/954) ((k:ℝ)/954):=by
 have p:|1+k|<2*(504:ℤ)+1:=by rw[abs_lt];omega
 have m:|1-k|<2*(504:ℤ)+1:=by rw[abs_lt];omega
 rw[preliminary954,actual_even_discrepancy _ k _ _ _ _ (by norm_num) ev p m]
 unfold Dsource rawD;rw[scaled_S,scaled_S]
 rw[show ((1+k:ℤ):ℝ)/954=1/954+(k:ℝ)/954 by push_cast;ring,
    show ((1-k:ℤ):ℝ)/954=1/954-(k:ℝ)/954 by push_cast;ring]
 rw[show (k:ℝ)*(1/954)=(k:ℝ)/954 by ring];rfl
theorem true_nominal_odd{k:ℤ}(od:Odd k)(band:-953≤k ∧ k≤953):
 preliminary954 k=0:=preliminary_odd 504 od _ _ _ (by rw[abs_lt];omega) (by rw[abs_lt];omega)
#print axioms true_nominal_even
#print axioms true_nominal_odd
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
