import SphericalDesigns.Source954.Z04
import SphericalDesigns.Source954.Z05
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_T04p8:∀x:Fin 64,Packed.check 4 zT04 zT05 (512+x.val)=true:=by decide +kernel
theorem butterfly_T04p9:∀x:Fin 64,Packed.check 4 zT04 zT05 (576+x.val)=true:=by decide +kernel
theorem butterfly_T04p10:∀x:Fin 64,Packed.check 4 zT04 zT05 (640+x.val)=true:=by decide +kernel
theorem butterfly_T04p11:∀x:Fin 64,Packed.check 4 zT04 zT05 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
