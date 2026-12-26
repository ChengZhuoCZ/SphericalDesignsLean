import SphericalDesigns.LatitudeDC.RootData
namespace SphericalDesigns.Construction.BoxFFT.DC
set_option maxHeartbeats 0
set_option maxRecDepth 60000
theorem rot12: ∀j:Fin 32,testR (384+j.val)=true:=by decide +kernel
theorem rot13: ∀j:Fin 32,testR (416+j.val)=true:=by decide +kernel
theorem rot14: ∀j:Fin 32,testR (448+j.val)=true:=by decide +kernel
theorem rot15: ∀j:Fin 32,testR (480+j.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.DC
