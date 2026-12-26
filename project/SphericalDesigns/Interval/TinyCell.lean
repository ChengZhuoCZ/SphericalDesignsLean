import SphericalDesigns.Interval.LastBlock313ChunkDefs
namespace SphereCert.Support.Seed313.Endpoint.LastBlock.F313

set_option maxRecDepth 40000
def TinyCell (j q:Nat):Prop:=∀u:Fin 4,∀i:Fin 21,
  inside (center ((j*16+q*4+u.val)%652) i) (rowForCheck ((j*16+q*4+u.val)%652) i)
instance (j q:Nat):Decidable (TinyCell j q):=by unfold TinyCell;infer_instance

theorem joinTiny (j:Nat) (h0:TinyCell j 0)(h1:TinyCell j 1)
   (h2:TinyCell j 2)(h3:TinyCell j 3):CellChunk j:=by
  intro u i
  have choice:∀q, q<4→TinyCell j q:=by
    intro q h
    rcases (show q=0 ∨ q=1 ∨ q=2 ∨ q=3 by omega) with e|e|e|e
    · subst q;exact h0
    · subst q;exact h1
    · subst q;exact h2
    · subst q;exact h3
  have b:=u.isLt
  let k:Fin 4:=⟨u.val%4,by omega⟩
  have a:=choice (u.val/4) (by omega) k i
  have z:j*16+u.val/4*4+k.val=j*16+u.val:=by dsimp[k];omega
  rwa[z] at a
end SphereCert.Support.Seed313.Endpoint.LastBlock.F313
