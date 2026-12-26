import SphericalDesigns.Source954.Z03
import SphericalDesigns.Source954.Z04
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F03p12:∀x:Fin 64,Packed.check 3 zF03 zF04 (768+x.val)=true:=by decide +kernel
theorem butterfly_F03p13:∀x:Fin 64,Packed.check 3 zF03 zF04 (832+x.val)=true:=by decide +kernel
theorem butterfly_F03p14:∀x:Fin 64,Packed.check 3 zF03 zF04 (896+x.val)=true:=by decide +kernel
theorem butterfly_F03p15:∀x:Fin 64,Packed.check 3 zF03 zF04 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
