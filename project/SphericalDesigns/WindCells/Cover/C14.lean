import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T14
namespace SphericalDesigns.Mask.Sample.B14
set_option maxRecDepth 10000
theorem reg0: bounded 2240 2400 true:= tile (a:=29) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem windowCenter:bounded 2240 2400 true:=reg0
end SphericalDesigns.Mask.Sample.B14
