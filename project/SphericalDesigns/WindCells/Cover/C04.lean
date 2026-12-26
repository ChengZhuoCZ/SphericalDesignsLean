import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T04
namespace SphericalDesigns.Mask.Sample.B04
set_option maxRecDepth 10000
theorem reg0: bounded 640 800 true:= tile (a:=9) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem windowCenter:bounded 640 800 true:=reg0
end SphericalDesigns.Mask.Sample.B04
