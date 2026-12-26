import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z04
import SphericalDesigns.PolarFFT954.Z05
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B4T8:∀x:Fin 64,Packed.check 4 zT04 zT05 (512+x.val)=true:=by decide +kernel
theorem B4T9:∀x:Fin 64,Packed.check 4 zT04 zT05 (576+x.val)=true:=by decide +kernel
theorem B4T10:∀x:Fin 64,Packed.check 4 zT04 zT05 (640+x.val)=true:=by decide +kernel
theorem B4T11:∀x:Fin 64,Packed.check 4 zT04 zT05 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
