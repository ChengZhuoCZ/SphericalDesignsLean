import SphericalDesigns.Source954.Z03
import SphericalDesigns.Source954.Z04
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_T03p0:∀x:Fin 64,Packed.check 3 zT03 zT04 (0+x.val)=true:=by decide +kernel
theorem butterfly_T03p1:∀x:Fin 64,Packed.check 3 zT03 zT04 (64+x.val)=true:=by decide +kernel
theorem butterfly_T03p2:∀x:Fin 64,Packed.check 3 zT03 zT04 (128+x.val)=true:=by decide +kernel
theorem butterfly_T03p3:∀x:Fin 64,Packed.check 3 zT03 zT04 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
