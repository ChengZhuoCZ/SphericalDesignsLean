import SphericalDesigns.Source954.Z05
import SphericalDesigns.Source954.Z06
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F05p0:∀x:Fin 64,Packed.check 5 zF05 zF06 (0+x.val)=true:=by decide +kernel
theorem butterfly_F05p1:∀x:Fin 64,Packed.check 5 zF05 zF06 (64+x.val)=true:=by decide +kernel
theorem butterfly_F05p2:∀x:Fin 64,Packed.check 5 zF05 zF06 (128+x.val)=true:=by decide +kernel
theorem butterfly_F05p3:∀x:Fin 64,Packed.check 5 zF05 zF06 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
