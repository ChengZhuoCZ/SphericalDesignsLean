import SphericalDesigns.LatitudeDC.Data
namespace SphericalDesigns.Construction.BoxFFT.DC
set_option maxRecDepth 90000 in
set_option maxHeartbeats 0 in
theorem leaf23 : ∀i:Fin 32, guard (736+i.val)=true :=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.DC
