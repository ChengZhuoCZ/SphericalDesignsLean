import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z05
import SphericalDesigns.PolarFFT954.Z06
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B5T0:∀x:Fin 64,Packed.check 5 zT05 zT06 (0+x.val)=true:=by decide +kernel
theorem B5T1:∀x:Fin 64,Packed.check 5 zT05 zT06 (64+x.val)=true:=by decide +kernel
theorem B5T2:∀x:Fin 64,Packed.check 5 zT05 zT06 (128+x.val)=true:=by decide +kernel
theorem B5T3:∀x:Fin 64,Packed.check 5 zT05 zT06 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
