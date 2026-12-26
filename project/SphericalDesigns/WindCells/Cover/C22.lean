import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T22
namespace SphericalDesigns.Mask.Sample.B22
set_option maxRecDepth 10000
theorem reg0: bounded 3520 3540 false:= tile (a:=45) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem reg1: bounded 3540 3560 false:= tile (a:=45) (bs:=bs) (F:=t1) ⟨fromOriginal,t1_radius,t1_bands,t1_verified⟩
theorem reg2: bounded 3560 3580 false:= tile (a:=45) (bs:=bs) (F:=t2) ⟨fromOriginal,t2_radius,t2_bands,t2_verified⟩
theorem reg3: bounded 3580 3600 false:= tile (a:=45) (bs:=bs) (F:=t3) ⟨fromOriginal,t3_radius,t3_bands,t3_verified⟩
theorem reg4: bounded 3600 3620 false:= tile (a:=45) (bs:=bs) (F:=t4) ⟨fromOriginal,t4_radius,t4_bands,t4_verified⟩
theorem reg5: bounded 3620 3640 false:= tile (a:=45) (bs:=bs) (F:=t5) ⟨fromOriginal,t5_radius,t5_bands,t5_verified⟩
theorem reg6: bounded 3640 3660 false:= tile (a:=45) (bs:=bs) (F:=t6) ⟨fromOriginal,t6_radius,t6_bands,t6_verified⟩
theorem reg7: bounded 3660 3680 false:= tile (a:=45) (bs:=bs) (F:=t7) ⟨fromOriginal,t7_radius,t7_bands,t7_verified⟩
theorem windowWind:bounded 3520 3680 false:=(join (join (join reg0 reg1) (join reg2 reg3)) (join (join reg4 reg5) (join reg6 reg7)))
end SphericalDesigns.Mask.Sample.B22
