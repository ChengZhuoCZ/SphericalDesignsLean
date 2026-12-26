import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z06
import SphericalDesigns.PolarFFT954.Z07
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B6F0:∀x:Fin 64,Packed.check 6 zF06 zF07 (0+x.val)=true:=by decide +kernel
theorem B6F1:∀x:Fin 64,Packed.check 6 zF06 zF07 (64+x.val)=true:=by decide +kernel
theorem B6F2:∀x:Fin 64,Packed.check 6 zF06 zF07 (128+x.val)=true:=by decide +kernel
theorem B6F3:∀x:Fin 64,Packed.check 6 zF06 zF07 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
