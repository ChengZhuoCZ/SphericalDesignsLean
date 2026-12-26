import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z02
import SphericalDesigns.PolarFFT954.Z03
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B2T12:∀x:Fin 64,Packed.check 2 zT02 zT03 (768+x.val)=true:=by decide +kernel
theorem B2T13:∀x:Fin 64,Packed.check 2 zT02 zT03 (832+x.val)=true:=by decide +kernel
theorem B2T14:∀x:Fin 64,Packed.check 2 zT02 zT03 (896+x.val)=true:=by decide +kernel
theorem B2T15:∀x:Fin 64,Packed.check 2 zT02 zT03 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
