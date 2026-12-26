import SphericalDesigns.Dual.Taylor

/-! Exact check of both displacement radii and the Taylor sum of
solution norms. The first layer has just one site. -/
namespace SphericalDesigns.Construction.Dual
open Arc Bessel Finset Transition
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 24576

def chargeQ (b : ℕ) : ℚ := (b+2:ℚ)/10^12
def sideQ (r : ℚ) (c : Costs) (e : Bool) :=
  Gram.accum (fun p => Gram.bQ (p+1) * r^(p+1) * chargeQ (c e (p+1))) 9
def priceQ (d : Fin 6) (r : ℚ) (c : Costs) :=
  chargeQ (c false 0) + sideQ r c false + if d.val = 0 then 0 else sideQ r c true
def cost (d : Fin 6) (r : ℕ) (c : Costs) : Prop :=
  2*priceQ d ((r:ℚ)/10^12) c ≤ dualLimits d

def centerQ (d : Fin 6) (e : Bool) := (coord d e:ℚ)/10^6
def covers (d : Fin 6) (r : ℕ) : Prop :=
  let w := (r:ℚ)/10^12
  let t := tQ d
  let z := zQ d
  let l := lQ d
  let u := uQ d
  w ≤ 7/100 ∧ centerQ d false - w ≤ t-z-u ∧ t+z-l ≤ centerQ d false + w ∧
  centerQ d true - w ≤ t-z+l ∧ t+z+u ≤ centerQ d true + w ∧ (d.val = 0 → u = 0)

instance (d : Fin 6) (r : ℕ) : Decidable (covers d r) := by unfold covers;infer_instance
instance (d : Fin 6) (r : ℕ) (c : Costs) : Decidable (cost d r c) := by unfold cost;infer_instance

def side (w : ℝ) (c : Costs) (e : Bool) :=
  ∑ p ∈ range 9, b (p+1) * w^(p+1) * charge (c e (p+1))
def price (d : Fin 6) (w : ℝ) (c : Costs) :=
  charge (c false 0) + side w c false + if d.val = 0 then 0 else side w c true
def radius (r : ℕ) : ℝ := (r:ℝ)/10^12

variable {d : Fin 6} {r : ℕ} {c : Costs} {x y : ℝ}
lemma charge_cast (b : ℕ) : (chargeQ b:ℝ) = charge b := by norm_num [chargeQ,charge]
lemma side_cast (w : ℚ) (c : Costs) (e : Bool) : (sideQ w c e:ℝ) = side w c e := by
  simp only [sideQ,Gram.accum_eq,Rat.cast_sum,Rat.cast_mul,Gram.b_cast,Rat.cast_pow,charge_cast,side]
lemma price_cast (d : Fin 6) (w : ℚ) (c : Costs) : (priceQ d w c:ℝ) = price d w c := by
  simp only [priceQ,Rat.cast_add,charge_cast,side_cast,apply_ite (Rat.cast (K:=ℝ)),Rat.cast_zero,price]
lemma cost.le (z : cost d r c) : 2*price d (radius r) c ≤ (dualLimits d:ℝ) := by
  have t := (Rat.cast_le (K:=ℝ)).mpr z
  rw [Rat.cast_mul,price_cast] at t
  push_cast at t
  exact t

lemma center_cast (d : Fin 6) (e : Bool) : (centerQ d e:ℝ) = center d e := by
  norm_num [centerQ,center,Enclosure.arg]

lemma covers.hi (z : covers d r) : radius r ≤ 7/100 := by
  have a := (Rat.cast_le (K:=ℝ)).mpr z.1
  push_cast at a
  exact a

def near (d : Fin 6) (r : ℕ) (x y : ℝ) :=
  |x-center d false| ≤ radius r ∧ |y-center d true| ≤ radius r

theorem covers.nearby (z : covers d r) (h : Fits (box d) x y) :
    near d r x y ∨ (near d r y x ∧ d.val ≠ 0) := by
  obtain ⟨δ,s,hs,p⟩ := h
  have v := abs_le.mp hs.shift
  have u := hs.low
  have l := hs.high
  simp only [box] at v u l p
  obtain ⟨_,a,b,g,h,j⟩ := z
  have A := (Rat.cast_le (K:=ℝ)).mpr a
  have D := (Rat.cast_le (K:=ℝ)).mpr b
  have E := (Rat.cast_le (K:=ℝ)).mpr g
  have H := (Rat.cast_le (K:=ℝ)).mpr h
  simp only [Rat.cast_add,Rat.cast_sub,center_cast,Rat.cast_div,Rat.cast_natCast,Rat.cast_pow,
    Rat.cast_ofNat] at A D E H
  have k : near d r ((tQ d:ℝ)+(δ-s)) ((tQ d:ℝ)+(δ+s)) := by
    unfold near radius
    rw [abs_le,abs_le]
    constructor <;> constructor <;> linarith only [A,D,E,H,u,l,v]
  rcases p with p|p
  · by_cases t : d.val = 0
    · have eq : s = 0 := le_antisymm (l.trans_eq (by rw [j t,Rat.cast_zero])) hs.sp
      left
      rw [p.1,p.2,eq]
      simpa only [eq,add_zero,sub_zero] using k
    · exact Or.inr ⟨by rw [p.1,p.2];exact k,t⟩
  · left;rw [p.1,p.2];exact k

end
end SphericalDesigns.Construction.Dual

