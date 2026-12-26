import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z09
import SphericalDesigns.PolarFFT954.Z10
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B9F12:∀x:Fin 64,Packed.check 9 zF09 zF10 (768+x.val)=true:=by decide +kernel
theorem B9F13:∀x:Fin 64,Packed.check 9 zF09 zF10 (832+x.val)=true:=by decide +kernel
theorem B9F14:∀x:Fin 64,Packed.check 9 zF09 zF10 (896+x.val)=true:=by decide +kernel
theorem B9F15:∀x:Fin 64,Packed.check 9 zF09 zF10 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
