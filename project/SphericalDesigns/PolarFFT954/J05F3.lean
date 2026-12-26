import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z05
import SphericalDesigns.PolarFFT954.Z06
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B5F12:∀x:Fin 64,Packed.check 5 zF05 zF06 (768+x.val)=true:=by decide +kernel
theorem B5F13:∀x:Fin 64,Packed.check 5 zF05 zF06 (832+x.val)=true:=by decide +kernel
theorem B5F14:∀x:Fin 64,Packed.check 5 zF05 zF06 (896+x.val)=true:=by decide +kernel
theorem B5F15:∀x:Fin 64,Packed.check 5 zF05 zF06 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
