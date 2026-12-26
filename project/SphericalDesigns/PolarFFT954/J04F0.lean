import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z04
import SphericalDesigns.PolarFFT954.Z05
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B4F0:∀x:Fin 64,Packed.check 4 zF04 zF05 (0+x.val)=true:=by decide +kernel
theorem B4F1:∀x:Fin 64,Packed.check 4 zF04 zF05 (64+x.val)=true:=by decide +kernel
theorem B4F2:∀x:Fin 64,Packed.check 4 zF04 zF05 (128+x.val)=true:=by decide +kernel
theorem B4F3:∀x:Fin 64,Packed.check 4 zF04 zF05 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
