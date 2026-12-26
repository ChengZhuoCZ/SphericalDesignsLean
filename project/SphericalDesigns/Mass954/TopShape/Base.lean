import SphericalDesigns.Mass954.Slots.Basic
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
def peakProfile(j:Nat):Prop:=
 0<halfA j ∧ halfA j≤1500 ∧ (1227≤halfA j → 45≤Fast.lev j ∧ Fast.pop j-halfA j=halfA j)
instance(j:Nat):Decidable (peakProfile j):=by unfold peakProfile;infer_instance
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
