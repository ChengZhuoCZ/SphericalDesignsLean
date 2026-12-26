import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T12
namespace SphericalDesigns.Mask.Sample.B12
set_option maxRecDepth 10000
theorem reg0: bounded 1920 2080 true:= tile (a:=25) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem windowCenter:bounded 1920 2080 true:=reg0
end SphericalDesigns.Mask.Sample.B12
