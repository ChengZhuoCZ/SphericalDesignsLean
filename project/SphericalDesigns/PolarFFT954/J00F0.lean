import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.BaseWords
import SphericalDesigns.PolarFFT954.Z01
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B0F0:∀x:Fin 64,Packed.check 0 packedF zF01 (0+x.val)=true:=by decide +kernel
theorem B0F1:∀x:Fin 64,Packed.check 0 packedF zF01 (64+x.val)=true:=by decide +kernel
theorem B0F2:∀x:Fin 64,Packed.check 0 packedF zF01 (128+x.val)=true:=by decide +kernel
theorem B0F3:∀x:Fin 64,Packed.check 0 packedF zF01 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
