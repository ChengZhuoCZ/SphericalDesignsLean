import SphericalDesigns.Source954.Z04
import SphericalDesigns.Source954.Z05
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_T04p0:∀x:Fin 64,Packed.check 4 zT04 zT05 (0+x.val)=true:=by decide +kernel
theorem butterfly_T04p1:∀x:Fin 64,Packed.check 4 zT04 zT05 (64+x.val)=true:=by decide +kernel
theorem butterfly_T04p2:∀x:Fin 64,Packed.check 4 zT04 zT05 (128+x.val)=true:=by decide +kernel
theorem butterfly_T04p3:∀x:Fin 64,Packed.check 4 zT04 zT05 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
