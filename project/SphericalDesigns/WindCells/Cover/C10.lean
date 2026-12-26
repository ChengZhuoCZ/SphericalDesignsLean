import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T10
namespace SphericalDesigns.Mask.Sample.B10
set_option maxRecDepth 10000
theorem reg0: bounded 1600 1760 true:= tile (a:=21) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem windowCenter:bounded 1600 1760 true:=reg0
end SphericalDesigns.Mask.Sample.B10
