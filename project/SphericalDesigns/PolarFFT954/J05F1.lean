import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z05
import SphericalDesigns.PolarFFT954.Z06
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B5F4:∀x:Fin 64,Packed.check 5 zF05 zF06 (256+x.val)=true:=by decide +kernel
theorem B5F5:∀x:Fin 64,Packed.check 5 zF05 zF06 (320+x.val)=true:=by decide +kernel
theorem B5F6:∀x:Fin 64,Packed.check 5 zF05 zF06 (384+x.val)=true:=by decide +kernel
theorem B5F7:∀x:Fin 64,Packed.check 5 zF05 zF06 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
