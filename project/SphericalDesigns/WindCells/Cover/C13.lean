import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T13
namespace SphericalDesigns.Mask.Sample.B13
set_option maxRecDepth 10000
theorem reg0: bounded 2080 2240 true:= tile (a:=27) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem windowCenter:bounded 2080 2240 true:=reg0
end SphericalDesigns.Mask.Sample.B13
