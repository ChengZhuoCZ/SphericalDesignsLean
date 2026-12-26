import SphericalDesigns.Mass954.FastIn
import Mathlib.Tactic
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxRecDepth 131072
set_option maxHeartbeats 0
theorem scale_scan (f:Nat→Int)(n:Nat):(scan B f n).2=(B:Int)^n:=by
 induction n with
 |zero=>simp[scan]
 |succ n ih=>change (scan B f n).2*B=_;rw[ih,pow_succ]
theorem append_scan(f:Nat→Int)(n m:Nat):
 (scan B f (n+m)).1=(scan B f n).1+(B:Int)^n*(scan B (fun i=>f (n+i)) m).1:=by
 induction m with
 |zero=>simp[scan]
 |succ m ih=>
  change (scan B f (n+m)).1+(scan B f (n+m)).2*f (n+m)=
    (scan B f n).1+(B:Int)^n*((scan B (fun i=>f (n+i)) m).1+(scan B (fun i=>f (n+i)) m).2*f (n+m))
  rw[ih,scale_scan,scale_scan,pow_add];ring
theorem offset_scan(n:Nat):
 ((B:Int)-1)*(scan B (fun _=>(B/2:Nat)) n).1=(B/2:Nat)*((B:Int)^n-1):=by
 induction n with
 |zero=>simp[scan]
 |succ n ih=>
  change ((B:Int)-1)*((scan B (fun _=>(B/2:Nat)) n).1+(scan B (fun _=>(B/2:Nat)) n).2*(B/2:Nat))=_
  rw[mul_add,ih,scale_scan,pow_succ];ring
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
