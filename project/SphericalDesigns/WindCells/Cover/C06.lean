import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T06
namespace SphericalDesigns.Mask.Sample.B06
set_option maxRecDepth 10000
theorem reg0: bounded 960 1120 true:= tile (a:=13) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem windowCenter:bounded 960 1120 true:=reg0
end SphericalDesigns.Mask.Sample.B06
