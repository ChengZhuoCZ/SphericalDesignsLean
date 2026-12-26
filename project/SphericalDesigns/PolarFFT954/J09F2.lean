import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z09
import SphericalDesigns.PolarFFT954.Z10
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B9F8:∀x:Fin 64,Packed.check 9 zF09 zF10 (512+x.val)=true:=by decide +kernel
theorem B9F9:∀x:Fin 64,Packed.check 9 zF09 zF10 (576+x.val)=true:=by decide +kernel
theorem B9F10:∀x:Fin 64,Packed.check 9 zF09 zF10 (640+x.val)=true:=by decide +kernel
theorem B9F11:∀x:Fin 64,Packed.check 9 zF09 zF10 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
