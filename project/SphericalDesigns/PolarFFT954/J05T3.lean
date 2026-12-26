import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z05
import SphericalDesigns.PolarFFT954.Z06
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B5T12:∀x:Fin 64,Packed.check 5 zT05 zT06 (768+x.val)=true:=by decide +kernel
theorem B5T13:∀x:Fin 64,Packed.check 5 zT05 zT06 (832+x.val)=true:=by decide +kernel
theorem B5T14:∀x:Fin 64,Packed.check 5 zT05 zT06 (896+x.val)=true:=by decide +kernel
theorem B5T15:∀x:Fin 64,Packed.check 5 zT05 zT06 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
