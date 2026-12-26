import SphericalDesigns.Interval.WaveRecurrences

namespace SphereCert.Support

structure SqrtSlot where
  p : ℕ
  q : ℕ
  lo : ℕ
  hi : ℕ
def SqrtSlot.valid (a:SqrtSlot) (S:ℕ) : Prop :=
  0<a.q ∧ a.lo^2*a.q≤S^2*a.p ∧ S^2*a.p≤a.hi^2*a.q
instance (a:SqrtSlot) (S:ℕ) : Decidable (a.valid S) := by unfold SqrtSlot.valid;infer_instance
noncomputable def SqrtSlot.value (a:SqrtSlot) : ℝ := Real.sqrt ((a.p:ℝ)/a.q)
def SqrtSlot.box (a:SqrtSlot) : ZBox := ⟨a.lo,a.hi⟩
theorem SqrtSlot.sound {a:SqrtSlot} {S:ℕ} (h:a.valid S) :
    a.box.Holds S a.value := by
  obtain ⟨hq,lo,hi⟩:=h
  simpa only [SqrtSlot.box,SqrtSlot.value,ZBox.Holds,Int.cast_natCast] using sqrtRange hq lo hi

theorem ZBox.weaken {a b:ZBox} {S:ℤ} {x:ℝ}
    (h:a.Holds S x) (lo:b.lo≤a.lo) (hi:a.hi≤b.hi) : b.Holds S x := by
  exact ⟨(show (b.lo:ℝ)≤a.lo by exact_mod_cast lo).trans h.1,
    h.2.trans (show (a.hi:ℝ)≤b.hi by exact_mod_cast hi)⟩

noncomputable def realPair (c β:ℕ→ℝ) (x y:ℝ) : ℕ→ℝ×ℝ
  | 0 => (0,y)
  | n+1 => let v:=realPair c β x y n
           (v.2,c n*x*v.2-β n*v.1)

theorem realPair_box {S:ℤ} {C b:ℕ→ℝ} {c β:ℕ→ZBox} {x y:ℝ} {X Y:ZBox}
    (hs:0<S) (hC:∀j,(c j).Holds S (C j)) (hB:∀j,(β j).Holds S (b j))
    (hx:X.Holds S x) (hy:Y.Holds S y) (n:ℕ) :
    let z:=evalWaves S c β X ⟨0,0⟩ Y n
    let r:=realPair C b x y n
    z.1.Holds S r.1 ∧ z.2.Holds S r.2 := by
  induction n with
  | zero=>exact ⟨by simp [evalWaves,realPair,ZBox.Holds],hy⟩
  | succ n ih=> exact ⟨ih.2,stepB_sound hs (hC n) (hB n) hx ih.1 ih.2⟩

theorem realPair_box_fin {S:ℤ} {C b:ℕ→ℝ} {c β:ℕ→ZBox} {x y:ℝ} {X Y:ZBox}
    (hs:0<S) (hx:X.Holds S x) (hy:Y.Holds S y) (n:ℕ)
    (hC:∀j<n,(c j).Holds S (C j)) (hB:∀j<n,(β j).Holds S (b j)) :
    let z:=evalWaves S c β X ⟨0,0⟩ Y n
    let r:=realPair C b x y n
    z.1.Holds S r.1 ∧ z.2.Holds S r.2 := by
  induction n with
  | zero=>exact ⟨by simp [evalWaves,realPair,ZBox.Holds],hy⟩
  | succ n ih=>
    have prev:=ih (fun j hj => hC j (by omega)) (fun j hj => hB j (by omega))
    exact ⟨prev.2,stepB_sound hs (hC n (by omega)) (hB n (by omega)) hx prev.1 prev.2⟩

/-- A shared diagonal-normalization factor can be pulled out for all columns
of a row, rather than normalizing each associated Legendre polynomial separately. -/
theorem realPair_scaled (c β:ℕ→ℝ) (x y h:ℝ) (n:ℕ) :
    (realPair c β x (h*y) n).1=h*(realPair c β x y n).1 ∧
    (realPair c β x (h*y) n).2=h*(realPair c β x y n).2 := by
  induction n with
  | zero=>simp [realPair]
  | succ n ih=>
    exact ⟨ih.2,by simp only [realPair,ih.1,ih.2];ring⟩

#print axioms realPair_box
end SphereCert.Support
