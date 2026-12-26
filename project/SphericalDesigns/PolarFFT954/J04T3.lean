import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z04
import SphericalDesigns.PolarFFT954.Z05
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B4T12:∀x:Fin 64,Packed.check 4 zT04 zT05 (768+x.val)=true:=by decide +kernel
theorem B4T13:∀x:Fin 64,Packed.check 4 zT04 zT05 (832+x.val)=true:=by decide +kernel
theorem B4T14:∀x:Fin 64,Packed.check 4 zT04 zT05 (896+x.val)=true:=by decide +kernel
theorem B4T15:∀x:Fin 64,Packed.check 4 zT04 zT05 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
