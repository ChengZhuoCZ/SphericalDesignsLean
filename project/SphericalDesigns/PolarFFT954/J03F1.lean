import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z03
import SphericalDesigns.PolarFFT954.Z04
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B3F4:∀x:Fin 64,Packed.check 3 zF03 zF04 (256+x.val)=true:=by decide +kernel
theorem B3F5:∀x:Fin 64,Packed.check 3 zF03 zF04 (320+x.val)=true:=by decide +kernel
theorem B3F6:∀x:Fin 64,Packed.check 3 zF03 zF04 (384+x.val)=true:=by decide +kernel
theorem B3F7:∀x:Fin 64,Packed.check 3 zF03 zF04 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
