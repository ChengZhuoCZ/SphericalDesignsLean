import SphericalDesigns.Source954.Z01
import SphericalDesigns.Source954.Z02
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_T01p8:∀x:Fin 64,Packed.check 1 zT01 zT02 (512+x.val)=true:=by decide +kernel
theorem butterfly_T01p9:∀x:Fin 64,Packed.check 1 zT01 zT02 (576+x.val)=true:=by decide +kernel
theorem butterfly_T01p10:∀x:Fin 64,Packed.check 1 zT01 zT02 (640+x.val)=true:=by decide +kernel
theorem butterfly_T01p11:∀x:Fin 64,Packed.check 1 zT01 zT02 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
