import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.BaseWords
import SphericalDesigns.PolarFFT954.Z01
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B0T8:∀x:Fin 64,Packed.check 0 packedT zT01 (512+x.val)=true:=by decide +kernel
theorem B0T9:∀x:Fin 64,Packed.check 0 packedT zT01 (576+x.val)=true:=by decide +kernel
theorem B0T10:∀x:Fin 64,Packed.check 0 packedT zT01 (640+x.val)=true:=by decide +kernel
theorem B0T11:∀x:Fin 64,Packed.check 0 packedT zT01 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
