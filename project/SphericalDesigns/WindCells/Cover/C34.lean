import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T34
namespace SphericalDesigns.Mask.Sample.B34
set_option maxRecDepth 10000
theorem reg0: bounded 5440 5480 false:= tile (a:=69) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem reg1: bounded 5480 5520 false:= tile (a:=69) (bs:=bs) (F:=t1) ⟨fromOriginal,t1_radius,t1_bands,t1_verified⟩
theorem reg2: bounded 5520 5560 false:= tile (a:=69) (bs:=bs) (F:=t2) ⟨fromOriginal,t2_radius,t2_bands,t2_verified⟩
theorem reg3: bounded 5560 5600 false:= tile (a:=69) (bs:=bs) (F:=t3) ⟨fromOriginal,t3_radius,t3_bands,t3_verified⟩
theorem windowWind:bounded 5440 5600 false:=(join (join reg0 reg1) (join reg2 reg3))
end SphericalDesigns.Mask.Sample.B34
