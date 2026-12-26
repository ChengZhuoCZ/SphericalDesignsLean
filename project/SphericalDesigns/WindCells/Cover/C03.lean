import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T03
namespace SphericalDesigns.Mask.Sample.B03
set_option maxRecDepth 10000
theorem reg0: bounded 480 640 true:= tile (a:=7) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem windowCenter:bounded 480 640 true:=reg0
end SphericalDesigns.Mask.Sample.B03
