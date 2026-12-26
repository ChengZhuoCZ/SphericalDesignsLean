import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z09
import SphericalDesigns.PolarFFT954.Z10
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B9T4:∀x:Fin 64,Packed.check 9 zT09 zT10 (256+x.val)=true:=by decide +kernel
theorem B9T5:∀x:Fin 64,Packed.check 9 zT09 zT10 (320+x.val)=true:=by decide +kernel
theorem B9T6:∀x:Fin 64,Packed.check 9 zT09 zT10 (384+x.val)=true:=by decide +kernel
theorem B9T7:∀x:Fin 64,Packed.check 9 zT09 zT10 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
