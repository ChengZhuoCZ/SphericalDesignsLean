import SphericalDesigns.Source954.Z06
import SphericalDesigns.Source954.Z07
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F06p8:∀x:Fin 64,Packed.check 6 zF06 zF07 (512+x.val)=true:=by decide +kernel
theorem butterfly_F06p9:∀x:Fin 64,Packed.check 6 zF06 zF07 (576+x.val)=true:=by decide +kernel
theorem butterfly_F06p10:∀x:Fin 64,Packed.check 6 zF06 zF07 (640+x.val)=true:=by decide +kernel
theorem butterfly_F06p11:∀x:Fin 64,Packed.check 6 zF06 zF07 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
