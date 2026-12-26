import SphericalDesigns.Dense.Integrals

/-! The ranges used in proving that no information from a high field
can cancel an error in a lower one. -/
namespace SphericalDesigns.Dense
open Finset VerifiedDot
noncomputable section
set_option maxHeartbeats 1600000
set_option maxRecDepth 8192
set_option exponentiation.threshold 1024

structure Small (d : ℕ) (g : Site) : Prop where
  low : 13 ≤ g.q
  high : g.q < 2048
  wt : g.w ≤ 2^18
  a : Code d 94 g.a
  b : Code d 94 g.b
  s : Code d 94 g.s
  t : Code d 94 g.t
  f : Code d 84 g.f

def smallSite (d : ℕ) (g : Site) :=
  Nat.ble 13 g.q && Nat.ble g.q 2047 && Nat.ble g.w (2^18) &&
    limit d 94 g.a && limit d 94 g.b && limit d 94 g.s && limit d 94 g.t && limit d 84 g.f

def legal (D : Data) :=
  Nat.ble 127 D.L && Nat.ble D.L 999 && Nat.ble D.p 1 && Nat.ble D.mid 4096 &&
  Nat.ble D.margin (2^18) && Nat.ble D.bank.groups.length 271 &&
  Nat.ble D.bank.poly.length 512 && limit (dim D) 83 D.bank.middle &&
    D.bank.groups.all (smallSite (dim D)) && D.bank.poly.all (limit (dim D) 83)

structure Shape (D : Data) : Prop where
  low : 127 ≤ D.L
  high : D.L ≤ 999
  bit : D.p ≤ 1
  mid : D.mid ≤ 4096
  mag : D.margin ≤ 2^18
  groups : D.bank.groups.length ≤ 271
  pp : D.bank.poly.length ≤ 512
  middle : Code (dim D) 83 D.bank.middle
  small : ∀ g ∈ D.bank.groups, Small (dim D) g
  poly : ∀ y ∈ D.bank.poly, Code (dim D) 83 y

variable {D : Data} {d u i p : ℕ}

theorem of_legal (v : legal D = true) : Shape D := by
  simp only [legal,Bool.and_eq_true,Nat.ble_eq,List.all_eq_true] at v
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨a,b⟩,e⟩,f⟩,c⟩,g⟩,k⟩,l⟩,s⟩,r⟩ := v
  refine ⟨a,b,e,f,c,g,k,l,?_,r⟩
  intro x hx
  specialize s x hx
  simp only [smallSite,Bool.and_eq_true,Nat.ble_eq] at s
  obtain ⟨⟨⟨⟨⟨⟨⟨a₁,a₂⟩,a₃⟩,a₄⟩,a₅⟩,a₆⟩,a₇⟩,a₈⟩ := s
  exact ⟨a₁,by omega,a₃,a₄,a₅,a₆,a₇,a₈⟩

lemma Shape.width (s : Shape D) : 0 < dim D ∧ dim D ≤ 512 := by
  have := s.low
  have := s.high
  have := s.bit
  unfold dim
  omega

lemma ref_bound (b : p ≤ 1) (v : u < 512) (m : i < 512) :
    |vert p u i| ≤ 2^186 ∧ |horiz p u i| ≤ 2^171 := by
  obtain ⟨c,r,_⟩ := raw (i+(512-u)) (by omega)
  obtain ⟨a,t,_⟩ := raw (i+(512+u+p)) (by omega)
  have q : |(2*(u:ℤ)+p)*(2*(i:ℤ)+p)| ≤ 2^20 := by
    rw [abs_mul]
    exact (mul_le_mul (show |2*(u:ℤ)+p| ≤ 1024 by rw [abs_le];omega)
      (show |2*(i:ℤ)+p| ≤ 1024 by rw [abs_le];omega) (abs_nonneg _) (by norm_num)).trans
      (by norm_num)
  simp only [vert,horiz,abs_mul] at *
  split <;> constructor
  · exact (mul_le_mul q ((abs_sub ..).trans (add_le_add c a))
      (abs_nonneg _) (by norm_num)).trans (by norm_num)
  · exact (abs_add_le ..).trans ((add_le_add r t).trans (by norm_num))
  · exact (mul_le_mul q ((abs_add_le ..).trans (add_le_add c a))
      (abs_nonneg _) (by norm_num)).trans (by norm_num)
  · exact (abs_sub ..).trans ((add_le_add r t).trans (by norm_num))

theorem base_eq (s : Shape D) (h : u < dim D) :
    base integralTable D u =
      ⟨zword 256 (dim D) (fun i => vert D.p u i * D.margin),
        zword 256 (dim D) (fun i => horiz D.p u i * D.margin)⟩ := by
  have q {j : ℕ} (hj : j < 512) := ref_bound s.bit (h.trans_le s.width.2) hj
  simp only [base,integralTable_eq]
  rw [first_eq s.width.2 (fun i m => (q m).1.trans_lt (by norm_num)),
    first_eq s.width.2 (fun i m => (q m).2.trans_lt (by norm_num)),times,times]

end
end SphericalDesigns.Dense
