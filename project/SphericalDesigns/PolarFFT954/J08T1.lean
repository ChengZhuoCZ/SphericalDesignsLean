import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z08
import SphericalDesigns.PolarFFT954.Z09
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B8T4:∀x:Fin 64,Packed.check 8 zT08 zT09 (256+x.val)=true:=by decide +kernel
theorem B8T5:∀x:Fin 64,Packed.check 8 zT08 zT09 (320+x.val)=true:=by decide +kernel
theorem B8T6:∀x:Fin 64,Packed.check 8 zT08 zT09 (384+x.val)=true:=by decide +kernel
theorem B8T7:∀x:Fin 64,Packed.check 8 zT08 zT09 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
