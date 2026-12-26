import SphericalDesigns.Source954.Z07
import SphericalDesigns.Source954.Z08
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F07p8:∀x:Fin 64,Packed.check 7 zF07 zF08 (512+x.val)=true:=by decide +kernel
theorem butterfly_F07p9:∀x:Fin 64,Packed.check 7 zF07 zF08 (576+x.val)=true:=by decide +kernel
theorem butterfly_F07p10:∀x:Fin 64,Packed.check 7 zF07 zF08 (640+x.val)=true:=by decide +kernel
theorem butterfly_F07p11:∀x:Fin 64,Packed.check 7 zF07 zF08 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
