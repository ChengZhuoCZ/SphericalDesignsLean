import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z03
import SphericalDesigns.PolarFFT954.Z04
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B3T0:∀x:Fin 64,Packed.check 3 zT03 zT04 (0+x.val)=true:=by decide +kernel
theorem B3T1:∀x:Fin 64,Packed.check 3 zT03 zT04 (64+x.val)=true:=by decide +kernel
theorem B3T2:∀x:Fin 64,Packed.check 3 zT03 zT04 (128+x.val)=true:=by decide +kernel
theorem B3T3:∀x:Fin 64,Packed.check 3 zT03 zT04 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
