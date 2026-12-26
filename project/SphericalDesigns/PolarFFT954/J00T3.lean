import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.BaseWords
import SphericalDesigns.PolarFFT954.Z01
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B0T12:∀x:Fin 64,Packed.check 0 packedT zT01 (768+x.val)=true:=by decide +kernel
theorem B0T13:∀x:Fin 64,Packed.check 0 packedT zT01 (832+x.val)=true:=by decide +kernel
theorem B0T14:∀x:Fin 64,Packed.check 0 packedT zT01 (896+x.val)=true:=by decide +kernel
theorem B0T15:∀x:Fin 64,Packed.check 0 packedT zT01 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
