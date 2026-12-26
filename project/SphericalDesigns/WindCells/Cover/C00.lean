import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T00
namespace SphericalDesigns.Mask.Sample.B00
set_option maxRecDepth 10000
theorem reg0: bounded 0 160 true:= tile (a:=1) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem windowCenter:bounded 0 160 true:=reg0
end SphericalDesigns.Mask.Sample.B00
