import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z07
import SphericalDesigns.PolarFFT954.Z08
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B7T12:∀x:Fin 64,Packed.check 7 zT07 zT08 (768+x.val)=true:=by decide +kernel
theorem B7T13:∀x:Fin 64,Packed.check 7 zT07 zT08 (832+x.val)=true:=by decide +kernel
theorem B7T14:∀x:Fin 64,Packed.check 7 zT07 zT08 (896+x.val)=true:=by decide +kernel
theorem B7T15:∀x:Fin 64,Packed.check 7 zT07 zT08 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
