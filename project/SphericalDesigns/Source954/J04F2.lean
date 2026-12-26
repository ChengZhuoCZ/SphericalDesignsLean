import SphericalDesigns.Source954.Z04
import SphericalDesigns.Source954.Z05
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F04p8:∀x:Fin 64,Packed.check 4 zF04 zF05 (512+x.val)=true:=by decide +kernel
theorem butterfly_F04p9:∀x:Fin 64,Packed.check 4 zF04 zF05 (576+x.val)=true:=by decide +kernel
theorem butterfly_F04p10:∀x:Fin 64,Packed.check 4 zF04 zF05 (640+x.val)=true:=by decide +kernel
theorem butterfly_F04p11:∀x:Fin 64,Packed.check 4 zF04 zF05 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
