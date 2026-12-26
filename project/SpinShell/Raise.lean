import SpinShell.Mirror
import SpinShell.Weights
import SpinShell.Energy
open Polynomial
open scoped Polynomial BigOperators
namespace SphereCert.SpinShell
noncomputable section
def coeffBand (c s:ℝ):Band:=⟨-(s/2),c,s/2⟩
def polyBand (b:Band):ℝ[X]:=C b.left+C b.mid*X+C b.right*X^2
def liftCol {N:ℕ}(b:Band)(k:Fin (N+1)):Band:=
 ⟨2*b.left*Real.sqrt (V k)*Real.sqrt (V k+1),
  2*b.mid*Real.sqrt (U k)*Real.sqrt (V k),
  2*b.right*Real.sqrt (U k)*Real.sqrt (U k+1)⟩
lemma polyBand_coeffBand (c s:ℝ):polyBand (coeffBand c s)=quad c s:=by
 simp [polyBand,coeffBand,quad];ring
lemma lift_coeffBand {N:ℕ}(c s:ℝ)(k:Fin (N+1)):liftCol (coeffBand c s) k=Tcol c s k:=by
 unfold liftCol coeffBand Tcol TB
 congr 1 <;> ring
lemma column_coeff {N:ℕ} (k:Fin (N+1)) (i:Fin (N+3))(b:Band)(r:ℝ):
 (C r*X^k.val*polyBand b).coeff i.val = spread k b i*r:=by
 have e: C r*X^k.val*polyBand b =C (b.left*r)*X^k.val +
   C (b.mid*r)*X^(k.val+1)+C (b.right*r)*X^(k.val+2):=by
   simp only[polyBand,map_mul,pow_add,pow_one];ring
 rw[e]
 simp only[coeff_add,coeff_C_mul_X_pow,spread,coeffBand,p0,p1,p2,Fin.ext_iff]
 split_ifs <;> ring
lemma coeff_step (n:ℕ)(i:Fin (2*n+3))(c s:ℝ)(b:Band):
 (quad c s^n*polyBand b).coeff i.val =
 ∑ k:Fin (2*n+1),spread k b i*(quad c s^n).coeff k.val :=by
 have hp:(quad c s^n).natDegree<2*n+1:=by
   apply Nat.lt_succ_of_le
   exact natDegree_pow_le.trans (by simpa only[Nat.mul_comm] using Nat.mul_le_mul_right n (quad_degree c s))
 have e:quad c s^n=∑ k:Fin (2*n+1),C ((quad c s^n).coeff k.val)*X^k.val:=by
   exact ((quad c s^n).as_sum_range_C_mul_X_pow' hp).trans
     (Fin.sum_univ_eq_sum_range (fun j:ℕ=>C ((quad c s^n).coeff j)*X^j) (2*n+1)).symm
 calc (quad c s^n * polyBand b).coeff i.val =
       ((∑ k:Fin (2*n+1),C ((quad c s^n).coeff k.val)*X^k.val)*polyBand b).coeff i.val :=by rw[←e]
      _ = _ := by rw[Finset.sum_mul,finset_sum_coeff]; exact Finset.sum_congr rfl (fun k _=>column_coeff k i b _)
lemma column_weight (n:ℕ)(k:Fin (2*n+1))(i:Fin (2*n+3))(b:Band):
 ((2*n:ℕ)+2:ℝ)*weight (n+1) i.val*spread k b i =
 spread k (liftCol b k) i * weight n k.val:=by
 have hj:k.val≤2*n:=by omega
 have hv:V k=((2*n-k.val:ℕ):ℝ)+1:=by unfold V; rw[Nat.cast_sub hj]
 have hu:U k=(k.val:ℝ)+1:=rfl
 have dn:((2*n:ℕ)+2:ℝ)=2*((n:ℝ)+1):=by push_cast;ring
 have hrv:(((2*n-k.val:ℕ):ℝ)+1)+1=((2*n-k.val:ℕ):ℝ)+2:=by ring
 have hru:(k.val:ℝ)+1+1=(k.val:ℝ)+2:=by ring
 rw[dn];simp only[liftCol,hu,hv]
 by_cases h0: i=p0 k
 · subst i
   simp (disch:=omega) only[spread,p0,p1,p2,Fin.ext_iff,coeffBand,TB,hrv,eq_self,ite_true,
      if_neg (show k.val≠k.val+1 by omega),if_neg (show k.val≠k.val+2 by omega),add_zero]
   linear_combination (2*b.left)*weight_left n k.val hj
 · by_cases h1:i=p1 k
   · subst i
     simp (disch:=omega) only[spread,p0,p1,p2,Fin.ext_iff,coeffBand,TB,eq_self,ite_true,
       if_neg (show k.val+1≠k.val by omega),if_neg (show k.val+1≠k.val+2 by omega),zero_add,add_zero]
     linear_combination (2*b.mid)*weight_middle n k.val hj
   · by_cases h2:i=p2 k
     · subst i
       simp (disch:=omega) only[spread,p0,p1,p2,Fin.ext_iff,coeffBand,TB,hru,eq_self,ite_true,
        if_neg (show k.val+2≠k.val by omega),if_neg (show k.val+2≠k.val+1 by omega),zero_add,add_zero]
       linear_combination (2*b.right)*weight_right n k.val hj
     · simp [spread,h0,h1,h2]
/-- The exact normalized three-term raising map IS the source's analytic family,
simultaneously on the full signed degree shell, including both new endpoints. -/
theorem weighted_mixed (n:ℕ)(i:Fin (2*n+3))(c s:ℝ)(b:Band):
 weight (n+1) i.val * (quad c s^n * polyBand b).coeff i.val =
 advance (liftCol b) (fun k:Fin (2*n+1)=>trueShell n k.val c s) i :=by
 unfold advance trueShell
 rw[eq_div_iff (by positivity :(((2*n:ℕ):ℝ)+2)≠0),coeff_step]
 rw[Finset.mul_sum,Finset.sum_mul]
 apply Finset.sum_congr rfl
 intro k _
 unfold spreadMat
 linear_combination (quad c s^n).coeff k.val * column_weight n k i b
theorem true_raise (n:ℕ)(i:Fin (2*n+3))(c s:ℝ):
 trueShell (n+1) i.val c s =
 advance (Tcol c s) (fun k:Fin (2*n+1)=>trueShell n k.val c s) i:=by
 have e:=weighted_mixed n i c s (coeffBand c s)
 have he: @liftCol (2*n) (coeffBand c s)=Tcol c s:=funext (fun k=>lift_coeffBand c s k)
 rw[he] at e
 simpa only[polyBand_coeffBand,←pow_succ,lift_coeffBand,trueShell] using e
#print axioms weighted_mixed
#print axioms true_raise
end
end SphereCert.SpinShell
