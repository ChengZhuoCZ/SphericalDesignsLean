import SphericalDesigns.LatitudeDC.RootData
namespace SphericalDesigns.Construction.BoxFFT.DC
set_option maxHeartbeats 0
set_option maxRecDepth 60000
theorem rot20: ∀j:Fin 32,testR (640+j.val)=true:=by decide +kernel
theorem rot21: ∀j:Fin 32,testR (672+j.val)=true:=by decide +kernel
theorem rot22: ∀j:Fin 32,testR (704+j.val)=true:=by decide +kernel
theorem rot23: ∀j:Fin 32,testR (736+j.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.DC
