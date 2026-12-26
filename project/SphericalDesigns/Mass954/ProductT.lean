import SphericalDesigns.Mass954.Packed
import SphericalDesigns.Mass954.FastT
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
set_option maxHeartbeats 0
set_option maxRecDepth 131072
abbrev PT :=Fast.PT
lemma PT_ok:numProductCheck true PT:=ok_fast Fast.okT
theorem PT_exact : ExactWordConvolution.vec 1009 inputDigits*ExactWordConvolution.vec 1009 (kernelDigits true)=ExactWordConvolution.vec (2*1009) (ExactWordConvolution.signed B104 PT):=digit_product true PT PT_ok
end SphericalDesigns.Construction.Latitude.PhysicalMass954
