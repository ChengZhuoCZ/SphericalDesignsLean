import SphericalDesigns.Interval.LastBlock313Entries
namespace SphereCert.Support.Seed313.Endpoint.LastBlock.F313
set_option maxHeartbeats 0
def rowForCheck (r i:ℕ):ZBox:=
  let t:=tag r
  let n:=2*t.group
  mulOut B (weight r).box (comboBox t.combo
    (waveBox (site n) i (kn i) (rr i) t.east)
    (waveBox (site (n+1)) i (kn i) (rr i) t.east))
def AngleChunk (j:ℕ) : Prop := ∀u:Fin 16, (site ((j*16+u.val)%330)).ok lastRoot.box
def CellChunk (j:ℕ) : Prop := ∀u:Fin 16,∀i:Fin 21,
    inside (center ((j*16+u.val)%652) i) (rowForCheck ((j*16+u.val)%652) i)
instance (j:ℕ) : Decidable (AngleChunk j) := by unfold AngleChunk;infer_instance
instance (j:ℕ) : Decidable (CellChunk j) := by unfold CellChunk;infer_instance
end SphereCert.Support.Seed313.Endpoint.LastBlock.F313
