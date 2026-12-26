import SphericalDesigns.Dense.Seed

/-! Involutions on the original label type, including equator points
and both choices of the origin of a regular polygon. -/
namespace SphericalDesigns.Dense
open Real Finset
open Construction.Latitude.PhysicalMass954.BoxCert (polygonAngle)
noncomputable section
set_option maxHeartbeats 1600000
set_option maxRecDepth 8192
variable {A : Chart} {g : Spot} {q : ℕ}

def turn (i : Fin q) : Fin q :=
  if h : i.val=0 then i else ⟨q-i.val,by omega⟩

lemma turn_twice (i : Fin q) : turn (turn i)=i := by
  unfold turn;split
  next h => rfl
  next h =>
    rw [dif_neg (by simp;omega)]
    exact Fin.ext (Nat.sub_sub_self i.isLt.le)

def reverseWing : Wing g → Wing g := Sum.map turn Fin.rev

lemma reverse_twice (i : Wing g) : reverseWing (reverseWing i) = i := by
  cases i <;> simp [reverseWing,turn_twice]

def reflectZ : Node A → Node A :=
  Sum.map (fun (x,b) => (x,!b)) id

def reflectY : Node A → Node A :=
  Sum.map (fun (x,b) => (⟨x.1,reverseWing x.2⟩,b)) turn

def swapZ (A : Chart) : Equiv.Perm (Node A) :=
  Function.Involutive.toPerm reflectZ (by
    rintro (⟨x,b⟩|i) <;> simp [reflectZ])

def swapY (A : Chart) : Equiv.Perm (Node A) :=
  Function.Involutive.toPerm reflectY (by
    rintro (⟨⟨j,x⟩,b⟩|i) <;> simp [reflectY,reverse_twice,turn_twice])

lemma z_angles (i : Node A) :
    theta (swapZ A i)=π-theta i ∧ phi (swapZ A i)=phi i := by
  change theta (reflectZ i)=π-theta i ∧ phi (reflectZ i)=phi i
  rcases i with ⟨x,b⟩|i
  · cases b <;> simp [theta,phi,mirror,reflectZ]
  · simp [theta,phi,reflectZ];ring

lemma turn_angle (i : Fin q) :
    polygonAngle q 0 (turn i) = -polygonAngle q 0 i ∨
    polygonAngle q 0 (turn i) = 2*π-polygonAngle q 0 i := by
  unfold turn
  split
  next h => left;simp [polygonAngle,h]
  next =>
    have qp : 0 < (q:ℝ) := by exact_mod_cast (by omega : 0<q)
    right
    simp only [polygonAngle,Nat.cast_sub i.isLt.le]
    field_simp;ring

lemma reverse_angle (i : Wing g) :
    azimuth (reverseWing i) = -azimuth i ∨ azimuth (reverseWing i) = 2*π-azimuth i := by
  cases i with
  | inl i => exact turn_angle i
  | inr i =>
    have qp : 0 < (g.p:ℝ) := by exact_mod_cast (by have := i.isLt;omega : 0<g.p)
    right
    change polygonAngle g.p (1/2) i.rev = 2*π-polygonAngle g.p (1/2) i
    rw [polygonAngle,polygonAngle,Fin.val_rev,Nat.cast_sub (by omega),Nat.cast_add,
      Nat.cast_one]
    field_simp;ring

lemma y_angles (i : Node A) :
    theta (swapY A i)=theta i ∧
    (∀ m : ℕ, cos (m*phi (swapY A i))=cos (m*phi i)) ∧
    (∀ m : ℕ, sin (m*phi (swapY A i)) = -sin (m*phi i)) := by
  have a : phi (swapY A i) = -phi i ∨ phi (swapY A i) = 2*π-phi i := by
    rcases i with ⟨⟨j,x⟩,b⟩|i
    · exact reverse_angle x
    · exact turn_angle i
  constructor
  · change theta (reflectY i)=_
    rcases i with ⟨⟨j,x⟩,b⟩|i
    · cases x <;> rfl
    · rfl
  rcases a with a|a
  · simp [a]
  · simp [a,mul_sub,cos_nat_mul_two_pi_sub,sin_nat_mul_two_pi_sub]

end
end SphericalDesigns.Dense
