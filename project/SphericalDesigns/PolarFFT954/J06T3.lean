import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z06
import SphericalDesigns.PolarFFT954.Z07
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B6T12:∀x:Fin 64,Packed.check 6 zT06 zT07 (768+x.val)=true:=by decide +kernel
theorem B6T13:∀x:Fin 64,Packed.check 6 zT06 zT07 (832+x.val)=true:=by decide +kernel
theorem B6T14:∀x:Fin 64,Packed.check 6 zT06 zT07 (896+x.val)=true:=by decide +kernel
theorem B6T15:∀x:Fin 64,Packed.check 6 zT06 zT07 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
