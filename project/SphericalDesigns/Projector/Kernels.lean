import SphericalDesigns.Projector.Rows

/-! The same finite stencil is used at the two ends. Sources 1 to 15
are the physical powers. Sources 16 and 17 are the two components of
the exterior solution. -/
namespace SphericalDesigns.Construction.Projector
open Finset Multipliers Stencil SphericalDesigns.VerifiedDot
set_option maxHeartbeats 1500000
set_option maxRecDepth 65536
set_option exponentiation.threshold 100000

abbrev Bank := Family → Bool → Line
def family (k : ℕ) : Family :=
  if k = 0 then some .mass else if h : k-1 < 15 then some (.power ⟨k-1,h⟩)
  else some (.exterior (decide (k=17)))

def ringEntry (W j : ℕ) := if j = 0 then (0:ℤ) else raw W j

def trim (W : ℕ) : ℤ := 2^160 * collect 160 255 56 1 W

theorem trim_eq (W : ℕ) : trim W = zword 160 256 (ringEntry W) := by
  rw [trim,show 256 = 255+1 by rfl,zhead,collect_eq (by decide : 56+1 ≤ 160)]
  simp only [ringEntry,if_true,add_zero,Nat.succ_ne_zero,if_false,raw]

lemma entry_limit (W i : ℕ) : |ringEntry W i| ≤ 2^56 := by
  rw [ringEntry]
  split
  · rw [abs_zero];positivity
  · exact signedLane_bound ..

def sample (T : Bank) (k : ℕ) (s : Bool) := (T (family k) s).w
def channel (T : Bank) (k : ℕ) (s : Bool) (u j : ℕ) :=
  padded 256 (ringEntry (sample T k s)) u (255-j)
def influence (q : Row) (g : Goal) (T : Bank) (k : ℕ) (s : Bool) (v : ℕ) :=
  conv 256 256 (vec q g s) (ringEntry (sample T k s)) v

def actionWord (q : Row) (g : Goal) (T : Bank) (k : ℕ) (s : Bool) :=
  block 160 512 114 0 256 (vectorWord q g s * trim (sample T k s))

variable {q : Row} (g : Goal) (T : Bank) (k : ℕ) (s : Bool)
lemma inf_bound (h : Safe q) (v : ℕ) : |influence q g T k s v| ≤ 2^113 :=
  (conv_bound (n:=256) (m:=256) (fun j _ => (vec_lt h g s j).le)
    (fun j _ => entry_limit (sample T k s) j) v).trans (by norm_num)

theorem action_eq (h : Safe q) :
    actionWord q g T k s = zword 160 256 (influence q g T k s) := by
  rw [actionWord,vector_eq,trim_eq,multiply]
  exact block_eq (by decide) (fun j _ => (inf_bound g T k s h j).trans_lt (by norm_num)) (by decide)

def adjust (q : Row) (g : Goal) (s : Bool) (j : ℕ) : ℤ :=
  (match g with
   | .exterior t p => if t = s then unit (10^10) p.val j else 0
   | _ => 0) - (if j < 128 then q.ext s j else 0)

def adjustWord (q : Row) (g : Goal) (s : Bool) :=
  let y := match g with
    | .exterior t p => if t = s then power (10^10) (255-p.val) else 0
    | _ => 0
  y - 2^(160*128) * reverseZ 160 7 49 (collect 160 128 48 0 (q.word s))

def zeroOrExt (g : Goal) (s : Bool) (j : ℕ) : ℤ :=
  match g with
  | .exterior t p => if t = s then unit (10^10) p.val j else 0
  | _ => 0

lemma ext_eq (q : Row) :
    (2:ℤ)^(160*128) * reverseZ 160 7 49 (collect 160 128 48 0 (q.word s)) =
      zword 160 256 (fun v => if 255-v < 128 then q.ext s (255-v) else 0) := by
  have e := reverseZ_eq (K:=160) (b:=7) (m:=49) (g:=q.ext s) (by decide)
    (fun i _ => (signedLane_bound ..).trans_lt (by norm_num))
  have r : collect 160 128 48 0 (q.word s) = zword 160 (2^7) (q.ext s) :=
    collect_eq (by decide : 48+1 ≤ 160) 128 0 (q.word s)
  rw [r,e,show 256 = 128+128 by rfl,zappend]
  have z : zword 160 128 (fun v => if 255-v < 128 then q.ext s (255-v) else 0) = 0 := by
    apply sum_eq_zero
    intro i hi
    dsimp only
    rw [if_neg (by have := mem_range.mp hi;omega),zero_mul]
  rw [z,zero_add]
  refine congrArg (_ * ·) (zcongr ?_)
  intro j _
  rw [if_pos (by omega),show 255-(128+j)=2^7-1-j by omega]

theorem adjust_eq (q : Row) :
    adjustWord q g s = zword 160 256 (fun v => adjust q g s (255-v)) := by
  have e : (match g with
    | .exterior t p => if t=s then power (10^10) (255-p.val) else 0
    | _ => 0) = zword 160 256 (fun v => zeroOrExt g s (255-v)) := by
    cases g with
    | inner _ _ | pulse => simp [zeroOrExt,zword]
    | exterior b p =>
      by_cases h : b=s
      · simp only [if_pos h,zeroOrExt]
        rw [pack_unit _ (by omega : 255-p.val < 256)]
        apply zcongr
        intro i hi
        unfold unit
        simp only [show 255-p.val=i ↔ p.val=255-i by omega]
      · simp [h,zeroOrExt,zword]
  unfold adjustWord
  simp only [e,ext_eq,zsub]
  rfl

lemma adjust_bound (q : Row) (j : ℕ) :
    |adjust q g s j| ≤ 2^49 := by
  apply (abs_sub ..).trans
  have v : |q.ext s j| ≤ 2^48 := signedLane_bound ..
  cases g <;> simp only [unit] <;> split_ifs <;> norm_num <;> omega

end SphericalDesigns.Construction.Projector
