import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T37
namespace SphericalDesigns.Mask.Sample.B37
set_option maxRecDepth 10000
theorem reg0: bounded 5920 5960 false:= tile (a:=75) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem reg1: bounded 5960 6000 false:= tile (a:=75) (bs:=bs) (F:=t1) ⟨fromOriginal,t1_radius,t1_bands,t1_verified⟩
theorem reg2: bounded 6000 6040 false:= tile (a:=75) (bs:=bs) (F:=t2) ⟨fromOriginal,t2_radius,t2_bands,t2_verified⟩
theorem reg3: bounded 6040 6080 false:= tile (a:=75) (bs:=bs) (F:=t3) ⟨fromOriginal,t3_radius,t3_bands,t3_verified⟩
theorem windowWind:bounded 5920 6080 false:=(join (join reg0 reg1) (join reg2 reg3))
end SphericalDesigns.Mask.Sample.B37
