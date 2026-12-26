import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T09
namespace SphericalDesigns.Mask.Sample.B09
set_option maxRecDepth 10000
theorem reg0: bounded 1440 1600 true:= tile (a:=19) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem windowCenter:bounded 1440 1600 true:=reg0
end SphericalDesigns.Mask.Sample.B09
