import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T05
namespace SphericalDesigns.Mask.Sample.B05
set_option maxRecDepth 10000
theorem reg0: bounded 800 960 true:= tile (a:=11) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem windowCenter:bounded 800 960 true:=reg0
end SphericalDesigns.Mask.Sample.B05
