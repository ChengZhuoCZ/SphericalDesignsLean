import SphericalDesigns.Source954.Z06
import SphericalDesigns.Source954.Z07
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_T06p0:∀x:Fin 64,Packed.check 6 zT06 zT07 (0+x.val)=true:=by decide +kernel
theorem butterfly_T06p1:∀x:Fin 64,Packed.check 6 zT06 zT07 (64+x.val)=true:=by decide +kernel
theorem butterfly_T06p2:∀x:Fin 64,Packed.check 6 zT06 zT07 (128+x.val)=true:=by decide +kernel
theorem butterfly_T06p3:∀x:Fin 64,Packed.check 6 zT06 zT07 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
