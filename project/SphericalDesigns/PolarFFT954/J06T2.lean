import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z06
import SphericalDesigns.PolarFFT954.Z07
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B6T8:∀x:Fin 64,Packed.check 6 zT06 zT07 (512+x.val)=true:=by decide +kernel
theorem B6T9:∀x:Fin 64,Packed.check 6 zT06 zT07 (576+x.val)=true:=by decide +kernel
theorem B6T10:∀x:Fin 64,Packed.check 6 zT06 zT07 (640+x.val)=true:=by decide +kernel
theorem B6T11:∀x:Fin 64,Packed.check 6 zT06 zT07 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
