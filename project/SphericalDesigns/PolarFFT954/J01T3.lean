import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z01
import SphericalDesigns.PolarFFT954.Z02
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B1T12:∀x:Fin 64,Packed.check 1 zT01 zT02 (768+x.val)=true:=by decide +kernel
theorem B1T13:∀x:Fin 64,Packed.check 1 zT01 zT02 (832+x.val)=true:=by decide +kernel
theorem B1T14:∀x:Fin 64,Packed.check 1 zT01 zT02 (896+x.val)=true:=by decide +kernel
theorem B1T15:∀x:Fin 64,Packed.check 1 zT01 zT02 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
