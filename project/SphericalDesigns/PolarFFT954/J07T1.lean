import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z07
import SphericalDesigns.PolarFFT954.Z08
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B7T4:∀x:Fin 64,Packed.check 7 zT07 zT08 (256+x.val)=true:=by decide +kernel
theorem B7T5:∀x:Fin 64,Packed.check 7 zT07 zT08 (320+x.val)=true:=by decide +kernel
theorem B7T6:∀x:Fin 64,Packed.check 7 zT07 zT08 (384+x.val)=true:=by decide +kernel
theorem B7T7:∀x:Fin 64,Packed.check 7 zT07 zT08 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
