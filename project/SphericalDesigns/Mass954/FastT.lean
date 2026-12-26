import SphericalDesigns.Mass954.Collect3
import SphericalDesigns.Mass954.BigWords
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem okT:ok true PT:=by
 constructor
 · decide +kernel
 · rw[doneR31,doneT31]
   have z:=offset_scan (2*1009)
   have ident:((B:Int)-1)*(ccR31*ccT31)=((B:Int)-1)*(PT:Int)-(B/2:Nat)*((B:Int)^(2*1009)-1):=by decide +kernel
   have nz:(B:Int)-1≠0:=by decide
   apply (mul_right_inj' nz).mp
   rw[mul_sub,ident,z]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
