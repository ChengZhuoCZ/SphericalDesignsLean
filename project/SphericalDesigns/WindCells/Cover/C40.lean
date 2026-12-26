import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T40
namespace SphericalDesigns.Mask.Sample.B40
set_option maxRecDepth 10000
theorem reg0: bounded 6400 6440 false:= tile (a:=81) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem reg1: bounded 6440 6480 false:= tile (a:=81) (bs:=bs) (F:=t1) ⟨fromOriginal,t1_radius,t1_bands,t1_verified⟩
theorem reg2: bounded 6480 6520 false:= tile (a:=81) (bs:=bs) (F:=t2) ⟨fromOriginal,t2_radius,t2_bands,t2_verified⟩
theorem reg3: bounded 6520 6560 false:= tile (a:=81) (bs:=bs) (F:=t3) ⟨fromOriginal,t3_radius,t3_bands,t3_verified⟩
theorem windowWind:bounded 6400 6560 false:=(join (join reg0 reg1) (join reg2 reg3))
end SphericalDesigns.Mask.Sample.B40
