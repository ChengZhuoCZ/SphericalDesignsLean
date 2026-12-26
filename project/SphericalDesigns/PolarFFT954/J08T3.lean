import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z08
import SphericalDesigns.PolarFFT954.Z09
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B8T12:∀x:Fin 64,Packed.check 8 zT08 zT09 (768+x.val)=true:=by decide +kernel
theorem B8T13:∀x:Fin 64,Packed.check 8 zT08 zT09 (832+x.val)=true:=by decide +kernel
theorem B8T14:∀x:Fin 64,Packed.check 8 zT08 zT09 (896+x.val)=true:=by decide +kernel
theorem B8T15:∀x:Fin 64,Packed.check 8 zT08 zT09 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
