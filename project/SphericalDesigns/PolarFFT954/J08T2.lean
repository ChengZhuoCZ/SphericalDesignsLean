import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z08
import SphericalDesigns.PolarFFT954.Z09
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B8T8:∀x:Fin 64,Packed.check 8 zT08 zT09 (512+x.val)=true:=by decide +kernel
theorem B8T9:∀x:Fin 64,Packed.check 8 zT08 zT09 (576+x.val)=true:=by decide +kernel
theorem B8T10:∀x:Fin 64,Packed.check 8 zT08 zT09 (640+x.val)=true:=by decide +kernel
theorem B8T11:∀x:Fin 64,Packed.check 8 zT08 zT09 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
