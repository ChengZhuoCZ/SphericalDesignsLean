import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z01
import SphericalDesigns.PolarFFT954.Z02
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B1T0:∀x:Fin 64,Packed.check 1 zT01 zT02 (0+x.val)=true:=by decide +kernel
theorem B1T1:∀x:Fin 64,Packed.check 1 zT01 zT02 (64+x.val)=true:=by decide +kernel
theorem B1T2:∀x:Fin 64,Packed.check 1 zT01 zT02 (128+x.val)=true:=by decide +kernel
theorem B1T3:∀x:Fin 64,Packed.check 1 zT01 zT02 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
