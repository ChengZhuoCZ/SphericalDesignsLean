import SphericalDesigns.Interval.AnalyticToCells
namespace SphereCert.Support
namespace Seed313
set_option maxRecDepth 60000
set_option maxHeartbeats 0
def A : ℕ := 64596733986592
def D : ℕ := 2^52
def B : ℕ := 2^160
def S : ℤ := 2^40
noncomputable def theta : ℝ := A / (D:ℝ)
def ang : ZBox := ⟨(A:ℤ)*2^108,(A:ℤ)*2^108⟩
def sn : ZBox := padOne (polyBox (B:ℤ) ang (fun k => (trigSigns k).1) 61)
def cs : ZBox := padOne (polyBox (B:ℤ) ang (fun k => (trigSigns k).2) 61)
def inside (xc:ℤ) (z:ZBox) : Prop := (xc-1)*(B:ℤ)<S*z.lo ∧ S*z.hi<(xc+1)*(B:ℤ)
instance (xc:ℤ) (z:ZBox):Decidable (inside xc z) := by unfold inside;infer_instance

/-- One concrete input from the author's machine-readable ring seed, verified only
by the ordinary Lean kernel. Neither the proposed endpoints nor the program output
are assumed; the kernel evaluates the rational Taylor boxes independently. -/
theorem actualFirstRing :
    |Real.sin theta-(15770146259:ℝ)/S| < 1/(S:ℝ) ∧
    |Real.cos theta-(1099398527424:ℝ)/S| < 1/(S:ℝ) := by
  have hA:0<A := by decide
  have hD:0<D := by decide
  have hBD:50*A<157*D := by decide
  have hb:0<B := by decide
  have hs:0<S := by decide
  have hp:0<(B:ℤ) := by exact_mod_cast hb
  have ha:ang.Holds (B:ℤ) theta := by norm_num[ang,B,D,A,theta,ZBox.Holds]
  have ht:=dyadic_angles hA hD hBD
  have hc:4^(61+1)*B ≤ (61+1).factorial := by decide
  obtain ⟨hsi,hco⟩:=verifiedTrig hb ha ht.1 ht.2.1.le hc
  have se:inside 15770146259 sn := by decide
  have ce:inside 1099398527424 cs := by decide
  exact ⟨center_exact hp hs hsi se.1 se.2,center_exact hp hs hco ce.1 ce.2⟩
#print axioms actualFirstRing
end Seed313
end SphereCert.Support
