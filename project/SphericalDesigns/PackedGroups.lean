import SphericalDesigns.LatitudePackedFFT
namespace SphericalDesigns.Construction.BoxFFT.Packed
theorem decompose1024 (f:ℕ→Bool)
 (h:∀b:Fin 16,∀i:Fin 64,f (64*b.val+i.val)=true):
 ∀j:Fin 1024,f j.val=true:=by
 intro j
 let b:Fin 16:=⟨j.val/64,by omega⟩
 let i:Fin 64:=⟨j.val%64,by omega⟩
 have t:=h b i
 dsimp[b,i] at t;simpa only[show 64*(j.val/64)+j.val%64=j.val by omega] using t
end SphericalDesigns.Construction.BoxFFT.Packed
