import SphericalDesigns.WindowFiber.Entries
namespace SphericalDesigns.Wind
open Real Finset SphereCert.Support
set_option maxRecDepth 32768
set_option maxHeartbeats 600000
def passDiag (U:ZBox):Bool:=
 let x:=phase U
 decide (0<(diag x (radius false)).lo ∧ 0<(diag x (radius true)).lo)
def okPair(U V:Phase)(b:Bool):Bool:=
 let f:=diag U (radius b);let g:=diag V (radius b);let h:=mat U V (radius b)
 decide (0<f.lo ∧ 0<g.lo ∧ 0<(sub (prod f g) (prod h h)).lo)
def checkPair (A U:ZBox):Bool:=
 let x:=phase U;let y:=minusP (phase (sub A U))
 okPair x y false && okPair x y true
def mid(B:ZBox):ℤ:=(B.lo+B.hi)/2
def left(B:ZBox):ZBox:=⟨B.lo,mid B⟩
def right(B:ZBox):ZBox:=⟨mid B,B.hi⟩
def adapt (check:ZBox→Bool) (U:ZBox):ℕ→Bool
 | 0 =>check U
 | n+1 =>if check U then true else adapt check (left U) n && adapt check (right U) n
theorem adapt_sound{P:ℝ→Prop}{f:ZBox→Bool}(h:∀U x,U.Holds Q x→f U=true→P x){U:ZBox}{n:ℕ}{x:ℝ}
 (ux:U.Holds Q x)(pass:adapt f U n=true):P x:=by
 induction n generalizing U with
 |zero=>exact h U x ux pass
 |succ n ih=>
   simp only[adapt] at pass;split at pass
   · exact h U x ux (by assumption)
   · obtain ⟨l,r⟩:=Bool.and_eq_true_iff.mp pass
     rcases le_total ((Q:ℝ)*x) ((mid U:ℤ):ℝ) with a|b
     · exact ih (U:=left U) ⟨ux.1,by simpa only[Int.cast_natCast] using a⟩ l
     · exact ih (U:=right U) ⟨by simpa only[Int.cast_natCast] using b,ux.2⟩ r
theorem pos_actual {A:ZBox}{x:ℝ}(ha:A.Holds Q x)(hl:0<A.lo):0<x:=by
 have lp:0<(A.lo:ℝ):=by exact_mod_cast hl
 have pos:=lp.trans_le ha.1
 exact pos_of_mul_pos_right pos (by norm_num)
theorem ok_diag {U:ZBox}{u:ℝ}(hu:U.Holds Q u)(lo:0≤u)(hi:u≤2)(pass:passDiag U)(b:Bool):
 0<diagR u (valRadius b):=by
 have z : 0<(diag (phase U) (radius false)).lo ∧ 0<(diag (phase U) (radius true)).lo:=of_decide_eq_true pass
 cases b
 · exact pos_actual (diag_ok (phase_valid hu lo hi) false) z.1
 · exact pos_actual (diag_ok (phase_valid hu lo hi) true) z.2
def Good(u v t:ℝ):Prop:=0<diagR u t ∧ 0<diagR v t ∧ 0<diagR u t*diagR v t-(entry u v t)^2
theorem ok_pair{A U:ZBox}{a u:ℝ}(ha:A.Holds Q a)(hu:U.Holds Q u)
 (ul:0≤u)(uh:u≤2)(yl:0≤a-u)(yh:a-u≤2)(pass:checkPair A U=true)(b:Bool):
 Good u (u-a) (valRadius b):=by
 have p:okPair (phase U) (minusP (phase (sub A U))) b=true:=by cases b;exact (Bool.and_eq_true_iff.mp pass).1;exact (Bool.and_eq_true_iff.mp pass).2
 let X:=phase U; let Y:=minusP (phase (sub A U))
 have x:Ph X u:=phase_valid hu ul uh
 have y:Ph Y (u-a):=by simpa only[neg_sub] using minus_valid (phase_valid (sub_ok ha hu) yl yh)
 have f:=diag_ok x b;have g:=diag_ok y b;have h:=mat_ok x y b
 obtain ⟨p1,p2,p3⟩:=of_decide_eq_true p
 exact ⟨pos_actual f p1,pos_actual g p2,by rw[pow_two];exact pos_actual (sub_ok (mul_ok f g) (mul_ok h h)) p3⟩
def pairBox (i:Fin 2):ZBox:=let l:ℤ:=1057000000+1500000*i.val;⟨l,l+1500000⟩
def slotBox(j:Fin 32):ZBox:=let l:ℤ:=57000000+14812500*j.val;⟨l,l+14812500⟩
def diagBox(j:Fin 32):ZBox:=let l:ℤ:=31250000*j.val;⟨l,l+31250000⟩
def seedPair(i:Fin 2)(j:Fin 32):Bool:=adapt (checkPair (pairBox i)) (slotBox j) 9
lemma cell_index (x:ℝ){l h:ℤ}{d n:ℕ}(d0:0<d)(n0:0<n)(high:h=l+d*n)
 (lo:(l:ℝ)≤Q*x)(hi:(Q:ℝ)*x≤h):
 ∃j:Fin n,((l+(d:ℤ)*j.val:ℤ):ℝ)≤Q*x ∧ (Q:ℝ)*x≤((l+(d:ℤ)*j.val+d:ℤ):ℝ):=by
 let v:=((Q:ℝ)*x-l)/d
 have dp:0<(d:ℝ):=by exact_mod_cast d0
 have non:0≤v:=div_nonneg (sub_nonneg.mpr lo) dp.le
 have vh:v≤n:=by apply (div_le_iff₀ dp).2;rw[high] at hi;push_cast at hi;norm_num only[Q,Nat.cast_ofNat] at *;linarith
 by_cases edge:v=n
 · refine ⟨⟨n-1,by omega⟩,?_⟩
   have ne:(((n-1:ℕ):ℝ))=n-1:=by rw[Nat.cast_sub (show 1≤n by omega)];norm_num
   have eq:= (div_eq_iff dp.ne').mp edge
   push_cast;rw[ne];norm_num only[Q,Nat.cast_ofNat] at eq ⊢;constructor <;>nlinarith
 · let m:=⌊v⌋₊
   have ml:(m:ℝ)≤v:=Nat.floor_le non
   have mh:v<(m:ℝ)+1:=Nat.lt_floor_add_one _
   have lt:(m:ℝ)<n:=lt_of_le_of_lt ml (lt_of_le_of_ne vh edge)
   have a:= (le_div_iff₀ dp).mp ml
   have b:= (div_lt_iff₀ dp).mp mh
   refine ⟨⟨m,by exact_mod_cast lt⟩,?_⟩;push_cast;norm_num only[Q,Nat.cast_ofNat] at a b ⊢;constructor <;>nlinarith
#print axioms ok_diag
#print axioms ok_pair
end SphericalDesigns.Wind
