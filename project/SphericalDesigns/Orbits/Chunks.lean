import SphericalDesigns.Orbits.Certified

/-! An indexed proposition keeps the Boolean computation opaque for
unification when independently checked intervals are concatenated. -/
namespace SphericalDesigns.Orbits.Cfg

structure Checked (c : Cfg) (a n : ℕ) : Prop where
  proof : c.block a n = true

theorem Checked.combine {c : Cfg} {a n m : ℕ} (x : c.Checked a n) (y : c.Checked (a+n) m) :
    c.Checked a (n+m) := ⟨join x.proof y.proof⟩

theorem finish (c : Cfg) (g : c.checkGeometry = true) (h : c.Checked 0 c.d) :
    HasSquareDesign c.t := c.certified g h.proof

end SphericalDesigns.Orbits.Cfg
