import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z02
import SphericalDesigns.PolarFFT954.Z03
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B2F0:∀x:Fin 64,Packed.check 2 zF02 zF03 (0+x.val)=true:=by decide +kernel
theorem B2F1:∀x:Fin 64,Packed.check 2 zF02 zF03 (64+x.val)=true:=by decide +kernel
theorem B2F2:∀x:Fin 64,Packed.check 2 zF02 zF03 (128+x.val)=true:=by decide +kernel
theorem B2F3:∀x:Fin 64,Packed.check 2 zF02 zF03 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
