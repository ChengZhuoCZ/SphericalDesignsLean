import SphericalDesigns.Source954.Z08
import SphericalDesigns.Source954.Z09
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_T08p4:∀x:Fin 64,Packed.check 8 zT08 zT09 (256+x.val)=true:=by decide +kernel
theorem butterfly_T08p5:∀x:Fin 64,Packed.check 8 zT08 zT09 (320+x.val)=true:=by decide +kernel
theorem butterfly_T08p6:∀x:Fin 64,Packed.check 8 zT08 zT09 (384+x.val)=true:=by decide +kernel
theorem butterfly_T08p7:∀x:Fin 64,Packed.check 8 zT08 zT09 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
