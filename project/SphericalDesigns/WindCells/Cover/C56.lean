import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T56
namespace SphericalDesigns.Mask.Sample.B56
set_option maxRecDepth 10000
theorem reg0: bounded 8960 8980 false:= tile (a:=113) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem reg1: bounded 8980 9000 false:= tile (a:=113) (bs:=bs) (F:=t1) ⟨fromOriginal,t1_radius,t1_bands,t1_verified⟩
theorem reg2: bounded 9000 9020 false:= tile (a:=113) (bs:=bs) (F:=t2) ⟨fromOriginal,t2_radius,t2_bands,t2_verified⟩
theorem reg3: bounded 9020 9040 false:= tile (a:=113) (bs:=bs) (F:=t3) ⟨fromOriginal,t3_radius,t3_bands,t3_verified⟩
theorem reg4: bounded 9040 9060 false:= tile (a:=113) (bs:=bs) (F:=t4) ⟨fromOriginal,t4_radius,t4_bands,t4_verified⟩
theorem reg5: bounded 9060 9070 false:= tile (a:=113) (bs:=bs) (F:=t5) ⟨fromOriginal,t5_radius,t5_bands,t5_verified⟩
theorem reg6: bounded 9070 9080 false:= tile (a:=113) (bs:=bs) (F:=t6) ⟨fromOriginal,t6_radius,t6_bands,t6_verified⟩
theorem reg7: bounded 9080 9090 false:= tile (a:=113) (bs:=bs) (F:=t7) ⟨fromOriginal,t7_radius,t7_bands,t7_verified⟩
theorem reg8: bounded 9090 9100 false:= tile (a:=113) (bs:=bs) (F:=t8) ⟨fromOriginal,t8_radius,t8_bands,t8_verified⟩
theorem reg9: bounded 9100 9110 false:= tile (a:=113) (bs:=bs) (F:=t9) ⟨fromOriginal,t9_radius,t9_bands,t9_verified⟩
theorem reg10: bounded 9110 9120 false:= tile (a:=113) (bs:=bs) (F:=t10) ⟨fromOriginal,t10_radius,t10_bands,t10_verified⟩
theorem windowWind:bounded 8960 9120 false:=(join (join (join reg0 reg1) (join reg2 (join reg3 reg4))) (join (join reg5 (join reg6 reg7)) (join reg8 (join reg9 reg10))))
end SphericalDesigns.Mask.Sample.B56
