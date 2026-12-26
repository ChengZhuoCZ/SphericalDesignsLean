import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z09
import SphericalDesigns.PolarFFT954.Z10
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B9T12:∀x:Fin 64,Packed.check 9 zT09 zT10 (768+x.val)=true:=by decide +kernel
theorem B9T13:∀x:Fin 64,Packed.check 9 zT09 zT10 (832+x.val)=true:=by decide +kernel
theorem B9T14:∀x:Fin 64,Packed.check 9 zT09 zT10 (896+x.val)=true:=by decide +kernel
theorem B9T15:∀x:Fin 64,Packed.check 9 zT09 zT10 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
