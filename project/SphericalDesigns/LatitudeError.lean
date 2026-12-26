import SphericalDesigns.UniformGeometry
open Real Finset
open scoped BigOperators
namespace SphericalDesigns.Grid
noncomputable section

def pitch (n:ℕ):ℝ:=2*π/(2*(n:ℝ)+1)
def sampleθ (n j:ℕ):ℝ:=pitch n*((j:ℝ)+3/4)
def Scoef (n:ℕ) (m:ℤ):ℝ:=1/(4*sin (((m:ℝ)*pitch n)/4))

/-- True integer formula for all in-band frequencies, including 0
(where both sides are exactly zero by Lean's total division). -/
theorem sin_grid (n:ℕ) (m:ℤ) (band:|m|<2*(n:ℤ)+1):
    (∑ j∈range n,sin ((m:ℝ)*sampleθ n j))=(1-(-1:ℝ)^m)*Scoef n m :=by
  by_cases zm:m=0
  · subst m;simp
  have den:0<2*(n:ℝ)+1:=by positivity
  have h:|(m:ℝ)|<2*(n:ℝ)+1:=by exact_mod_cast band
  have pitchP:0<pitch n:=by unfold pitch;positivity
  have hb:|(m:ℝ)*pitch n|<2*π:=by
    rw[abs_mul,abs_of_pos pitchP];unfold pitch
    rw[←mul_div_assoc];apply (div_lt_iff₀ den).mpr;nlinarith only [mul_pos (sub_pos.mpr h) pi_pos]
  have ph: ((m:ℝ)*pitch n)*((n:ℝ)+1/2)=(m:ℝ)*π:=by unfold pitch;field_simp <;>ring
  have eq:=sine_sum_in_band n m ((m:ℝ)*pitch n) ph zm hb
  simpa only [sampleθ,mul_assoc,Scoef,div_eq_mul_inv,one_mul] using eq

/-- Fourier cosine test after the preliminary first moment on the corrected
ring centers, before subtracting the desired integral. -/
def preliminary (n:ℕ) (k:ℤ) (amplitude ux c:ℝ):ℝ:=
  c*∑ j∈range n,(amplitude*sin (sampleθ n j)*cos ((k:ℝ)*sampleθ n j)-
                  ux*cos (sampleθ n j)*sin ((k:ℝ)*sampleθ n j))

theorem preliminary_all (n:ℕ) (k:ℤ) (A X c:ℝ)
    (bp:|1+k|<2*(n:ℤ)+1) (bm:|1-k|<2*(n:ℤ)+1):
  preliminary n k A X c =
   c/2*((A-X)*(1-(-1:ℝ)^(1+k))*Scoef n (1+k)+
        (A+X)*(1-(-1:ℝ)^(1-k))*Scoef n (1-k)) :=by
  have ident (x:ℝ) : A*sin x*cos ((k:ℝ)*x)-X*cos x*sin ((k:ℝ)*x)=
      (A-X)/2*sin (((1+k:ℤ):ℝ)*x)+(A+X)/2*sin (((1-k:ℤ):ℝ)*x) :=by
    push_cast;rw[add_mul,sub_mul,one_mul,sin_add,sin_sub];ring
  simp only [preliminary,ident,sum_add_distrib,←mul_sum,sin_grid _ _ bp,sin_grid _ _ bm]
  ring
theorem preliminary_even (n:ℕ) {k:ℤ} (hk:Even k) (A X c:ℝ)
    (bp:|1+k|<2*(n:ℤ)+1) (bm:|1-k|<2*(n:ℤ)+1):
  preliminary n k A X c = c*((A-X)*Scoef n (1+k)+(A+X)*Scoef n (1-k)) :=by
  obtain ⟨j,hk⟩:=hk
  have op:Odd (1+k):= ⟨j,by omega⟩
  have om:Odd (1-k):= ⟨-j,by omega⟩
  rw[preliminary_all _ _ A X c bp bm,op.neg_one_zpow,om.neg_one_zpow];ring
theorem preliminary_odd (n:ℕ) {k:ℤ} (hk:Odd k) (A X c:ℝ)
    (bp:|1+k|<2*(n:ℤ)+1) (bm:|1-k|<2*(n:ℤ)+1):
  preliminary n k A X c=0 :=by
  obtain ⟨j,hk⟩:=hk
  have op:Even (1+k):= ⟨j+1,by omega⟩
  have om:Even (1-k):= ⟨-j,by omega⟩
  simp [preliminary_all _ _ A X c bp bm,op.neg_one_zpow,om.neg_one_zpow]
end
end SphericalDesigns.Grid
