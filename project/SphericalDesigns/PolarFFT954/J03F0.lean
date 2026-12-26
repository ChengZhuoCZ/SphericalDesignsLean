import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z03
import SphericalDesigns.PolarFFT954.Z04
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B3F0:∀x:Fin 64,Packed.check 3 zF03 zF04 (0+x.val)=true:=by decide +kernel
theorem B3F1:∀x:Fin 64,Packed.check 3 zF03 zF04 (64+x.val)=true:=by decide +kernel
theorem B3F2:∀x:Fin 64,Packed.check 3 zF03 zF04 (128+x.val)=true:=by decide +kernel
theorem B3F3:∀x:Fin 64,Packed.check 3 zF03 zF04 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
