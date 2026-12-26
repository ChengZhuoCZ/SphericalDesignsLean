import SphericalDesigns.Direct954.SourceAlgebra
import SphericalDesigns.Direct954.SignedRadix
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
open SphereCert.Radix Finset
set_option maxHeartbeats 1200000
set_option maxRecDepth 6000
def halfWord : ℤ := 2^94
def baseWord : ℤ := 2*halfWord
def samplePack (i:ℕ):ℤ :=pack baseWord ((List.range 250).map fun j=>cellT i j)
def deltaPack (i:ℕ):ℤ :=pack baseWord ((List.range 250).map fun j=>di i j)
def packedR (i:ℕ)(t:ℕ→ℤ):ℤ:=
 sq0*(sc*deltaPack i-t i)-
 (if i%125<32 then ((List.range 64).map fun p=>U i p*t (slot p)).sum else 0)
lemma map_sub {α:Type}(B:ℤ)(js:List α)(f g:α→ℤ):
 pack B (js.map (fun j=>f j-g j))=pack B (js.map f)-pack B (js.map g):=by
 rw[show (fun j=>f j-g j)=(fun j=>f j+(-1)*g j) by funext j;ring,map_add,map_mul];ring
theorem pack_residual(i:ℕ):
 pack baseWord ((List.range 250).map fun j=>rowWord i j)=packedR i samplePack:=by
 unfold rowWord packedR
 by_cases e:i%125<32
 · simp only[if_pos e]
   simp_rw [show ∀j, (di i j*sc-cellT i j)*sq0=sq0*(sc*di i j-cellT i j) by intro j;ring]
   rw[map_sub,map_mul,map_sub,map_mul,pack_linear];rfl
 · simp only[if_neg e,sub_zero]
   simp_rw [show ∀j, (di i j*sc-cellT i j)*sq0=sq0*(sc*di i j-cellT i j) by intro j;ring]
   rw[map_mul,map_sub,map_mul];rfl
theorem packed_norm(i:ℕ)(h:∀j<250, -(halfWord)≤rowWord i j ∧ rowWord i j<halfWord):
 rowL1 halfWord 250 (packedR i samplePack)=rowL i:=by
 rw[←pack_residual,recursiveL1];let ds:=(List.range 250).map (rowWord i)
 change ((digits halfWord 250 (pack (2*halfWord) ds)).map Int.natAbs).sum=_
 have ln:ds.length=250:=by simp[ds]
 rw[←ln,digits_pack halfWord (by norm_num[halfWord]) ds (by
    intro x hx;obtain ⟨j,hj,rfl⟩:=List.mem_map.mp hx;exact h j (List.mem_range.mp hj))]
 simp only[ds,rowL,List.map_map,Function.comp_def]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
