import SphericalDesigns.Source954.Z09
import SphericalDesigns.Source954.Z10
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F09p8:∀x:Fin 64,Packed.check 9 zF09 zF10 (512+x.val)=true:=by decide +kernel
theorem butterfly_F09p9:∀x:Fin 64,Packed.check 9 zF09 zF10 (576+x.val)=true:=by decide +kernel
theorem butterfly_F09p10:∀x:Fin 64,Packed.check 9 zF09 zF10 (640+x.val)=true:=by decide +kernel
theorem butterfly_F09p11:∀x:Fin 64,Packed.check 9 zF09 zF10 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
