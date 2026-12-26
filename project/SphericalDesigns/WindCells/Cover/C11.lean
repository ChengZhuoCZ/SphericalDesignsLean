import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T11
namespace SphericalDesigns.Mask.Sample.B11
set_option maxRecDepth 10000
theorem reg0: bounded 1760 1920 true:= tile (a:=23) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem windowCenter:bounded 1760 1920 true:=reg0
end SphericalDesigns.Mask.Sample.B11
