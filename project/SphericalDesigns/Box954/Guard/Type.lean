import SphericalDesigns.Box954.Dual.RowType
import SphericalDesigns.Box954.Near.Guard
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
namespace GuardTable
def Safe(r:Nat)(a:FastDual.RawRow):Prop := FastDual.Numeric r a ∧ ∀ s:Bool,
 NearPartial.guardedWith r (closeLow (if r<58 then 0 else 1) (r%58) muls[r]! a.z s) s = true
end GuardTable
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
