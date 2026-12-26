import SphericalDesigns.Direct954.Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
open SphereCert.Support Real Complex
noncomputable section
set_option maxHeartbeats 2300000
set_option maxRecDepth 40000
def S48:ℤ:=2^48
def F:ℤ:=2^80
def tight(b:ZBox)(x:ℤ):Bool:=decide ((x-2)*F≤b.lo ∧ b.hi≤(x+2)*F)
def one(n:ℕ)(r c:Bool):Bool:=tight (extCell 4 ((n:ℤ)-125) r c) (center n r c)
def valid(n:ℕ):Bool:=one n true true && one n true false && one n false true
theorem verifies {n:ℕ}(p:valid n=true)(r c:Bool):
 tight (extCell 4 ((n:ℤ)-125) r c) (center n r c)=true:=by
  unfold valid at p;rw[Bool.and_eq_true,Bool.and_eq_true] at p
  change one n r c=true
  cases r <;> cases c
  · have h:=p.1.1
    unfold one at h ⊢
    simp only[extCell,extInts,center,ite_true] at h ⊢;exact h
  · exact p.2
  · exact p.1.2
  · exact p.1.1
theorem approximate(n:Fin 250)(p:valid n=true)(r c:Bool):
 |(Operator.physCoeff (exteriorActual r c (Operator.realRatio 4)) ((n:ℤ)-125)).re-
 (center n r c:ℝ)/(2:ℝ)^48|≤2/2^48:=by
 have h:=true_entry 4 ((n:ℤ)-125) (by rw[abs_le];omega) r c
 have z:=verifies p r c;unfold tight at z;rw[decide_eq_true_eq] at z
 obtain ⟨l,u⟩:=z; have l':=(Int.cast_le (R:=ℝ)).mpr l;have u':=(Int.cast_le (R:=ℝ)).mpr u
 obtain ⟨a,b⟩:=h
 simp only[Int.cast_mul,Int.cast_sub,Int.cast_ofNat,Int.cast_add] at l' u'
 norm_num[Q128,F] at l' u' a b ⊢; rw[abs_le]
 constructor <;> linarith only[l',u',a,b]
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
