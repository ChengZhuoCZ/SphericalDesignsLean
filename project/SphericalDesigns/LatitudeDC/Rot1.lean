import SphericalDesigns.LatitudeDC.RootData
namespace SphericalDesigns.Construction.BoxFFT.DC
set_option maxHeartbeats 0
set_option maxRecDepth 60000
theorem rot04: ∀j:Fin 32,testR (128+j.val)=true:=by decide +kernel
theorem rot05: ∀j:Fin 32,testR (160+j.val)=true:=by decide +kernel
theorem rot06: ∀j:Fin 32,testR (192+j.val)=true:=by decide +kernel
theorem rot07: ∀j:Fin 32,testR (224+j.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.DC
