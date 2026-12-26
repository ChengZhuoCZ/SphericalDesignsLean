import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z06
import SphericalDesigns.PolarFFT954.Z07
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B6T4:∀x:Fin 64,Packed.check 6 zT06 zT07 (256+x.val)=true:=by decide +kernel
theorem B6T5:∀x:Fin 64,Packed.check 6 zT06 zT07 (320+x.val)=true:=by decide +kernel
theorem B6T6:∀x:Fin 64,Packed.check 6 zT06 zT07 (384+x.val)=true:=by decide +kernel
theorem B6T7:∀x:Fin 64,Packed.check 6 zT06 zT07 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
