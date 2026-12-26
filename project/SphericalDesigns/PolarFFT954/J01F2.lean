import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z01
import SphericalDesigns.PolarFFT954.Z02
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B1F8:∀x:Fin 64,Packed.check 1 zF01 zF02 (512+x.val)=true:=by decide +kernel
theorem B1F9:∀x:Fin 64,Packed.check 1 zF01 zF02 (576+x.val)=true:=by decide +kernel
theorem B1F10:∀x:Fin 64,Packed.check 1 zF01 zF02 (640+x.val)=true:=by decide +kernel
theorem B1F11:∀x:Fin 64,Packed.check 1 zF01 zF02 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
