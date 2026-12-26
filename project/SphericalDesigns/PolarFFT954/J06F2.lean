import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z06
import SphericalDesigns.PolarFFT954.Z07
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B6F8:∀x:Fin 64,Packed.check 6 zF06 zF07 (512+x.val)=true:=by decide +kernel
theorem B6F9:∀x:Fin 64,Packed.check 6 zF06 zF07 (576+x.val)=true:=by decide +kernel
theorem B6F10:∀x:Fin 64,Packed.check 6 zF06 zF07 (640+x.val)=true:=by decide +kernel
theorem B6F11:∀x:Fin 64,Packed.check 6 zF06 zF07 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
