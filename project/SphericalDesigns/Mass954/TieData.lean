import SphericalDesigns.Mass954.FastIn
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 32768
def pop (j:Nat):Nat:=prefixes[j+1]!-prefixes[j]!
def compP(q:Nat):Prop:=prefixes[q]!+prefixes[504-q]! = (if q=252 then 910114 else 910116)
def popP(j:Nat):Prop:=if j≠251 ∧ j≠252 then pop j=pop (503-j) else True
instance(q:Nat):Decidable (compP q):=by unfold compP;infer_instance
instance(j:Nat):Decidable (popP j):=by unfold popP;infer_instance
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
