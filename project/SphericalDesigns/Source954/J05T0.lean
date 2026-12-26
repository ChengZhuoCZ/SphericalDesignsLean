import SphericalDesigns.Source954.Z05
import SphericalDesigns.Source954.Z06
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_T05p0:∀x:Fin 64,Packed.check 5 zT05 zT06 (0+x.val)=true:=by decide +kernel
theorem butterfly_T05p1:∀x:Fin 64,Packed.check 5 zT05 zT06 (64+x.val)=true:=by decide +kernel
theorem butterfly_T05p2:∀x:Fin 64,Packed.check 5 zT05 zT06 (128+x.val)=true:=by decide +kernel
theorem butterfly_T05p3:∀x:Fin 64,Packed.check 5 zT05 zT06 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
