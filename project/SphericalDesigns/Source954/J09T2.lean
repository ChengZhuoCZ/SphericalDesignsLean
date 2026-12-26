import SphericalDesigns.Source954.Z09
import SphericalDesigns.Source954.Z10
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_T09p8:∀x:Fin 64,Packed.check 9 zT09 zT10 (512+x.val)=true:=by decide +kernel
theorem butterfly_T09p9:∀x:Fin 64,Packed.check 9 zT09 zT10 (576+x.val)=true:=by decide +kernel
theorem butterfly_T09p10:∀x:Fin 64,Packed.check 9 zT09 zT10 (640+x.val)=true:=by decide +kernel
theorem butterfly_T09p11:∀x:Fin 64,Packed.check 9 zT09 zT10 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
