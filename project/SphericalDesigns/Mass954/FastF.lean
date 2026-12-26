import SphericalDesigns.Mass954.Collect3
import SphericalDesigns.Mass954.BigWords
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem okF:ok false PF:=by
 constructor
 · decide +kernel
 · rw[doneR31,doneF31]
   have z:=offset_scan (2*1009)
   have ident:((B:Int)-1)*(ccR31*ccF31)=((B:Int)-1)*(PF:Int)-(B/2:Nat)*((B:Int)^(2*1009)-1):=by decide +kernel
   have nz:(B:Int)-1≠0:=by decide
   apply (mul_right_inj' nz).mp
   rw[mul_sub,ident,z]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
