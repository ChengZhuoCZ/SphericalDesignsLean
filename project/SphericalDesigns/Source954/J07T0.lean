import SphericalDesigns.Source954.Z07
import SphericalDesigns.Source954.Z08
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_T07p0:∀x:Fin 64,Packed.check 7 zT07 zT08 (0+x.val)=true:=by decide +kernel
theorem butterfly_T07p1:∀x:Fin 64,Packed.check 7 zT07 zT08 (64+x.val)=true:=by decide +kernel
theorem butterfly_T07p2:∀x:Fin 64,Packed.check 7 zT07 zT08 (128+x.val)=true:=by decide +kernel
theorem butterfly_T07p3:∀x:Fin 64,Packed.check 7 zT07 zT08 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
