import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z06
import SphericalDesigns.PolarFFT954.Z07
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B6F4:∀x:Fin 64,Packed.check 6 zF06 zF07 (256+x.val)=true:=by decide +kernel
theorem B6F5:∀x:Fin 64,Packed.check 6 zF06 zF07 (320+x.val)=true:=by decide +kernel
theorem B6F6:∀x:Fin 64,Packed.check 6 zF06 zF07 (384+x.val)=true:=by decide +kernel
theorem B6F7:∀x:Fin 64,Packed.check 6 zF06 zF07 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
