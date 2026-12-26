import SphericalDesigns.Source954.Z03
import SphericalDesigns.Source954.Z04
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_T03p8:∀x:Fin 64,Packed.check 3 zT03 zT04 (512+x.val)=true:=by decide +kernel
theorem butterfly_T03p9:∀x:Fin 64,Packed.check 3 zT03 zT04 (576+x.val)=true:=by decide +kernel
theorem butterfly_T03p10:∀x:Fin 64,Packed.check 3 zT03 zT04 (640+x.val)=true:=by decide +kernel
theorem butterfly_T03p11:∀x:Fin 64,Packed.check 3 zT03 zT04 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
