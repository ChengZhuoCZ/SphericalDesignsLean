import SphericalDesigns.Interval.CertifiedRow
namespace SphereCert.Support

/-- Compute monomial, sine partial sum, and cosine partial sum together. This
has one outward product and division per degree rather than a triangular table. -/
def trigScan (s:ℤ) (a:ZBox) : ℕ→ZBox×ZBox×ZBox
  | 0 => let v:ZBox:=⟨s,s⟩
         (v,intMulB v 0,intMulB v 1)
  | n+1 => let z:=trigScan s a n
           let v:=divPos (mulOut s z.1 a) ((n+1:ℕ):ℤ)
           let c:=trigSigns (n+1)
           (v,plusB z.2.1 (intMulB v c.1),plusB z.2.2 (intMulB v c.2))

theorem trigScan_eq (s:ℤ) (a:ZBox) (n:ℕ) :
    trigScan s a n=(monoBox s a n,
      polyBox s a (fun k=>(trigSigns k).1) n,polyBox s a (fun k=>(trigSigns k).2) n) := by
  induction n with
  | zero=>rfl
  | succ n ih=>simp only [trigScan,ih,monoBox,polyBox]

/-- Binary exponentiation in outward intervals, with least significant Boolean first. -/
def expBits : List Bool→ℕ
  | []=>0
  | h::t => 2*expBits t + if h then 1 else 0

def boxBits (s:ℤ) (a:ZBox) : List Bool→ZBox
  | []=>⟨s,s⟩
  | h::t => let p:=boxBits s (mulOut s a a) t
            if h then mulOut s p a else p

theorem boxBits_sound {s:ℤ} (hs:0<s) {a:ZBox} {x:ℝ} (ha:a.Holds s x) (bits:List Bool) :
    (boxBits s a bits).Holds s (x^(expBits bits)) := by
  induction bits generalizing a x with
  | nil=>simp [boxBits,expBits,ZBox.Holds]
  | cons h t ih=>
    have p:=ih (mulOut_sound hs ha ha)
    have e: x^(2*expBits t)=(x*x)^(expBits t) := by rw[pow_mul,pow_two]
    cases h with
    | false=>simpa only [boxBits,Bool.false_eq_true,if_false,expBits,Nat.add_zero,e] using p
    | true=>simpa only [boxBits,if_true,expBits,pow_succ,e] using mulOut_sound hs p ha

#print axioms boxBits_sound
end SphereCert.Support
