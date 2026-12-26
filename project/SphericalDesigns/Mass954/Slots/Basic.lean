import SphericalDesigns.Mass954.SeedInput
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 32768
def halfA (j:Nat):Nat:= if Fast.lev j=0 then Fast.pop j else Fast.pop j/2
def twoSlots(j:Nat):Nat:=halfA j-954+(Fast.pop j-halfA j-954)

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
