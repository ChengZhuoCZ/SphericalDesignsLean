import SphericalDesigns.LatitudeDC.Data
namespace SphericalDesigns.Construction.BoxFFT.DC
set_option maxRecDepth 90000 in
set_option maxHeartbeats 0 in
theorem leaf27 : ∀i:Fin 32, guard (864+i.val)=true :=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.DC
