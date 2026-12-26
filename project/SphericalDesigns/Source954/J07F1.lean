import SphericalDesigns.Source954.Z07
import SphericalDesigns.Source954.Z08
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F07p4:∀x:Fin 64,Packed.check 7 zF07 zF08 (256+x.val)=true:=by decide +kernel
theorem butterfly_F07p5:∀x:Fin 64,Packed.check 7 zF07 zF08 (320+x.val)=true:=by decide +kernel
theorem butterfly_F07p6:∀x:Fin 64,Packed.check 7 zF07 zF08 (384+x.val)=true:=by decide +kernel
theorem butterfly_F07p7:∀x:Fin 64,Packed.check 7 zF07 zF08 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
