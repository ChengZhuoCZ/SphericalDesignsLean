import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z05
import SphericalDesigns.PolarFFT954.Z06
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B5T8:∀x:Fin 64,Packed.check 5 zT05 zT06 (512+x.val)=true:=by decide +kernel
theorem B5T9:∀x:Fin 64,Packed.check 5 zT05 zT06 (576+x.val)=true:=by decide +kernel
theorem B5T10:∀x:Fin 64,Packed.check 5 zT05 zT06 (640+x.val)=true:=by decide +kernel
theorem B5T11:∀x:Fin 64,Packed.check 5 zT05 zT06 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
