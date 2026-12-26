import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z07
import SphericalDesigns.PolarFFT954.Z08
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B7T8:∀x:Fin 64,Packed.check 7 zT07 zT08 (512+x.val)=true:=by decide +kernel
theorem B7T9:∀x:Fin 64,Packed.check 7 zT07 zT08 (576+x.val)=true:=by decide +kernel
theorem B7T10:∀x:Fin 64,Packed.check 7 zT07 zT08 (640+x.val)=true:=by decide +kernel
theorem B7T11:∀x:Fin 64,Packed.check 7 zT07 zT08 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
