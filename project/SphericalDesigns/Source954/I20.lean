import SphericalDesigns.Source954.Inputs
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxRecDepth 262144 in
set_option maxHeartbeats 0 in
theorem inputs20:∀i:Fin 32,ok (640+i.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954
