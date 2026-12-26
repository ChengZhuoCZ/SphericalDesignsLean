import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z04
import SphericalDesigns.PolarFFT954.Z05
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B4F4:∀x:Fin 64,Packed.check 4 zF04 zF05 (256+x.val)=true:=by decide +kernel
theorem B4F5:∀x:Fin 64,Packed.check 4 zF04 zF05 (320+x.val)=true:=by decide +kernel
theorem B4F6:∀x:Fin 64,Packed.check 4 zF04 zF05 (384+x.val)=true:=by decide +kernel
theorem B4F7:∀x:Fin 64,Packed.check 4 zF04 zF05 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
