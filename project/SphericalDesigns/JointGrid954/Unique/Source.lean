import SphericalDesigns.JointGrid954.Unique.Data
import SphericalDesigns.Mass954.ActualRows
import SphericalDesigns.Box954.Tests
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def original(j:Fin 504):Row:=
 let v:=Transition.Geom.atRing (Transition.Geom.Tables.grid sourceIndex) (distIx j)
 ⟨mass j.val,(distIx j).val,v.xl,v.xu,v.yl,v.yu⟩
def agree(j:Fin 504):Prop:=seeds[lookup[j.val]!]! = original j ∧ nums[lookup[j.val]!]!.1 = BoxCert.cells[j.val]!.1 ∧ nums[lookup[j.val]!]!.2.1 = BoxCert.cells[j.val]!.2.1
instance (j:Fin 504):Decidable (agree j):=by unfold agree;infer_instance
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
