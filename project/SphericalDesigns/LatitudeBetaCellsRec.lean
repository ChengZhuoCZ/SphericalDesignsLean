import SphericalDesigns.LatitudeBetaNormalizedRec
import SphericalDesigns.LatitudeBetaJetNumbers
import SphericalDesigns.Interval.WaveRecurrences
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
open Real Complex Finset SphereCert.Support
noncomputable section
set_option maxHeartbeats 1000000
/-- Both signs of the strictly separated shifted frequency. -/
def reciprocal(q:ℕ)(b:ZBox):ZBox:=if b.lo>0 then invPosB q b else negB (invPosB q (negB b))
lemma reciprocal_ok{q:ℕ}{b:ZBox}{s:ℝ}(qp:0<q)(sep:0<b.lo ∨ b.hi<0)(bh:b.Holds q s):
 (reciprocal q b).Holds q (s⁻¹):=by
 have z:0<(q:ℤ):=by exact_mod_cast qp
 by_cases a:0<b.lo
 · simpa only[reciprocal,if_pos a,one_div] using invPosB_sound z a bh
 · have p:(negB b).lo>0:=by rcases sep with aa|aa;contradiction;exact neg_pos.mpr aa
   simpa only[reciprocal,if_neg a,one_div,inv_neg,neg_neg] using negB_sound (invPosB_sound z p (negB_sound bh))
/-- Use fields pre-simplified before integer evaluation; no hidden factorial
quotients or high-degree cancellation need be tested in the kernel. -/
def first(q:ℕ)(si b d:ZBox):ZBox:=
 negB (plusB (intMulB (mulOut q si d) 12) (divPos b 800))
def step(q n:ℕ)(si x y z:ZBox):ZBox:=
 let p:=divPos (intMulB (mulOut q si z) (n+25)) (n+3)
 let a:=plusB y (mulOut q si x)
 negB (plusB p (divPos a (400*((n:ℤ)+2)*(n+3))))
def run(q:ℕ)(si b d:ZBox):ℕ→ZBox×ZBox×ZBox
 | 0=>(b,d,first q si b d)
 | j+1=>let u:=run q si b d j;(u.2.1,u.2.2,step q j si u.1 u.2.1 u.2.2)
def br(n:ℕ)(s:ℝ):ℝ:=(bn n s).re
lemma br0(s:ℝ):br 0 s=(Bjet 0 s).re:=by simp[br,bn]
lemma br1(s:ℝ):br 1 s=(Bjet 1 s).re:=by simp[br,bn]
lemma br2(s:ℝ)(ns:s≠0):br 2 s= -(12*(s⁻¹*br 1 s)+br 0 s/800):=by
 have e:=bn_start s ns
 have sc:(s:ℂ)≠0:=ofReal_ne_zero.mpr ns
 have xx:bn 2 s= -((((12*s⁻¹:ℝ):ℂ))*bn 1 s+bn 0 s/((800:ℝ):ℂ)):=by rw[e];unfold D;push_cast;field_simp;ring
 have z:=congrArg Complex.re xx
 simpa [br,Complex.mul_re,mul_assoc] using z
lemma br_step(n:ℕ)(s:ℝ)(ns:s≠0):br (n+3) s=
 -((s⁻¹*br (n+2) s)*(n+25)/(n+3)+(br (n+1) s+s⁻¹*br n s)/(400*((n:ℝ)+2)*(n+3))):=by
 have sc:(s:ℂ)≠0:=ofReal_ne_zero.mpr ns
 have d2:((n:ℂ)+2)≠0:=by exact_mod_cast (show n+2≠0 by omega)
 have d3:((n:ℂ)+3)≠0:=by exact_mod_cast (show n+3≠0 by omega)
 have xx:bn (n+3) s= -((((s⁻¹*((n:ℝ)+25)/((n:ℝ)+3):ℝ):ℂ))*bn (n+2) s+
 (((400*((n:ℝ)+2)*(n+3))⁻¹:ℝ):ℂ)*(bn (n+1) s+((s⁻¹:ℝ):ℂ)*bn n s)):=by
  rw[bn_step n s ns];unfold D;push_cast;field_simp;ring
 have z:=congrArg Complex.re xx
 simp only[br,Complex.neg_re,Complex.add_re,Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero] at z ⊢
 rw[z];ring
theorem rows_hold{q:ℕ}{si b d:ZBox}{s:ℝ}(qp:0<q)(ns:s≠0)(ss:si.Holds q s⁻¹)
 (bb:b.Holds q (br 0 s))(dd:d.Holds q (br 1 s))(j:ℕ):
 let v:=run q si b d j
 v.1.Holds q (br j s) ∧ v.2.1.Holds q (br (j+1) s) ∧ v.2.2.Holds q (br (j+2) s):=by
 have qi:0<(q:ℤ):=by exact_mod_cast qp
 induction j with
 |zero=>
  refine ⟨bb,dd,?_⟩
  rw[br2 s ns]
  exact negB_sound (plusB_sound (by simpa only[Int.cast_ofNat,mul_comm (12:ℝ)] using intMulB_sound 12 (mulOut_sound qi ss dd))
    (by simpa only[Int.cast_ofNat] using divPos_sound (by decide:0<(800:ℤ)) bb))
 |succ j ih=>
  dsimp only at ih
  refine ⟨ih.2.1,ih.2.2,?_⟩
  rw[br_step j s ns]
  apply negB_sound;apply plusB_sound
  · convert divPos_sound (d:=(j:ℤ)+3) (by positivity) (intMulB_sound ((j:ℤ)+25) (mulOut_sound qi ss ih.2.2)) using 1 <;>push_cast <;>rfl
  · convert divPos_sound (d:=400*((j:ℤ)+2)*(j+3)) (by positivity) (plusB_sound ih.2.1 (mulOut_sound qi ss ih.1)) using 1 <;>push_cast <;>rfl
#print axioms rows_hold
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
