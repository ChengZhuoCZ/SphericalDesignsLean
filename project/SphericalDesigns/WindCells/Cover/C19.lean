import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T19
namespace SphericalDesigns.Mask.Sample.B19
set_option maxRecDepth 10000
theorem reg0: bounded 3040 3050 false:= tile (a:=39) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem reg1: bounded 3050 3060 false:= tile (a:=39) (bs:=bs) (F:=t1) ⟨fromOriginal,t1_radius,t1_bands,t1_verified⟩
theorem reg2: bounded 3060 3070 false:= tile (a:=39) (bs:=bs) (F:=t2) ⟨fromOriginal,t2_radius,t2_bands,t2_verified⟩
theorem reg3: bounded 3070 3080 false:= tile (a:=39) (bs:=bs) (F:=t3) ⟨fromOriginal,t3_radius,t3_bands,t3_verified⟩
theorem reg4: bounded 3080 3090 false:= tile (a:=39) (bs:=bs) (F:=t4) ⟨fromOriginal,t4_radius,t4_bands,t4_verified⟩
theorem reg5: bounded 3090 3100 false:= tile (a:=39) (bs:=bs) (F:=t5) ⟨fromOriginal,t5_radius,t5_bands,t5_verified⟩
theorem reg6: bounded 3100 3110 false:= tile (a:=39) (bs:=bs) (F:=t6) ⟨fromOriginal,t6_radius,t6_bands,t6_verified⟩
theorem reg7: bounded 3110 3120 false:= tile (a:=39) (bs:=bs) (F:=t7) ⟨fromOriginal,t7_radius,t7_bands,t7_verified⟩
theorem reg8: bounded 3120 3130 false:= tile (a:=39) (bs:=bs) (F:=t8) ⟨fromOriginal,t8_radius,t8_bands,t8_verified⟩
theorem reg9: bounded 3130 3140 false:= tile (a:=39) (bs:=bs) (F:=t9) ⟨fromOriginal,t9_radius,t9_bands,t9_verified⟩
theorem reg10: bounded 3140 3150 false:= tile (a:=39) (bs:=bs) (F:=t10) ⟨fromOriginal,t10_radius,t10_bands,t10_verified⟩
theorem reg11: bounded 3150 3160 false:= tile (a:=39) (bs:=bs) (F:=t11) ⟨fromOriginal,t11_radius,t11_bands,t11_verified⟩
theorem reg12: bounded 3160 3170 false:= tile (a:=39) (bs:=bs) (F:=t12) ⟨fromOriginal,t12_radius,t12_bands,t12_verified⟩
theorem reg13: bounded 3170 3180 false:= tile (a:=39) (bs:=bs) (F:=t13) ⟨fromOriginal,t13_radius,t13_bands,t13_verified⟩
theorem reg14: bounded 3180 3190 false:= tile (a:=39) (bs:=bs) (F:=t14) ⟨fromOriginal,t14_radius,t14_bands,t14_verified⟩
theorem reg15: bounded 3190 3200 false:= tile (a:=39) (bs:=bs) (F:=t15) ⟨fromOriginal,t15_radius,t15_bands,t15_verified⟩
theorem windowWind:bounded 3040 3200 false:=(join (join (join (join reg0 reg1) (join reg2 reg3)) (join (join reg4 reg5) (join reg6 reg7))) (join (join (join reg8 reg9) (join reg10 reg11)) (join (join reg12 reg13) (join reg14 reg15))))
end SphericalDesigns.Mask.Sample.B19
