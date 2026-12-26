import SphericalDesigns.WindCells.Tile
import SphericalDesigns.WindCells.Leaves.T49
namespace SphericalDesigns.Mask.Sample.B49
set_option maxRecDepth 10000
theorem reg0: bounded 7840 7860 false:= tile (a:=99) (bs:=bs) (F:=t0) ⟨fromOriginal,t0_radius,t0_bands,t0_verified⟩
theorem reg1: bounded 7860 7880 false:= tile (a:=99) (bs:=bs) (F:=t1) ⟨fromOriginal,t1_radius,t1_bands,t1_verified⟩
theorem reg2: bounded 7880 7900 false:= tile (a:=99) (bs:=bs) (F:=t2) ⟨fromOriginal,t2_radius,t2_bands,t2_verified⟩
theorem reg3: bounded 7900 7920 false:= tile (a:=99) (bs:=bs) (F:=t3) ⟨fromOriginal,t3_radius,t3_bands,t3_verified⟩
theorem reg4: bounded 7920 7940 false:= tile (a:=99) (bs:=bs) (F:=t4) ⟨fromOriginal,t4_radius,t4_bands,t4_verified⟩
theorem reg5: bounded 7940 7960 false:= tile (a:=99) (bs:=bs) (F:=t5) ⟨fromOriginal,t5_radius,t5_bands,t5_verified⟩
theorem reg6: bounded 7960 7980 false:= tile (a:=99) (bs:=bs) (F:=t6) ⟨fromOriginal,t6_radius,t6_bands,t6_verified⟩
theorem reg7: bounded 7980 8000 false:= tile (a:=99) (bs:=bs) (F:=t7) ⟨fromOriginal,t7_radius,t7_bands,t7_verified⟩
theorem windowWind:bounded 7840 8000 false:=(join (join (join reg0 reg1) (join reg2 reg3)) (join (join reg4 reg5) (join reg6 reg7)))
end SphericalDesigns.Mask.Sample.B49
