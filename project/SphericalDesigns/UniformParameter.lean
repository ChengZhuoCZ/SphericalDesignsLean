import SphericalDesigns.UniformGeometry
import Mathlib.Analysis.Real.Pi.Bounds
namespace SphericalDesigns.Construction
noncomputable section
def nominalRatio : ℝ:=2*Real.pi/(5935/1000)
def relativeBox (i: Fin 25):ℝ:=(-960+80*(i:ℝ))/1000000

/-- The 25 computed parameter boxes literally cover the entire continuous
nearest-odd counting window, with both terminal edges included. -/
lemma choose_box (a:ℝ) (d:|a-nominalRatio|≤1/1000):
    ∃i:Fin 25, |a-(nominalRatio+relativeBox i)|≤40/1000000:=by
  let z:=(1000000*(a-nominalRatio)+1000)/80
  have dd:=abs_le.mp d
  have zl:0≤z:=by dsimp[z];linarith
  have zh:z≤25:=by dsimp[z];linarith
  let n:=⌊z⌋₊
  have nl:(n:ℝ)≤z:=Nat.floor_le zl
  have nh:z<(n:ℝ)+1:=Nat.lt_floor_add_one _
  by_cases eq:n<25
  · refine ⟨⟨n,eq⟩,abs_le.mpr ⟨?_,?_⟩⟩ <;> dsimp only [relativeBox,Fin.val_mk] <;> dsimp only [z] at nl nh <;> linarith
  · have b:(25:ℝ)≤n:=by exact_mod_cast (Nat.le_of_not_gt eq)
    refine ⟨⟨24,by decide⟩,?_⟩
    have ez:z=25:=by linarith
    norm_num [relativeBox]
    rw[abs_le];dsimp[z] at ez;constructor <;> linarith

/-- Page 2: the chosen M is positive and odd, so n is an actual positive
integer; all the period, range and parameter-box bounds hold simultaneously
for every integer L≥1000. -/
theorem uniform_parameters (L:ℕ)(hl:1000≤L):
    ∃n:ℕ, 512<n ∧
      (2*(n:ℤ)+1=parityNear (nominalRatio*L) 1) ∧
      let a:ℝ:=(2*(n:ℝ)+1)/L
      (5929/1000<2*Real.pi/a ∧ 2*Real.pi/a<5941/1000) ∧
      ∃i:Fin 25, |a-(nominalRatio+relativeBox i)|≤40/1000000:=by
  let M:=parityNear (nominalRatio*L) 1
  let a:ℝ:=(M:ℝ)/L
  have b:|a-nominalRatio|≤1/1000:=ratio_window nominalRatio L hl
  have b':=abs_le.mp b
  have pl:=Real.pi_gt_d6
  have pu:=Real.pi_lt_d6
  have lo:0<a:=by unfold nominalRatio at b';linarith
  have lL:(1000:ℝ)≤L:=by exact_mod_cast hl
  have ml:1026<(M:ℝ):=by
    have s:(1027/1000:ℝ)<a:=by unfold nominalRatio at b';linarith
    have lpos:0<(L:ℝ):=by linarith
    have sr:1027/1000*(L:ℝ)<(M:ℝ):=(lt_div_iff₀ lpos).mp s
    linarith
  have mi:(1026:ℤ)<M:=by exact_mod_cast ml
  have par:M%2=1:=parityNear_mod (nominalRatio*L) 1
  let n:ℕ:=((M-1)/2).toNat
  have mid:(n:ℤ)=(M-1)/2:=Int.toNat_of_nonneg (by omega)
  have ms:2*(n:ℤ)+1=M:=by omega
  have mr:2*(n:ℝ)+1=M:=by exact_mod_cast ms
  refine ⟨n,?_,ms,?_⟩
  · exact_mod_cast (show (512:ℤ)<n by omega)
  · change (_ ∧ _) ∧ _
    rw[mr]
    refine ⟨⟨?_,?_⟩, choose_box a b⟩
    · apply (lt_div_iff₀ lo).mpr;unfold nominalRatio at b';linarith
    · apply (div_lt_iff₀ lo).mpr;unfold nominalRatio at b';linarith
end
end SphericalDesigns.Construction
