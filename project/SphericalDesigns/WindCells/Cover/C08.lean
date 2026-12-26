import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T08
namespace SphericalDesigns.Mask.Sample.B08
set_option maxRecDepth 10000
theorem reg0: bounded 1280 1440 true:= tile (a:=17) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem windowCenter:bounded 1280 1440 true:=reg0
end SphericalDesigns.Mask.Sample.B08
