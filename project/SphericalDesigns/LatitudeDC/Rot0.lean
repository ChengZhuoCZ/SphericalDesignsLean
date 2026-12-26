import SphericalDesigns.LatitudeDC.RootData
namespace SphericalDesigns.Construction.BoxFFT.DC
set_option maxHeartbeats 0
set_option maxRecDepth 60000
theorem rot00: ∀j:Fin 32,testR (0+j.val)=true:=by decide +kernel
theorem rot01: ∀j:Fin 32,testR (32+j.val)=true:=by decide +kernel
theorem rot02: ∀j:Fin 32,testR (64+j.val)=true:=by decide +kernel
theorem rot03: ∀j:Fin 32,testR (96+j.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.DC
