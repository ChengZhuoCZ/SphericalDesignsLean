import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z03
import SphericalDesigns.PolarFFT954.Z04
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B3F12:∀x:Fin 64,Packed.check 3 zF03 zF04 (768+x.val)=true:=by decide +kernel
theorem B3F13:∀x:Fin 64,Packed.check 3 zF03 zF04 (832+x.val)=true:=by decide +kernel
theorem B3F14:∀x:Fin 64,Packed.check 3 zF03 zF04 (896+x.val)=true:=by decide +kernel
theorem B3F15:∀x:Fin 64,Packed.check 3 zF03 zF04 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
