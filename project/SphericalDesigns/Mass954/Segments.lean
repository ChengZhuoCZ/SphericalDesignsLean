import SphericalDesigns.Mass954.FastIn
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def chunk(f:Nat→Nat)(s n:Nat):Nat:=((List.range n).map (fun i=>f (s+i))).sum
def gabs(j:Nat):Nat:=(g (j+1)).natAbs
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
