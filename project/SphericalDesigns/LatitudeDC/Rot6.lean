import SphericalDesigns.LatitudeDC.RootData
namespace SphericalDesigns.Construction.BoxFFT.DC
set_option maxHeartbeats 0
set_option maxRecDepth 60000
theorem rot24: ∀j:Fin 32,testR (768+j.val)=true:=by decide +kernel
theorem rot25: ∀j:Fin 32,testR (800+j.val)=true:=by decide +kernel
theorem rot26: ∀j:Fin 32,testR (832+j.val)=true:=by decide +kernel
theorem rot27: ∀j:Fin 32,testR (864+j.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.DC
