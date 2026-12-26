import Mathlib.Data.Int.Basic
import SphericalDesigns.Box954.Tables
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- The action, adjoint and endpoint arithmetic all use the SAME exact
7530 integer array. Its scalar comparison with the actual Fourier
integrals remains in Leaf00 through Leaf25. -/
abbrev records:=PhysicalMass954.BoxCert.ks
def cf(s:Bool)(n i:Nat):Int:=records[30*i+(if s then 15 else 0)+n]!
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Joint954
