import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z05
import SphericalDesigns.PolarFFT954.Z06
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B5T4:∀x:Fin 64,Packed.check 5 zT05 zT06 (256+x.val)=true:=by decide +kernel
theorem B5T5:∀x:Fin 64,Packed.check 5 zT05 zT06 (320+x.val)=true:=by decide +kernel
theorem B5T6:∀x:Fin 64,Packed.check 5 zT05 zT06 (384+x.val)=true:=by decide +kernel
theorem B5T7:∀x:Fin 64,Packed.check 5 zT05 zT06 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
