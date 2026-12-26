import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z03
import SphericalDesigns.PolarFFT954.Z04
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B3T8:∀x:Fin 64,Packed.check 3 zT03 zT04 (512+x.val)=true:=by decide +kernel
theorem B3T9:∀x:Fin 64,Packed.check 3 zT03 zT04 (576+x.val)=true:=by decide +kernel
theorem B3T10:∀x:Fin 64,Packed.check 3 zT03 zT04 (640+x.val)=true:=by decide +kernel
theorem B3T11:∀x:Fin 64,Packed.check 3 zT03 zT04 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
