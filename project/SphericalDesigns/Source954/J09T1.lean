import SphericalDesigns.Source954.Z09
import SphericalDesigns.Source954.Z10
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_T09p4:∀x:Fin 64,Packed.check 9 zT09 zT10 (256+x.val)=true:=by decide +kernel
theorem butterfly_T09p5:∀x:Fin 64,Packed.check 9 zT09 zT10 (320+x.val)=true:=by decide +kernel
theorem butterfly_T09p6:∀x:Fin 64,Packed.check 9 zT09 zT10 (384+x.val)=true:=by decide +kernel
theorem butterfly_T09p7:∀x:Fin 64,Packed.check 9 zT09 zT10 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
