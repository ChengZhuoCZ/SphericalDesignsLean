import SphericalDesigns.LatitudeDC.RootData
namespace SphericalDesigns.Construction.BoxFFT.DC
set_option maxHeartbeats 0
set_option maxRecDepth 60000
theorem rot16: ∀j:Fin 32,testR (512+j.val)=true:=by decide +kernel
theorem rot17: ∀j:Fin 32,testR (544+j.val)=true:=by decide +kernel
theorem rot18: ∀j:Fin 32,testR (576+j.val)=true:=by decide +kernel
theorem rot19: ∀j:Fin 32,testR (608+j.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.DC
