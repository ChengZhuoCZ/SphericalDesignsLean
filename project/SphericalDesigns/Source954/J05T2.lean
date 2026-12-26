import SphericalDesigns.Source954.Z05
import SphericalDesigns.Source954.Z06
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_T05p8:∀x:Fin 64,Packed.check 5 zT05 zT06 (512+x.val)=true:=by decide +kernel
theorem butterfly_T05p9:∀x:Fin 64,Packed.check 5 zT05 zT06 (576+x.val)=true:=by decide +kernel
theorem butterfly_T05p10:∀x:Fin 64,Packed.check 5 zT05 zT06 (640+x.val)=true:=by decide +kernel
theorem butterfly_T05p11:∀x:Fin 64,Packed.check 5 zT05 zT06 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
