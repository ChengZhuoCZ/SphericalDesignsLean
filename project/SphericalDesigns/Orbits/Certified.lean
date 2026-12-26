import SphericalDesigns.Orbits.Linear
import SphericalDesigns.Orbits.Geometry

/-! The conclusion only mentions the target degree. All numeric inputs
are arbitrary, and acceptance checks can be proved in independent blocks. -/
namespace SphericalDesigns.Orbits.Cfg
set_option maxHeartbeats 900000
variable (c : Cfg)

def checkAt (r k i : ℕ) :=
  c.checkBase r k && c.checkQuad r k && checkAll (c.checkSlope r k) c.n &&
  checkAll (c.checkLinear r k i) c.d

def checkRow (i : ℕ) := c.checkAt (c.row i).r (c.row i).k i

def block (a n : ℕ) := checkAll (fun i => c.checkRow (a+i)) n

variable {c} {a n m : ℕ}

theorem join (x : c.block a n = true) (y : c.block (a+n) m = true) :
    c.block a (n+m) = true := by
  rw [block,checkAll_spec] at *
  intro i hi
  by_cases h : i < n
  · exact x i h
  · simpa only [Nat.add_assoc,Nat.add_sub_of_le (Nat.le_of_not_lt h)] using y (i-n) (by omega)

theorem certified (c : Cfg) (g : c.checkGeometry = true) (h : c.block 0 c.d = true) :
    HasSquareDesign c.t := by
  simp only [checkGeometry,Bool.and_eq_true] at g
  obtain ⟨⟨cfg,box⟩,sep⟩ := g
  have p := c.params cfg
  simp only [block,checkAll_spec,zero_add,checkRow,checkAt,Bool.and_eq_true] at h
  refine correct p.bp p.card p.small p.ep p.eu (by exact_mod_cast p.tp : (0:ℝ)<c.T)
    (fun i => p.room i ((checkAll_spec ..).mp box i i.isLt)) (p.sep sep)
    _ (c.covers p.bp p.dim) ?_ ?_ ?_
  · exact fun i => p.base _ _ (h i i.isLt).1.1.1
  · exact fun i j => p.linear _ _ i j
      ((checkAll_spec ..).mpr (h i i.isLt).1.2) ((h i i.isLt).2 j j.isLt)
  · exact fun i => p.quad _ _ (h i i.isLt).1.1.2

end SphericalDesigns.Orbits.Cfg
