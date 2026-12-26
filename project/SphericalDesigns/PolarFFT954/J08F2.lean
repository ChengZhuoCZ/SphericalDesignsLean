import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z08
import SphericalDesigns.PolarFFT954.Z09
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B8F8:∀x:Fin 64,Packed.check 8 zF08 zF09 (512+x.val)=true:=by decide +kernel
theorem B8F9:∀x:Fin 64,Packed.check 8 zF08 zF09 (576+x.val)=true:=by decide +kernel
theorem B8F10:∀x:Fin 64,Packed.check 8 zF08 zF09 (640+x.val)=true:=by decide +kernel
theorem B8F11:∀x:Fin 64,Packed.check 8 zF08 zF09 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
