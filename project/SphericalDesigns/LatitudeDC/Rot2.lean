import SphericalDesigns.LatitudeDC.RootData
namespace SphericalDesigns.Construction.BoxFFT.DC
set_option maxHeartbeats 0
set_option maxRecDepth 60000
theorem rot08: ∀j:Fin 32,testR (256+j.val)=true:=by decide +kernel
theorem rot09: ∀j:Fin 32,testR (288+j.val)=true:=by decide +kernel
theorem rot10: ∀j:Fin 32,testR (320+j.val)=true:=by decide +kernel
theorem rot11: ∀j:Fin 32,testR (352+j.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.DC
