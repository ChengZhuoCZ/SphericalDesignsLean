import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z07
import SphericalDesigns.PolarFFT954.Z08
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B7F0:∀x:Fin 64,Packed.check 7 zF07 zF08 (0+x.val)=true:=by decide +kernel
theorem B7F1:∀x:Fin 64,Packed.check 7 zF07 zF08 (64+x.val)=true:=by decide +kernel
theorem B7F2:∀x:Fin 64,Packed.check 7 zF07 zF08 (128+x.val)=true:=by decide +kernel
theorem B7F3:∀x:Fin 64,Packed.check 7 zF07 zF08 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
