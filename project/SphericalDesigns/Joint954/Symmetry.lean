import SphericalDesigns.Joint954.Flat
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def phase(c:Bool)(n:Nat):Int:= (if c then -1 else 1)*(-1)^(n+1)
def paired(c:Bool)(n j:Nat):Prop:=cf c n (250-j)=phase c n*cf c n j
instance(c:Bool)(n j:Nat):Decidable (paired c n j):=by unfold paired;infer_instance
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Joint954
