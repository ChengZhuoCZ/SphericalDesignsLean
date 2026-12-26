import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z07
import SphericalDesigns.PolarFFT954.Z08
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B7F8:∀x:Fin 64,Packed.check 7 zF07 zF08 (512+x.val)=true:=by decide +kernel
theorem B7F9:∀x:Fin 64,Packed.check 7 zF07 zF08 (576+x.val)=true:=by decide +kernel
theorem B7F10:∀x:Fin 64,Packed.check 7 zF07 zF08 (640+x.val)=true:=by decide +kernel
theorem B7F11:∀x:Fin 64,Packed.check 7 zF07 zF08 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
