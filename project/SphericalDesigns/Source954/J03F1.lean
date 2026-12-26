import SphericalDesigns.Source954.Z03
import SphericalDesigns.Source954.Z04
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F03p4:∀x:Fin 64,Packed.check 3 zF03 zF04 (256+x.val)=true:=by decide +kernel
theorem butterfly_F03p5:∀x:Fin 64,Packed.check 3 zF03 zF04 (320+x.val)=true:=by decide +kernel
theorem butterfly_F03p6:∀x:Fin 64,Packed.check 3 zF03 zF04 (384+x.val)=true:=by decide +kernel
theorem butterfly_F03p7:∀x:Fin 64,Packed.check 3 zF03 zF04 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
