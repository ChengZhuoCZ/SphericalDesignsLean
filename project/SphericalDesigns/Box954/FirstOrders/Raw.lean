import SphericalDesigns.Box954.SineLanes.Data
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes.FirstOrders
set_option maxRecDepth 8192
set_option maxHeartbeats 3000000
def small:Array Nat:=#[13,15,24,34,42,50,60,68,77,86,95,104,112,122,130,139,147,157]
def shape(j:Nat):Prop:=
 let d:=level j
 if d<18 then qA j=small[d]! ∧ qB j=(if d=0 then 0 else small[d]!)
 else 160≤qA j ∧ 160≤qB j
instance(j:Nat):Decidable (shape j):=by unfold shape;dsimp only;split <;>infer_instance

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes.FirstOrders
