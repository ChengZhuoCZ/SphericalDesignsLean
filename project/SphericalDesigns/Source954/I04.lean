import SphericalDesigns.Source954.Inputs
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxRecDepth 262144 in
set_option maxHeartbeats 0 in
theorem inputs04:∀i:Fin 32,ok (128+i.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
