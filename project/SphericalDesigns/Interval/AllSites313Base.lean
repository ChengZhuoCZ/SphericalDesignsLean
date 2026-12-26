import SphericalDesigns.Interval.WholeRow328
import SphericalDesigns.Interval.FastBoxes

namespace SphereCert.Support.Seed313.Endpoint
namespace LastBlock
open Row328

def bits292 : List Bool := [false,false,true,false,false,true,false,false,true]
def diagSlot (lo hi:ℕ):SqrtSlot:=⟨diagN 293,diagD 293,lo,hi⟩
theorem diagValue (lo hi:ℕ): (diagSlot lo hi).value=diagP 293 := by
  change Real.sqrt ((diagN 293:ℝ)/diagD 293)=diagP 293
  rw[←diagRatio,←diag_square,Real.sqrt_sq (diag_positive _)]

/-- One actual ring angle with two rounded proposed bounds per trigonometric function, and
an optional tighter proposed interval for the product of the 293 normalization roots and sin^292. -/
structure Site where
  angle : ℕ
  sine : ZBox
  cosine : ZBox
  init : ZBox
def Site.ok (z:Site) (db:ZBox) : Prop :=
  0<z.angle ∧ 50*z.angle<157*D ∧
  let q:=trigScan B (aBox z.angle) 61
  z.sine.lo≤(padOne q.2.1).lo ∧ (padOne q.2.1).hi≤z.sine.hi ∧
  z.cosine.lo≤(padOne q.2.2).lo ∧ (padOne q.2.2).hi≤z.cosine.hi ∧
  let v:=mulOut B db (boxBits B z.sine bits292)
  z.init.lo≤v.lo ∧ v.hi≤z.init.hi
instance (z:Site) (db:ZBox) : Decidable (z.ok db) := by unfold Site.ok;infer_instance

theorem Site.sound (z:Site) {lo hi:ℕ} (ds:(diagSlot lo hi).valid B) (h:z.ok (diagSlot lo hi).box) :
    z.cosine.Holds B (Real.cos (θ z.angle)) ∧
    z.init.Holds B (diagP 293*(Real.sin (θ z.angle))^292) := by
  rcases h with ⟨ha,hb,sl,sh,cl,ch,il,ih⟩
  have hsin:z.sine.Holds B (Real.sin (θ z.angle)) := sinInside ha hb
    (by simpa only [trigScan_eq,computedSin] using sl)
    (by simpa only [trigScan_eq,computedSin] using sh)
  have hcos:z.cosine.Holds B (Real.cos (θ z.angle)) := cosInside ha hb
    (by simpa only [trigScan_eq,computedCos] using cl)
    (by simpa only [trigScan_eq,computedCos] using ch)
  have hv:=boxBits_sound (by decide : (0:ℤ)<B) hsin bits292
  have hv' : (boxBits B z.sine bits292).Holds B ((Real.sin (θ z.angle))^292) := by
    simpa only [show expBits bits292=292 by decide] using hv
  have dp:=SqrtSlot.sound ds
  rw[diagValue] at dp
  exact ⟨hcos,ZBox.weaken (mulOut_sound (by decide) dp hv') il ih⟩

def degree (i:ℕ) : ℕ :=293+i
def colNorm (b:ℕ×ℕ) (i:ℕ):SqrtSlot:=⟨1,degree i*(degree i+1),b.1,b.2⟩
def dropRoot (b:ℕ×ℕ) (i:ℕ):SqrtSlot:=
  ⟨((degree i)^2-293^2)*(2*degree i+1),2*degree i-1,b.1,b.2⟩
def sitePair (z:Site) (i:ℕ) : ZBox×ZBox :=
  evalWaves B (fun j=>(α j).box) (fun j=>(β j).box) z.cosine ⟨0,0⟩ z.init i
noncomputable def polynomialPair (a i:ℕ):ℝ×ℝ :=
  realPair (fun j=>(α j).value) (fun j=>(β j).value) (Real.cos (θ a))
    (diagP 293*(Real.sin (θ a))^292) i

def waveBox (z:Site) (j:ℕ) (k r:SqrtSlot) (east:Bool):ZBox:=
  let pv:=sitePair z j
  if east then intMulB (mulOut B k.box pv.2) 293
  else mulOut B k.box (plusB (intMulB (mulOut B z.cosine pv.2) (degree j)) (negB (mulOut B r.box pv.1)))
noncomputable def trueWave (a j:ℕ) (k r:SqrtSlot) (east:Bool):ℝ:=
  let pv:=polynomialPair a j
  if east then 293*k.value*pv.2
  else k.value*((degree j:ℝ)*Real.cos (θ a)*pv.2-r.value*pv.1)

theorem waveBox_sound {z:Site} {l u:ℕ} (hr:(diagSlot l u).valid B)
    (h:z.ok (diagSlot l u).box) {i:Fin 21} {k r:SqrtSlot} (hk:k.valid B) (hR:r.valid B) (east:Bool) :
    (waveBox z i k r east).Holds B (trueWave z.angle i k r east) := by
  obtain ⟨hx,hy⟩:=z.sound hr h
  have hh:=realPair_box_fin (by decide : (0:ℤ)<B) hx hy (i:ℕ)
    (fun j hj => SqrtSlot.sound (allC ⟨j,by omega⟩).1)
    (fun j hj => SqrtSlot.sound (allC ⟨j,by omega⟩).2)
  have p:(sitePair z i).1.Holds B (polynomialPair z.angle i).1:=hh.1
  have v:(sitePair z i).2.Holds B (polynomialPair z.angle i).2:=hh.2
  have pos:(0:ℤ)<B:=by decide
  have kn:=SqrtSlot.sound hk
  have rd:=SqrtSlot.sound hR
  cases east with
  | true=>
    have y:=intMulB_sound (293:ℤ) (mulOut_sound pos kn v)
    simpa only [waveBox,trueWave,if_true,Int.cast_ofNat,Int.reduceNeg,mul_comm,mul_left_comm,mul_assoc] using y
  | false=>
    have y:=mulOut_sound pos kn (plusB_sound
      (intMulB_sound (degree i:ℤ) (mulOut_sound pos hx v)) (negB_sound (mulOut_sound pos rd p)))
    simpa only [waveBox,trueWave,Bool.false_eq_true,if_false,Int.cast_natCast,←sub_eq_add_neg,
      mul_comm,mul_left_comm,mul_assoc] using y

#print axioms waveBox_sound
end LastBlock
end SphereCert.Support.Seed313.Endpoint
