import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T07
namespace SphericalDesigns.Mask.Sample.B07
set_option maxRecDepth 10000
theorem reg0: bounded 1120 1280 true:= tile (a:=15) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem windowCenter:bounded 1120 1280 true:=reg0
end SphericalDesigns.Mask.Sample.B07
