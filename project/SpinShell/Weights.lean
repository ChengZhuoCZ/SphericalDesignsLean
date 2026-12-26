import SpinShell.Rodrigues
open Polynomial
open scoped Polynomial
namespace SphereCert.SpinShell
noncomputable section
def rfac (n:ℕ):ℝ:=Real.sqrt (n.factorial:ℝ)
lemma rfac_succ (n:ℕ):rfac (n+1)=Real.sqrt (n+1:ℝ)*rfac n:=by
 unfold rfac
 rw[Nat.factorial_succ,Nat.cast_mul,Nat.cast_add_one,Real.sqrt_mul (by positivity)]
lemma weight_eq (n j:ℕ):weight n j=rfac j*rfac (2*n-j)/n.factorial:=by
 unfold weight rfac; rw[Real.sqrt_mul (by positivity)]
lemma weight_left (n j:ℕ)(hj:j≤2*n):
 ((n:ℝ)+1)*weight (n+1) j = Real.sqrt ((2*n-j:ℕ)+1:ℝ)*Real.sqrt ((2*n-j:ℕ)+2:ℝ)*weight n j :=by
 rw[weight_eq,weight_eq,show 2*(n+1)-j=(2*n-j)+1+1 by omega,rfac_succ ((2*n-j)+1),rfac_succ (2*n-j),Nat.factorial_succ n]
 push_cast
 have hn:(n:ℝ)+1≠0:=by positivity
 have hf:(n.factorial:ℝ)≠0:=by positivity
 rw[show ((2*n-j:ℕ):ℝ)+1+1=((2*n-j:ℕ):ℝ)+2 by ring]
 field_simp [hn,hf]
lemma weight_middle (n j:ℕ)(hj:j≤2*n):
 ((n:ℝ)+1)*weight (n+1) (j+1) = Real.sqrt (j+1:ℝ)*Real.sqrt ((2*n-j:ℕ)+1:ℝ)*weight n j :=by
 rw[weight_eq,weight_eq,show 2*(n+1)-(j+1)=(2*n-j)+1 by omega,rfac_succ j,rfac_succ (2*n-j),Nat.factorial_succ n]
 push_cast
 have hn:(n:ℝ)+1≠0:=by positivity
 have hf:(n.factorial:ℝ)≠0:=by positivity
 field_simp [hn,hf]
lemma weight_right (n j:ℕ)(hj:j≤2*n):
 ((n:ℝ)+1)*weight (n+1) (j+2) = Real.sqrt (j+1:ℝ)*Real.sqrt (j+2:ℝ)*weight n j :=by
 rw[weight_eq,weight_eq,show 2*(n+1)-(j+2)=2*n-j by omega,rfac_succ (j+1),rfac_succ j,Nat.factorial_succ n]
 push_cast
 have hn:(n:ℝ)+1≠0:=by positivity
 have hf:(n.factorial:ℝ)≠0:=by positivity
 rw[show (j:ℝ)+1+1=(j:ℝ)+2 by ring]
 field_simp [hn,hf]
#print axioms weight_left
#print axioms weight_middle
#print axioms weight_right
end
end SphereCert.SpinShell
