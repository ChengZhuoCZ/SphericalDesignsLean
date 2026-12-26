import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z01
import SphericalDesigns.PolarFFT954.Z02
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B1F0:∀x:Fin 64,Packed.check 1 zF01 zF02 (0+x.val)=true:=by decide +kernel
theorem B1F1:∀x:Fin 64,Packed.check 1 zF01 zF02 (64+x.val)=true:=by decide +kernel
theorem B1F2:∀x:Fin 64,Packed.check 1 zF01 zF02 (128+x.val)=true:=by decide +kernel
theorem B1F3:∀x:Fin 64,Packed.check 1 zF01 zF02 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
