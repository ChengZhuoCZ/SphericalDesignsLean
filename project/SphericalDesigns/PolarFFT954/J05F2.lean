import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z05
import SphericalDesigns.PolarFFT954.Z06
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B5F8:∀x:Fin 64,Packed.check 5 zF05 zF06 (512+x.val)=true:=by decide +kernel
theorem B5F9:∀x:Fin 64,Packed.check 5 zF05 zF06 (576+x.val)=true:=by decide +kernel
theorem B5F10:∀x:Fin 64,Packed.check 5 zF05 zF06 (640+x.val)=true:=by decide +kernel
theorem B5F11:∀x:Fin 64,Packed.check 5 zF05 zF06 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
