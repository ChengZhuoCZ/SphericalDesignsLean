import SphericalDesigns.LatitudeDC.RootData
namespace SphericalDesigns.Construction.BoxFFT.DC
set_option maxHeartbeats 0
set_option maxRecDepth 60000
theorem rot28: ∀j:Fin 32,testR (896+j.val)=true:=by decide +kernel
theorem rot29: ∀j:Fin 32,testR (928+j.val)=true:=by decide +kernel
theorem rot30: ∀j:Fin 32,testR (960+j.val)=true:=by decide +kernel
theorem rot31: ∀j:Fin 32,testR (992+j.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.DC
