import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.BaseWords
import SphericalDesigns.PolarFFT954.Z01
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B0F4:∀x:Fin 64,Packed.check 0 packedF zF01 (256+x.val)=true:=by decide +kernel
theorem B0F5:∀x:Fin 64,Packed.check 0 packedF zF01 (320+x.val)=true:=by decide +kernel
theorem B0F6:∀x:Fin 64,Packed.check 0 packedF zF01 (384+x.val)=true:=by decide +kernel
theorem B0F7:∀x:Fin 64,Packed.check 0 packedF zF01 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
