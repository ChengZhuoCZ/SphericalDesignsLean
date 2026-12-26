import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T02
namespace SphericalDesigns.Mask.Sample.B02
set_option maxRecDepth 10000
theorem reg0: bounded 320 480 true:= tile (a:=5) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem windowCenter:bounded 320 480 true:=reg0
end SphericalDesigns.Mask.Sample.B02
