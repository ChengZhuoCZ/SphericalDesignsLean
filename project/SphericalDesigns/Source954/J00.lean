import SphericalDesigns.Source954.Inputs
import SphericalDesigns.Source954.Z01
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F00:∀j:Fin 1024,Packed.check 0 rawF zF01 j.val=true:=by decide +kernel
theorem butterfly_T00:∀j:Fin 1024,Packed.check 0 rawT zT01 j.val=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
