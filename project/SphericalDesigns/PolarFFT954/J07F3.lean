import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z07
import SphericalDesigns.PolarFFT954.Z08
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B7F12:∀x:Fin 64,Packed.check 7 zF07 zF08 (768+x.val)=true:=by decide +kernel
theorem B7F13:∀x:Fin 64,Packed.check 7 zF07 zF08 (832+x.val)=true:=by decide +kernel
theorem B7F14:∀x:Fin 64,Packed.check 7 zF07 zF08 (896+x.val)=true:=by decide +kernel
theorem B7F15:∀x:Fin 64,Packed.check 7 zF07 zF08 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
