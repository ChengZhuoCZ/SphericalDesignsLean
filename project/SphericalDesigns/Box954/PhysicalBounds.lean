import SphericalDesigns.Box954.GuardBudget
import SphericalDesigns.Box954.ActualSite
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Transition.Geom
set_option maxRecDepth 65536
set_option maxHeartbeats 1200000
/-- Exact decimal endpoints, including singleton polar Y, are from the supplied 26-box grid. -/
theorem physical_raw_bounds(d:Fin 126):
 let r:=atRing (Tables.grid sourceIndex) d
 bounds[d.val]! = (r.xl,r.xu,r.yl,r.yu):=by
 revert d;decide +kernel
lemma same_physical_bounds(d:Fin 126)(x y:ℝ)
 (xlo:((rangeB 0 d.val).1:ℝ)≤x) (xhi:x≤((rangeB 0 d.val).2:ℝ))
 (ylo:((rangeB 1 d.val).1:ℝ)≤y) (yhi:y≤((rangeB 1 d.val).2:ℝ)):
 (atRing (Tables.grid sourceIndex) d).represented x y:=by
 simp only [rangeB,physical_raw_bounds,show ((1:Nat)==0)=false by decide,Bool.false_eq_true,beq_self_eq_true,↓reduceIte] at xlo xhi ylo yhi
 norm_num only [Nat.reduceBEq,Bool.false_eq_true,↓reduceIte,Rat.cast_div,Rat.cast_intCast,Rat.cast_pow,Rat.cast_ofNat] at xlo xhi ylo yhi
 unfold Raw.represented
 constructor
 · linarith only[xlo]
 constructor
 · linarith only[xhi]
 constructor <;> linarith only[ylo,yhi]
#print axioms physical_raw_bounds
#print axioms same_physical_bounds
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
