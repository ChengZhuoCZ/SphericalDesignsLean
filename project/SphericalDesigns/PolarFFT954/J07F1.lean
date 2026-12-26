import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z07
import SphericalDesigns.PolarFFT954.Z08
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B7F4:∀x:Fin 64,Packed.check 7 zF07 zF08 (256+x.val)=true:=by decide +kernel
theorem B7F5:∀x:Fin 64,Packed.check 7 zF07 zF08 (320+x.val)=true:=by decide +kernel
theorem B7F6:∀x:Fin 64,Packed.check 7 zF07 zF08 (384+x.val)=true:=by decide +kernel
theorem B7F7:∀x:Fin 64,Packed.check 7 zF07 zF08 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
