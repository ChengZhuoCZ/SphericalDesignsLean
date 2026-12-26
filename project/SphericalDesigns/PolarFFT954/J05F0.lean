import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z05
import SphericalDesigns.PolarFFT954.Z06
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B5F0:∀x:Fin 64,Packed.check 5 zF05 zF06 (0+x.val)=true:=by decide +kernel
theorem B5F1:∀x:Fin 64,Packed.check 5 zF05 zF06 (64+x.val)=true:=by decide +kernel
theorem B5F2:∀x:Fin 64,Packed.check 5 zF05 zF06 (128+x.val)=true:=by decide +kernel
theorem B5F3:∀x:Fin 64,Packed.check 5 zF05 zF06 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
