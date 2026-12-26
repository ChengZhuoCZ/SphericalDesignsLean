import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T57
namespace SphericalDesigns.Mask.Sample.B57
set_option maxRecDepth 10000
theorem reg0: bounded 9120 9126 false:= tile (a:=115) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem reg1: bounded 9126 9132 false:= tile (a:=115) (bs:=bs) (F:=t1) ⟨fromOriginal,t1_radius,t1_bands,t1_verified⟩
theorem reg2: bounded 9132 9138 false:= tile (a:=115) (bs:=bs) (F:=t2) ⟨fromOriginal,t2_radius,t2_bands,t2_verified⟩
theorem reg3: bounded 9138 9144 false:= tile (a:=115) (bs:=bs) (F:=t3) ⟨fromOriginal,t3_radius,t3_bands,t3_verified⟩
theorem reg4: bounded 9144 9150 false:= tile (a:=115) (bs:=bs) (F:=t4) ⟨fromOriginal,t4_radius,t4_bands,t4_verified⟩
theorem reg5: bounded 9150 9156 false:= tile (a:=115) (bs:=bs) (F:=t5) ⟨fromOriginal,t5_radius,t5_bands,t5_verified⟩
theorem reg6: bounded 9156 9162 false:= tile (a:=115) (bs:=bs) (F:=t6) ⟨fromOriginal,t6_radius,t6_bands,t6_verified⟩
theorem reg7: bounded 9162 9168 false:= tile (a:=115) (bs:=bs) (F:=t7) ⟨fromOriginal,t7_radius,t7_bands,t7_verified⟩
theorem reg8: bounded 9168 9171 false:= tile (a:=115) (bs:=bs) (F:=t8) ⟨fromOriginal,t8_radius,t8_bands,t8_verified⟩
theorem reg9: bounded 9171 9174 false:= tile (a:=115) (bs:=bs) (F:=t9) ⟨fromOriginal,t9_radius,t9_bands,t9_verified⟩
theorem reg10: bounded 9174 9177 false:= tile (a:=115) (bs:=bs) (F:=t10) ⟨fromOriginal,t10_radius,t10_bands,t10_verified⟩
theorem reg11: bounded 9177 9180 false:= tile (a:=115) (bs:=bs) (F:=t11) ⟨fromOriginal,t11_radius,t11_bands,t11_verified⟩
theorem reg12: bounded 9180 9183 false:= tile (a:=115) (bs:=bs) (F:=t12) ⟨fromOriginal,t12_radius,t12_bands,t12_verified⟩
theorem reg13: bounded 9183 9186 false:= tile (a:=115) (bs:=bs) (F:=t13) ⟨fromOriginal,t13_radius,t13_bands,t13_verified⟩
theorem reg14: bounded 9186 9189 false:= tile (a:=115) (bs:=bs) (F:=t14) ⟨fromOriginal,t14_radius,t14_bands,t14_verified⟩
theorem reg15: bounded 9189 9192 false:= tile (a:=115) (bs:=bs) (F:=t15) ⟨fromOriginal,t15_radius,t15_bands,t15_verified⟩
theorem reg16: bounded 9192 9195 false:= tile (a:=115) (bs:=bs) (F:=t16) ⟨fromOriginal,t16_radius,t16_bands,t16_verified⟩
theorem reg17: bounded 9195 9198 false:= tile (a:=115) (bs:=bs) (F:=t17) ⟨fromOriginal,t17_radius,t17_bands,t17_verified⟩
theorem reg18: bounded 9198 9201 false:= tile (a:=115) (bs:=bs) (F:=t18) ⟨fromOriginal,t18_radius,t18_bands,t18_verified⟩
theorem reg19: bounded 9201 9204 false:= tile (a:=115) (bs:=bs) (F:=t19) ⟨fromOriginal,t19_radius,t19_bands,t19_verified⟩
theorem reg20: bounded 9204 9207 false:= tile (a:=115) (bs:=bs) (F:=t20) ⟨fromOriginal,t20_radius,t20_bands,t20_verified⟩
theorem reg21: bounded 9207 9210 false:= tile (a:=115) (bs:=bs) (F:=t21) ⟨fromOriginal,t21_radius,t21_bands,t21_verified⟩
theorem reg22: bounded 9210 9213 false:= tile (a:=115) (bs:=bs) (F:=t22) ⟨fromOriginal,t22_radius,t22_bands,t22_verified⟩
theorem reg23: bounded 9213 9216 false:= tile (a:=115) (bs:=bs) (F:=t23) ⟨fromOriginal,t23_radius,t23_bands,t23_verified⟩
theorem windowWind:bounded 9120 9216 false:=(join (join (join (join reg0 (join reg1 reg2)) (join reg3 (join reg4 reg5))) (join (join reg6 (join reg7 reg8)) (join reg9 (join reg10 reg11)))) (join (join (join reg12 (join reg13 reg14)) (join reg15 (join reg16 reg17))) (join (join reg18 (join reg19 reg20)) (join reg21 (join reg22 reg23)))))
end SphericalDesigns.Mask.Sample.B57
