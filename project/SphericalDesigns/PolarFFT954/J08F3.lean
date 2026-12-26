import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z08
import SphericalDesigns.PolarFFT954.Z09
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B8F12:∀x:Fin 64,Packed.check 8 zF08 zF09 (768+x.val)=true:=by decide +kernel
theorem B8F13:∀x:Fin 64,Packed.check 8 zF08 zF09 (832+x.val)=true:=by decide +kernel
theorem B8F14:∀x:Fin 64,Packed.check 8 zF08 zF09 (896+x.val)=true:=by decide +kernel
theorem B8F15:∀x:Fin 64,Packed.check 8 zF08 zF09 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
