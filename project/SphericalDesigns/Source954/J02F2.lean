import SphericalDesigns.Source954.Z02
import SphericalDesigns.Source954.Z03
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F02p8:∀x:Fin 64,Packed.check 2 zF02 zF03 (512+x.val)=true:=by decide +kernel
theorem butterfly_F02p9:∀x:Fin 64,Packed.check 2 zF02 zF03 (576+x.val)=true:=by decide +kernel
theorem butterfly_F02p10:∀x:Fin 64,Packed.check 2 zF02 zF03 (640+x.val)=true:=by decide +kernel
theorem butterfly_F02p11:∀x:Fin 64,Packed.check 2 zF02 zF03 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
