import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T15
namespace SphericalDesigns.Mask.Sample.B15
set_option maxRecDepth 10000
theorem reg0: bounded 2400 2560 true:= tile (a:=31) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem windowCenter:bounded 2400 2560 true:=reg0
end SphericalDesigns.Mask.Sample.B15
