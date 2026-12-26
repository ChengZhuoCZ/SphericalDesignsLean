import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z08
import SphericalDesigns.PolarFFT954.Z09
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B8F0:∀x:Fin 64,Packed.check 8 zF08 zF09 (0+x.val)=true:=by decide +kernel
theorem B8F1:∀x:Fin 64,Packed.check 8 zF08 zF09 (64+x.val)=true:=by decide +kernel
theorem B8F2:∀x:Fin 64,Packed.check 8 zF08 zF09 (128+x.val)=true:=by decide +kernel
theorem B8F3:∀x:Fin 64,Packed.check 8 zF08 zF09 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
