import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z09
import SphericalDesigns.PolarFFT954.Z10
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B9T0:∀x:Fin 64,Packed.check 9 zT09 zT10 (0+x.val)=true:=by decide +kernel
theorem B9T1:∀x:Fin 64,Packed.check 9 zT09 zT10 (64+x.val)=true:=by decide +kernel
theorem B9T2:∀x:Fin 64,Packed.check 9 zT09 zT10 (128+x.val)=true:=by decide +kernel
theorem B9T3:∀x:Fin 64,Packed.check 9 zT09 zT10 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
