import SphericalDesigns.WindTail.Chebyshev
import SphericalDesigns.WindMasks.Binding
namespace SphericalDesigns.Mask.Tail
open Real Polynomial Polynomial.Chebyshev Coefficients
noncomputable section
set_option maxHeartbeats 900000
def dv :ℕ→ℝ→ℝ
 | 0, _ => 0
 | n+1, x => (5/8)*(n+1)*uv n (5*x/8)
lemma cheb_jet (n:ℕ)(x:ℝ):HasDerivAt (cheb n) (dv n x) x:=by
 cases n with
 |zero=>
   change HasDerivAt (fun y:ℝ=>(T ℝ 0).eval (5*y/8)) 0 x
   simpa using hasDerivAt_const x (1:ℝ)
 |succ k=>
  have a:HasDerivAt (fun y:ℝ=>5*y/8) (5/8) x:=by convert ((hasDerivAt_id x).const_mul (5:ℝ)).div_const 8 using 1 <;>simp
  have h:=((T ℝ ((k+1:ℕ):ℤ)).hasDerivAt (5*x/8)).comp x a
  convert h using 1
  unfold dv uv
  simp only[Nat.cast_succ,T_derivative_eq_U,Polynomial.eval_mul,add_sub_cancel_right,Polynomial.eval_intCast,Int.cast_add,Int.cast_natCast,Int.cast_one]
  simp <;> ring
def ds (k:ℕ)(x:ℝ):List ℤ→ℝ
 | []=>0
 | c::p=>(c:ℝ)*dv k x+ds (k+1) x p
lemma src_jet(k:ℕ)(x:ℝ)(a:List ℤ):HasDerivAt (fun v=>src k v a) (ds k x a) x:=by
 induction a generalizing k with
 |nil=>exact hasDerivAt_const x 0
 |cons c p ih=>exact ((cheb_jet k x).const_mul (c:ℝ)).add (ih (k+1))
def mass : List ℤ→ℤ
 | []=>0
 | c::p=>|c|+mass p
lemma src_cap {k:ℕ}(p:List ℤ)(x b:ℝ)(cap:∀ (i:ℕ), k ≤ i → i < k + p.length → abs (cheb i x) ≤ b):
 |src k x p|≤(mass p:ℝ)*b:=by
 induction p generalizing k with
 |nil=>simp[src,mass]
 |cons c p ih=>
  rw[src];apply (abs_add_le ..).trans
  have l:=mul_le_mul_of_nonneg_left (cap k le_rfl (by simp)) (abs_nonneg (c:ℝ))
  have r:=ih (k:=k+1) (fun i hi hj=>cap i (by omega) (by simp only[List.length_cons];omega))
  simp only[mass,Int.cast_add,Int.cast_abs,abs_mul];linarith only[l,r]
lemma ds_cap {k:ℕ}(p:List ℤ)(x b:ℝ)(cap:∀ (i:ℕ), k ≤ i → i < k + p.length → abs (dv i x) ≤ b):
 |ds k x p|≤(mass p:ℝ)*b:=by
 induction p generalizing k with
 |nil=>simp[ds,mass]
 |cons c p ih=>
  rw[ds];apply (abs_add_le ..).trans
  have l:=mul_le_mul_of_nonneg_left (cap k le_rfl (by simp)) (abs_nonneg (c:ℝ))
  have r:=ih (k:=k+1) (fun i hi hj=>cap i (by omega) (by simp only[List.length_cons];omega))
  simp only[mass,Int.cast_add,Int.cast_abs,abs_mul];linarith only[l,r]
lemma original_mass:mass cone≤4*10^14 ∧ mass ctwo≤4*10^14 ∧ mass cbase≤4*10^14:=by decide +kernel
lemma original_length:cone.length=151 ∧ ctwo.length=151 ∧ cbase.length=151:=by decide +kernel
lemma D1(x:ℝ):Mone' x=ds 0 x cone/10^14:=by
  apply (derivative_one x).unique
  rw[show Mone=(fun y=>src 0 y cone/10^14) by funext y;exact original_one y]
  exact (src_jet 0 x cone).div_const _
lemma D2(x:ℝ):Mtwo' x=ds 0 x ctwo/10^14:=by
  apply (derivative_two x).unique
  rw[show Mtwo=(fun y=>src 0 y ctwo/10^14) by funext y;exact original_two y]
  exact (src_jet 0 x ctwo).div_const _
#print axioms D2
end
end SphericalDesigns.Mask.Tail
