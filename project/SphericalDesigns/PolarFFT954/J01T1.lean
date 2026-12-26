import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z01
import SphericalDesigns.PolarFFT954.Z02
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B1T4:∀x:Fin 64,Packed.check 1 zT01 zT02 (256+x.val)=true:=by decide +kernel
theorem B1T5:∀x:Fin 64,Packed.check 1 zT01 zT02 (320+x.val)=true:=by decide +kernel
theorem B1T6:∀x:Fin 64,Packed.check 1 zT01 zT02 (384+x.val)=true:=by decide +kernel
theorem B1T7:∀x:Fin 64,Packed.check 1 zT01 zT02 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
