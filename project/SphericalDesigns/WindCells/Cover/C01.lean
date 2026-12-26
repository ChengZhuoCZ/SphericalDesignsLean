import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T01
namespace SphericalDesigns.Mask.Sample.B01
set_option maxRecDepth 10000
theorem reg0: bounded 160 320 true:= tile (a:=3) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem windowCenter:bounded 160 320 true:=reg0
end SphericalDesigns.Mask.Sample.B01
