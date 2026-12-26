import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z04
import SphericalDesigns.PolarFFT954.Z05
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B4F12:∀x:Fin 64,Packed.check 4 zF04 zF05 (768+x.val)=true:=by decide +kernel
theorem B4F13:∀x:Fin 64,Packed.check 4 zF04 zF05 (832+x.val)=true:=by decide +kernel
theorem B4F14:∀x:Fin 64,Packed.check 4 zF04 zF05 (896+x.val)=true:=by decide +kernel
theorem B4F15:∀x:Fin 64,Packed.check 4 zF04 zF05 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
