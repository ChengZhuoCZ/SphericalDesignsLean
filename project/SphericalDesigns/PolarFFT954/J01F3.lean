import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z01
import SphericalDesigns.PolarFFT954.Z02
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B1F12:∀x:Fin 64,Packed.check 1 zF01 zF02 (768+x.val)=true:=by decide +kernel
theorem B1F13:∀x:Fin 64,Packed.check 1 zF01 zF02 (832+x.val)=true:=by decide +kernel
theorem B1F14:∀x:Fin 64,Packed.check 1 zF01 zF02 (896+x.val)=true:=by decide +kernel
theorem B1F15:∀x:Fin 64,Packed.check 1 zF01 zF02 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
