import SphericalDesigns.Mass954.Slots.Basic
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem s384:((List.range' 384 16).map twoSlots).sum=16:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
