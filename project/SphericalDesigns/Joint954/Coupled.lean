import SphericalDesigns.Joint954.AllCells
import SphericalDesigns.Joint954.Flat
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Joint954
open Real Polynomial Finset ExactWordConvolution SourceSolve
noncomputable section
set_option maxHeartbeats 2900000
set_option maxRecDepth 65536
theorem dig_eq(P i:ℕ):dig P i=signed B104 P i:=by
 unfold dig signed unsigned B104
 rw[Nat.shiftRight_eq_div_pow,pow_mul]
 norm_num1 <;> first | rfl | omega
lemma off125:off 125=zeroOffset B104 125:=by decide +kernel
lemma off250:off 250=zeroOffset B104 250:=by decide +kernel
lemma kweval(s:Bool)(n:Fin 15):(vec 125 (cf s n.val)).eval (B104:ℤ)=word 125 (bank s n.val):=by
 have h:=all_cells s n
 have ev:=eval_phys 125 (cf s n.val) _ h.1 (fun i=>(h.2 i).2.trans (dig_eq ..))
 simpa only[polyCode,word,off125] using ev
def extterm(s:Bool)(n:Fin 15)(k:ℤ):ℤ:=if -125≤k ∧ k<125 then cf s n.val (k+125).toNat else 0
def adprod(a:AWitness)(n:Fin 15):Polynomial ℤ:=
  vec 125 (signed B104 a.x)*vec 125 (cf true n.val)+vec 125 (signed B104 a.y)*vec 125 (cf false n.val)
theorem adprod_sound(a:AWitness)(n:Fin 15)(z:ℕ)(ac:a.check true)
 (zc:z<B104^250)(hit:word 125 (bank true n.val)*word 125 a.x+
   word 125 (bank false n.val)*word 125 a.y=word 250 z):adprod a n=vec 250 (signed B104 z):=by
 rcases ac with ⟨ax,ay,_,bds,_⟩
 unfold adprod
 apply verifyPair (n:=125) (A:=2^45) (D:=2^42) (by decide) (by decide)
   (fun i hi=>(bds ⟨i,hi⟩).1) (fun i hi=>(bds ⟨i,hi⟩).2)
   (fun i hi=>((all_cells true n).2 ⟨i,hi⟩).1)
   (fun i hi=>((all_cells false n).2 ⟨i,hi⟩).1) (by norm_num) (by decide)
 rw[evalWord ax,evalWord ay,evalWord zc,kweval,kweval]
 unfold word at hit ⊢;simp only[off125,off250] at hit ⊢
 linear_combination hit
lemma half_dot(s:Bool)(n:Fin 15)(w:ℕ)(j:ℕ)(h:j<125):
 (vec 125 (signed B104 w)*vec 125 (cf s n.val)).coeff (124-j)=
 ∑i∈range 125,signed B104 w i*extterm s n (-1-(i:ℤ)-(j:ℤ)):=by
 rw[product_coeff];apply sum_congr rfl;intro i hi
 unfold extterm;have ii:=mem_range.mp hi
 by_cases u:i+j≤124
 · rw[if_pos (show i≤124-j ∧ 124-j-i<125 by omega),if_pos (show -125≤-1-(i:ℤ)-(j:ℤ) ∧ -1-(i:ℤ)-(j:ℤ)<125 by omega)]
   rw[show (-1-(i:ℤ)-(j:ℤ)+125).toNat=124-j-i by omega]
 · rw[if_neg (show ¬(i≤124-j ∧ 124-j-i<125) by omega),if_neg (show ¬(-125≤-1-(i:ℤ)-(j:ℤ) ∧ -1-(i:ℤ)-(j:ℤ)<125) by omega)]
lemma sum_words(a:AWitness)(n:Fin 15)(j:ℕ):
 (∑i∈range 250,a.w i*extterm (sel i) n (-1-(i%125:ℕ)-(j:ℤ)))=
   if j<125 then (adprod a n).coeff (124-j) else 0:=by
 by_cases e:j<125
 · rw[if_pos e];unfold adprod;rw[coeff_add,half_dot _ _ _ _ e,half_dot _ _ _ _ e]
   rw[show (250:ℕ)=125+125 by decide,sum_range_add];apply congrArg₂ (·+·)
   · apply sum_congr rfl;intro i hi;have h:=mem_range.mp hi
     simp[AWitness.w,AWitness.input,sel,h,Nat.mod_eq_of_lt h]
   · apply sum_congr rfl;intro i hi;have h:=mem_range.mp hi;have h':¬125+i<125:=by omega
     simp[AWitness.w,AWitness.input,sel,h',Nat.add_mod,Nat.mod_eq_of_lt h]
 · rw[if_neg e];apply sum_eq_zero;intro i hi;unfold extterm
   rw[if_neg (by push_cast;omega),mul_zero]
def rawQ(a:AWitness)(n:Fin 15)(z:ℕ)(c:Bool)(d:ℕ)(μ:ℤ)(j:ℕ):ℤ:=
 (2^20*extterm c n ((d:ℤ)-(j:ℤ))-μ*extterm false n (-(j:ℤ)))*10^12+
  2^20*(if j<125 then dig z (124-j) else 0)
theorem signed_actual_row(a:AWitness)(n:Fin 15)(z:ℕ)(c:Bool)(d:ℕ)(μ:ℤ)(j:ℕ)
 (ac:a.check true)(zc:z<B104^250)(hit:word 125 (bank true n.val)*word 125 a.x+
   word 125 (bank false n.val)*word 125 a.y=word 250 z):
 rawQ a n z c d μ j=(2^20*extterm c n ((d:ℤ)-(j:ℤ))-μ*extterm false n (-(j:ℤ)))*10^12+
   2^20*∑i∈range 250,a.w i*extterm (sel i) n (-1-(i%125:ℕ)-(j:ℤ)):=by
 unfold rawQ;rw[sum_words,adprod_sound a n z ac zc hit,coeff_vec,if_pos (show 124-j<250 by omega),dig_eq]
#print axioms signed_actual_row
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Joint954
