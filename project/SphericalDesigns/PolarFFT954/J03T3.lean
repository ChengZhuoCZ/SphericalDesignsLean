import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z03
import SphericalDesigns.PolarFFT954.Z04
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B3T12:∀x:Fin 64,Packed.check 3 zT03 zT04 (768+x.val)=true:=by decide +kernel
theorem B3T13:∀x:Fin 64,Packed.check 3 zT03 zT04 (832+x.val)=true:=by decide +kernel
theorem B3T14:∀x:Fin 64,Packed.check 3 zT03 zT04 (896+x.val)=true:=by decide +kernel
theorem B3T15:∀x:Fin 64,Packed.check 3 zT03 zT04 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
