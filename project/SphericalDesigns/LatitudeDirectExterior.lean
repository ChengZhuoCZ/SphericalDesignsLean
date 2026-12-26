import SphericalDesigns.LatitudeMomentBand
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real SphereCert.Support
noncomputable section
set_option maxHeartbeats 2100000
def halfTrig(i:Fin 50):ZBox×ZBox:=
 let u:=trigScan Q128 (ratCell Q128 (arg i/2)) 63
 (padOne u.2.1,padOne u.2.2)
theorem halfTrig_ok(i:Fin 50):(halfTrig i).1.Holds Q128 (sin (Operator.realRatio i/2)) ∧
 (halfTrig i).2.Holds Q128 (cos (Operator.realRatio i/2)):=by
 have h: (ratCell Q128 (arg i/2)).Holds Q128 (Operator.realRatio i/2):=by
  have z:=ratCell_sound Q128 (arg i/2);push_cast at z;rw[arg_real] at z;exact z
 obtain ⟨u,v,_⟩:=Operator.true_parameters i
 have t:=verifiedTrig (b:=Q128) (n:=63) (by decide) h (by linarith) (by linarith) (by decide +kernel)
 simpa only[halfTrig,trigScan_eq] using t
def liftSin(c:ZBox):ZBox:=⟨max c.lo (Q128/2),c.hi⟩
lemma lift_sound(i:Fin 50):(liftSin (halfTrig i).1).Holds Q128 (sin (Operator.realRatio i/2)):=by
 have t:=(halfTrig_ok i).1
 obtain ⟨_,_,d,_⟩:=Operator.true_parameters i
 unfold liftSin ZBox.Holds
 rw[Int.cast_max,max_le_iff];refine ⟨⟨t.1,?_⟩,t.2⟩
 norm_num[Q128] at *;linarith only[d]
def cotCell(i:Fin 50):ZBox:=mulOut Q128 (halfTrig i).2 (invPosB Q128 (liftSin (halfTrig i).1))
theorem cotCell_ok(i:Fin 50):(cotCell i).Holds Q128 (cos (Operator.realRatio i/2)/sin (Operator.realRatio i/2)):=by
 have d:0<(liftSin (halfTrig i).1).lo:=lt_of_lt_of_le (by decide:0<(Q128:ℤ)/2) (le_max_right ..)
 simpa only[cotCell,div_eq_mul_inv,one_div,one_mul] using
  mulOut_sound (by decide) (halfTrig_ok i).2 (invPosB_sound (by decide) d (lift_sound i))
def extInts(r c:Bool)(p m z:ZBox):ZBox:=
 if r=c then plusB p (negB m)
 else if r then intMulB (plusB (plusB p m) (intMulB z (-2))) (-2)
 else divPos (negB (plusB (plusB p m) (intMulB z 2))) 2
def extCell(i:Fin 50)(k:ℤ)(r c:Bool):ZBox:=
 mulOut Q128 (cotCell i) (extInts r c (hCell k (arg i)) (hCell k (-(arg i))) (hCell k 0))
theorem true_entry(i:Fin 50)(k:ℤ)(bk:|k|≤125)(r c:Bool):
 (extCell i k r c).Holds Q128 (Operator.physCoeff (exteriorActual r c (Operator.realRatio i)) k).re:=by
 obtain ⟨p,m,_⟩:=Operator.true_parameters i
 rw[physical_scalar r c p (by linarith[pi_gt_three]),Complex.ofReal_re]
 have ab:|arg i|≤106/100:=by rw[abs_of_pos (arg_pos i)];exact arg_upper i
 have hp:=hCell_sound k bk (arg i) ab
 have hm:=hCell_sound k bk (-(arg i)) (by simpa using ab)
 have hz:=hCell_sound k bk 0 (by norm_num)
 rw[arg_real] at hp;rw[Rat.cast_neg,arg_real] at hm;rw[Rat.cast_zero] at hz
 let q:=cos (Operator.realRatio i/2)/sin (Operator.realRatio i/2)
 let a:=Operator.realRatio i
 have t1:=plusB_sound hp (negB_sound hm)
 have t2:=intMulB_sound (-2) (plusB_sound (plusB_sound hp hm) (intMulB_sound (-2) hz))
 have t3:=divPos_sound (d:=2) (by decide) (negB_sound (plusB_sound (plusB_sound hp hm) (intMulB_sound 2 hz)))
 cases r <;> cases c <;> simp only[extCell,coefficient,extInts,ite_true,ite_false,Bool.false_eq_true,Bool.true_eq_false]
 · exact mulOut_sound (by decide) (cotCell_ok i) t1
 · convert mulOut_sound (by decide) (cotCell_ok i) t3 using 1 <;>push_cast <;>ring
 · convert mulOut_sound (by decide) (cotCell_ok i) t2 using 1 <;>push_cast <;>ring
 · exact mulOut_sound (by decide) (cotCell_ok i) t1
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
