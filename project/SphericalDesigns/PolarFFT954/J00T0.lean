import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.BaseWords
import SphericalDesigns.PolarFFT954.Z01
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B0T0:∀x:Fin 64,Packed.check 0 packedT zT01 (0+x.val)=true:=by decide +kernel
theorem B0T1:∀x:Fin 64,Packed.check 0 packedT zT01 (64+x.val)=true:=by decide +kernel
theorem B0T2:∀x:Fin 64,Packed.check 0 packedT zT01 (128+x.val)=true:=by decide +kernel
theorem B0T3:∀x:Fin 64,Packed.check 0 packedT zT01 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
