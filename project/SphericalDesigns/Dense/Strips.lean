import SphericalDesigns.Dense.Waves

/-! Integer columns for a single or half-step staggered pair.
A missing second ring is represented by zero in all four expressions. -/
namespace SphericalDesigns.Dense
open VerifiedDot Finset
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192

def comb {α : Type*} [Add α] [Sub α] (plus : Bool) (x y : α) :=
  if plus then x+y else x-y

def Beam.f (a : Beam) (d p : ℕ) := field d 111 (a.F p)
def Beam.v (a : Beam) (d p : ℕ) := field d 111 (a.V p)
def Beam.h (a : Beam) (d p j : ℕ) := a.inv * a.f d p j

def Valid (d p : ℕ) (a : Beam) := a = dark ∨ ∃ L q, Foot L q a ∧ Wave d p a

variable {a b : Beam} {d p L q j : ℕ} {z : ℤ} {g : Spot} {t : Site} {s : Bool}

lemma Valid.packed (r : Valid d p a) :
    a.F p = zword 256 d (a.f d p) ∧ a.V p = zword 256 d (a.v d p) ∧
    a.H p = zword 256 d (a.h d p) := by
  suffices a.F p = zword 256 d (a.f d p) ∧ a.V p = zword 256 d (a.v d p) by
    refine ⟨this.1,this.2,?_⟩
    rw [Beam.H,this.1,zsmul];rfl
  rcases r with rfl|⟨_,_,_,w⟩
  · have h : (0:ℤ) = zword 256 d (field d 111 0) :=
      (zero_word d).trans (zcongr fun i hi => (code_null d 111 i hi (by decide)).symm)
    simp [Beam.F,Beam.V,Beam.f,Beam.v,Beam.C,Beam.S,dark,h.symm]
  · unfold Beam.f Beam.v Beam.F Beam.V
    split <;> exact ⟨(by first | exact w.r.eq (by decide) | exact w.i.eq (by decide)),
      (by first | exact w.i.eq (by decide) | exact w.r.eq (by decide))⟩

lemma Valid.inv (r : Valid d p a) : |a.inv| ≤ 2^118 := by
  rcases r with rfl|⟨_,_,f,_⟩
  · norm_num [dark]
  · rw [abs_of_pos f.r0];exact f.r1.trans (by norm_num [U])

lemma Valid.valid_h (r : Valid d p a) (i : ℕ) : |a.h d p i| ≤ 2^229 :=
  (zmul_le r.inv (field_bound ..)).trans (by norm_num)

lemma Test.valid (u : 0 < d) (e : Test d p g t) (r : Placed L g) :
    Valid d p g.a ∧ Valid d p g.b := by
  refine ⟨.inr ⟨L,g.q,r.fst,wave u r.fst e.a⟩,?_⟩
  rw [Spot.b]
  split
  · exact .inl rfl
  · rename_i m;exact .inr ⟨L,g.q,r.snd m,wave u (r.snd m) (e.b m)⟩

lemma comb_word (s : Bool) (f g : Column) (d : ℕ) :
    comb s (zword 256 d f) (zword 256 d g) = zword 256 d (fun i => comb s (f i) (g i)) := by
  cases s <;> simp only [comb,if_true,Bool.false_eq_true,if_false,zadd,zsub]

lemma zcomb_le {x y X Y : ℤ} (s : Bool) (a : |x| ≤ X) (b : |y| ≤ Y) :
    |comb s x y| ≤ X+Y := by unfold comb;split;exact zadd_le a b;exact zsub_le a b

lemma frequency_int (u : p ≤ 1) (v : j < d) (w : d ≤ 512) :
    |2*(j:ℤ)+p| ≤ 2^10 := by rw [abs_le];omega

theorem deriv_entry (m : p ≤ 1) (w : d ≤ 512)
    (u : Valid d p a) (v : Valid d p b) (r : Code d 94 z)
    (e : Code d 29 (2^28*z - derivWord d p (comb s (a.V p) (b.V p))))
    (h : j < d) : |2^28 * field d 94 z j -
        (2*(j:ℤ)+p)*comb s (a.v d p j) (b.v d p j)| ≤ 2^29 := by
  have B (i : ℕ) : |comb s (a.v d p i) (b.v d p i)| ≤ 2^113 :=
    (zcomb_le s (field_bound ..) (field_bound ..)).trans (by norm_num)
  have l : derivWord d p (comb s (a.V p) (b.V p)) =
      zword 256 d (fun i => (2*(i:ℤ)+p)*comb s (a.v d p i) (b.v d p i)) := by
    rw [derivWord,u.packed.2.1,v.packed.2.1,comb_word,index_eq (by decide : 113+2 ≤ 256)
      (by simpa using w : d ≤ 2^9) (fun i _ => B i),zsmul,zsmul,zadd]
    apply zcongr;intro i _;ring
  rw [l,r.eq (by decide),zsmul,zsub] at e
  exact Code.bound (by decide : 29 < 256) (fun i hi => (add_le_add
    (zsub_le (zmul_le (show |(2:ℤ)^28| ≤ 2^28 by norm_num) (field_bound d 94 z i))
      (zmul_le (frequency_int m hi w) (B i))) le_rfl).trans_lt (by norm_num)) e h

theorem east_entry (u : Valid d p a) (v : Valid d p b) (r : Code d 94 z)
    (e : Code d 139 (2^138*z - comb s (a.H p) (b.H p))) (h : j < d) :
    |2^138 * field d 94 z j - comb s (a.h d p j) (b.h d p j)| ≤ 2^139 := by
  rw [u.packed.2.2,v.packed.2.2,comb_word,r.eq (by decide),zsmul,zsub] at e
  exact Code.bound (by decide : 139 < 256) (fun i _ => (add_le_add
    (zsub_le (zmul_le (show |(2:ℤ)^138| ≤ 2^138 by norm_num) (field_bound d 94 z i))
      (zcomb_le s (u.valid_h i) (v.valid_h i))) le_rfl).trans_lt (by norm_num)) e h

theorem fee_entry (u : Valid d p a) (v : Valid d p b) (r : Code d 84 z)
    (e : Code d 29 (2^28*z - (a.F p-b.F p))) (h : j < d) :
    |2^28 * field d 84 z j - (a.f d p j-b.f d p j)| ≤ 2^29 := by
  rw [u.packed.1,v.packed.1,r.eq (by decide),zsmul,zsub,zsub] at e
  exact Code.bound (by decide : 29 < 256) (fun i _ => (add_le_add
    (zsub_le (zmul_le (show |(2:ℤ)^28| ≤ 2^28 by norm_num) (field_bound d 84 z i))
      (zsub_le (field_bound d 111 (a.F p) i) (field_bound d 111 (b.F p) i))) le_rfl).trans_lt
        (by norm_num)) e h

end
end SphericalDesigns.Dense
