import SphericalDesigns.Mass954.SeedInput
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
def rawLevel(j:Nat):Nat:=min j (503-j)
def edgeBudget(j:Nat):Nat:=if rawLevel j=0 then 320 else 3600
def polySize(j:Nat):Nat:=if lev j=0 then pop j else pop j/2
def countBound(j:Nat):Bool:=
 decide (12000*polySize j <10*(954*4000) ∧
  12000*polySize j+10*edgeBudget j <10*((4*rawLevel j+3)*5929))
set_option maxHeartbeats 0
set_option maxRecDepth 100000
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
