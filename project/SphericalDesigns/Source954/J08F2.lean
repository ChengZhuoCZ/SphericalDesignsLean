import SphericalDesigns.Source954.Z08
import SphericalDesigns.Source954.Z09
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F08p8:∀x:Fin 64,Packed.check 8 zF08 zF09 (512+x.val)=true:=by decide +kernel
theorem butterfly_F08p9:∀x:Fin 64,Packed.check 8 zF08 zF09 (576+x.val)=true:=by decide +kernel
theorem butterfly_F08p10:∀x:Fin 64,Packed.check 8 zF08 zF09 (640+x.val)=true:=by decide +kernel
theorem butterfly_F08p11:∀x:Fin 64,Packed.check 8 zF08 zF09 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
