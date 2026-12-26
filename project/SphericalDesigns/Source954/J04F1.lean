import SphericalDesigns.Source954.Z04
import SphericalDesigns.Source954.Z05
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F04p4:∀x:Fin 64,Packed.check 4 zF04 zF05 (256+x.val)=true:=by decide +kernel
theorem butterfly_F04p5:∀x:Fin 64,Packed.check 4 zF04 zF05 (320+x.val)=true:=by decide +kernel
theorem butterfly_F04p6:∀x:Fin 64,Packed.check 4 zF04 zF05 (384+x.val)=true:=by decide +kernel
theorem butterfly_F04p7:∀x:Fin 64,Packed.check 4 zF04 zF05 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
