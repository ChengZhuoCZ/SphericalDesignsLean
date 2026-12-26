import SphericalDesigns.Mass954.Slots.Basic
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem s448:((List.range' 448 16).map twoSlots).sum=0:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
