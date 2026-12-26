import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T16
namespace SphericalDesigns.Mask.Sample.B16
set_option maxRecDepth 10000
theorem reg0: bounded 2560 2592 true:= tile (a:=33) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem reg1: bounded 2592 2600 false:= tile (a:=33) (bs:=bs) (F:=t1) ⟨fromOriginal,t1_radius,t1_bands,t1_verified⟩
theorem reg2: bounded 2600 2608 false:= tile (a:=33) (bs:=bs) (F:=t2) ⟨fromOriginal,t2_radius,t2_bands,t2_verified⟩
theorem reg3: bounded 2608 2616 false:= tile (a:=33) (bs:=bs) (F:=t3) ⟨fromOriginal,t3_radius,t3_bands,t3_verified⟩
theorem reg4: bounded 2616 2624 false:= tile (a:=33) (bs:=bs) (F:=t4) ⟨fromOriginal,t4_radius,t4_bands,t4_verified⟩
theorem reg5: bounded 2624 2632 false:= tile (a:=33) (bs:=bs) (F:=t5) ⟨fromOriginal,t5_radius,t5_bands,t5_verified⟩
theorem reg6: bounded 2632 2640 false:= tile (a:=33) (bs:=bs) (F:=t6) ⟨fromOriginal,t6_radius,t6_bands,t6_verified⟩
theorem reg7: bounded 2640 2648 false:= tile (a:=33) (bs:=bs) (F:=t7) ⟨fromOriginal,t7_radius,t7_bands,t7_verified⟩
theorem reg8: bounded 2648 2656 false:= tile (a:=33) (bs:=bs) (F:=t8) ⟨fromOriginal,t8_radius,t8_bands,t8_verified⟩
theorem reg9: bounded 2656 2664 false:= tile (a:=33) (bs:=bs) (F:=t9) ⟨fromOriginal,t9_radius,t9_bands,t9_verified⟩
theorem reg10: bounded 2664 2672 false:= tile (a:=33) (bs:=bs) (F:=t10) ⟨fromOriginal,t10_radius,t10_bands,t10_verified⟩
theorem reg11: bounded 2672 2680 false:= tile (a:=33) (bs:=bs) (F:=t11) ⟨fromOriginal,t11_radius,t11_bands,t11_verified⟩
theorem reg12: bounded 2680 2688 false:= tile (a:=33) (bs:=bs) (F:=t12) ⟨fromOriginal,t12_radius,t12_bands,t12_verified⟩
theorem reg13: bounded 2688 2696 false:= tile (a:=33) (bs:=bs) (F:=t13) ⟨fromOriginal,t13_radius,t13_bands,t13_verified⟩
theorem reg14: bounded 2696 2704 false:= tile (a:=33) (bs:=bs) (F:=t14) ⟨fromOriginal,t14_radius,t14_bands,t14_verified⟩
theorem reg15: bounded 2704 2712 false:= tile (a:=33) (bs:=bs) (F:=t15) ⟨fromOriginal,t15_radius,t15_bands,t15_verified⟩
theorem reg16: bounded 2712 2720 false:= tile (a:=33) (bs:=bs) (F:=t16) ⟨fromOriginal,t16_radius,t16_bands,t16_verified⟩
theorem windowCenter:bounded 2560 2592 true:=reg0
theorem windowWind:bounded 2592 2720 false:=(join (join (join (join reg1 reg2) (join reg3 reg4)) (join (join reg5 reg6) (join reg7 reg8))) (join (join (join reg9 reg10) (join reg11 reg12)) (join (join reg13 reg14) (join reg15 reg16))))
end SphericalDesigns.Mask.Sample.B16
