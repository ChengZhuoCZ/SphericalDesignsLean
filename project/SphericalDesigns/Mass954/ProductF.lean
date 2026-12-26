import SphericalDesigns.Mass954.Packed
import SphericalDesigns.Mass954.FastF
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
set_option maxHeartbeats 0
set_option maxRecDepth 131072
abbrev PF :=Fast.PF
lemma PF_ok:numProductCheck false PF:=ok_fast Fast.okF
theorem PF_exact : ExactWordConvolution.vec 1009 inputDigits*ExactWordConvolution.vec 1009 (kernelDigits false)=ExactWordConvolution.vec (2*1009) (ExactWordConvolution.signed B104 PF):=digit_product false PF PF_ok
end SphericalDesigns.Construction.Latitude.PhysicalMass954
