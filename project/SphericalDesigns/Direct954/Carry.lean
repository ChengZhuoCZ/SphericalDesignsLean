import SphericalDesigns.Direct954.Pack
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
open Finset
set_option maxRecDepth 8000
set_option maxHeartbeats 3000000
def boundedRow (n:ℕ):Bool := [false,true].all fun r=> [false,true].all fun c=>decide (|(center n r c)|≤2^50)
lemma allFirst : (List.range 125).all boundedRow=true:=by decide +kernel
lemma cb (n:ℕ)(hn:n<125)(r c:Bool): |(center n r c)|≤2^50:=by
 have z:=List.all_eq_true.mp allFirst n (List.mem_range.mpr hn)
 simp [boundedRow] at z; cases r <;> cases c <;> norm_num1 <;> tauto
lemma db(i j:ℕ): |di i j|≤1:=by unfold di;split <;>norm_num
lemma tb(i j:ℕ): |cellT i j|≤2^51:=by
 unfold cellT
 set d:=i%125+j%125+1
 have dp:0<d:=by dsimp[d];omega
 have H:|(if d≤125 then center (125-d) (decide (i<125)) (decide (j<125)) else 0)|≤2^50:=by
  split_ifs with hd
  · exact cb _ (by omega) _ _
  · norm_num
 calc
  _ ≤ |di i j*sc|+_:=abs_sub _ _
  _ ≤ 1*(2^48:ℤ)+2^50:=add_le_add ((abs_mul _ _).le.trans (mul_le_mul (db _ _) (by norm_num[sc]) (abs_nonneg _) (by norm_num))) H
  _ ≤ _:=by norm_num
lemma carry_bound (i j:Fin 250)(hq:100*qrow i≤271*2^26):
 -halfWord≤rowWord i j ∧ rowWord i j<halfWord:=by
 have qsum:(∑k:Fin 250,|coeffQ i k|)=(qrow i:ℤ):=by
  unfold qrow; rw[finite_sum];simp only [Nat.cast_sum, Int.natCast_natAbs]
 have qz:(qrow i:ℤ)≤2^28:=by exact_mod_cast (show qrow i≤2^28 by omega)
 have H:|∑k:Fin 250,coeffQ i k*cellT k j|≤2^28*2^51:=calc
  _ ≤ ∑k:Fin 250, |coeffQ i k*cellT k j|:=abs_sum_le_sum_abs _ _
  _ ≤ ∑k:Fin 250, |coeffQ i k| * 2^51:=by
   apply sum_le_sum;intro k _;rw[abs_mul]; exact mul_le_mul_of_nonneg_left (tb _ _) (abs_nonneg _)
  _ ≤ _:=by rw[←sum_mul,qsum];exact mul_le_mul_of_nonneg_right qz (by norm_num)
 have G:|di i j*(sc*sq0)|≤2^74:=by
  rw[abs_mul,show |sc*sq0|=(2:ℤ)^74 by norm_num[sc,sq0]]
  simpa using mul_le_mul_of_nonneg_right (db i j) (show 0≤(2:ℤ)^74 by norm_num)
 have v:|rowWord i j|<halfWord:=calc
  _ = |di i j*(sc*sq0)-∑k:Fin 250,coeffQ i k*cellT k j|:=by rw[raw_residual]
  _ ≤ _:=abs_sub _ _
  _ ≤ _:=add_le_add G H
  _ < _:=by norm_num[halfWord]
 exact ⟨(abs_lt.mp v).1.le,(abs_lt.mp v).2⟩
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
