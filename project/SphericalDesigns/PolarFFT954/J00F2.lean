import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.BaseWords
import SphericalDesigns.PolarFFT954.Z01
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B0F8:∀x:Fin 64,Packed.check 0 packedF zF01 (512+x.val)=true:=by decide +kernel
theorem B0F9:∀x:Fin 64,Packed.check 0 packedF zF01 (576+x.val)=true:=by decide +kernel
theorem B0F10:∀x:Fin 64,Packed.check 0 packedF zF01 (640+x.val)=true:=by decide +kernel
theorem B0F11:∀x:Fin 64,Packed.check 0 packedF zF01 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
