import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z09
import SphericalDesigns.PolarFFT954.Z10
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B9T8:∀x:Fin 64,Packed.check 9 zT09 zT10 (512+x.val)=true:=by decide +kernel
theorem B9T9:∀x:Fin 64,Packed.check 9 zT09 zT10 (576+x.val)=true:=by decide +kernel
theorem B9T10:∀x:Fin 64,Packed.check 9 zT09 zT10 (640+x.val)=true:=by decide +kernel
theorem B9T11:∀x:Fin 64,Packed.check 9 zT09 zT10 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
