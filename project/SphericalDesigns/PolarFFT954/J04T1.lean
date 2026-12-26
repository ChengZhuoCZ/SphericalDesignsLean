import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z04
import SphericalDesigns.PolarFFT954.Z05
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B4T4:∀x:Fin 64,Packed.check 4 zT04 zT05 (256+x.val)=true:=by decide +kernel
theorem B4T5:∀x:Fin 64,Packed.check 4 zT04 zT05 (320+x.val)=true:=by decide +kernel
theorem B4T6:∀x:Fin 64,Packed.check 4 zT04 zT05 (384+x.val)=true:=by decide +kernel
theorem B4T7:∀x:Fin 64,Packed.check 4 zT04 zT05 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
