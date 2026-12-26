import SphericalDesigns.Dense.AxialCode

/-! From exact integers to the true trigonometric moments of the seed. -/
namespace SphericalDesigns.Dense
open Real Finset Polar
open scoped RealInnerProductSpace
noncomputable section
set_option maxHeartbeats 2300000
set_option maxRecDepth 8192
open VerifiedDot
variable {A : Chart} {E O : Data} {ps : List Plan} {d p i t : ℕ} {g : Spot}

def testCos (i : ℕ) (θ _φ : ℝ) := waveF 0 θ i
def moment (A : Chart) (i : ℕ) := ∑ x : Node A, waveF 0 (theta x) i

lemma cos_flip (i : ℕ) (θ φ : ℝ) : testCos i (π-θ) φ = testCos i θ φ := by
  have h := phi_flip 0 (2*i+0) θ
  rw [show (-1:ℝ)^(2*i+0)=1 by rw [Nat.add_zero,pow_mul];simp] at h
  simpa only [testCos,wave_phi,if_true,one_mul] using h

lemma pair_cos {L : ℕ} (w : Placed L g) (i : ℕ) :
    pairTotal g (testCos i) = g.q*(g.a.f0 0 i+g.b.f0 0 i) := by
  simp only [pairTotal,testCos,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul,Beam.f0,w.fst.apply]
  by_cases h : g.q=13
  · simp [Spot.p,Spot.b,h,dark,Beam.constAt]
  · rw [show g.p=g.q from if_neg h,Spot.b,if_neg h,(w.snd h).apply,mul_add]

lemma moment_value (w : Layout A) (i : ℕ) :
    moment A i = (∑ j : Layer A, 2*((A.atLayer j).q:ℝ)*
      ((A.atLayer j).a.f0 0 i+(A.atLayer j).b.f0 0 i))+A.mid*equator i := by
  change (∑ x : Node A, testCos i (theta x) (phi x)) = _
  rw [seed_sum A _ (cos_flip i)]
  congr 1
  · apply sum_congr rfl;intro j _
    rw [pair_cos (w.place j)];ring
  · simp only [testCos,eq_mid (by decide : 0≤1),sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]

lemma pair_near (z : Ready A E O ps) (m : g ∈ A.spots) (u : i < dim E) :
    |((axialPair (dim E) i g:ℤ):ℝ)/Z-2*g.q*(g.a.f0 0 i+g.b.f0 0 i)| ≤ 2/10^23 := by
  obtain ⟨f,r⟩ := z.beams m
  have b := (data_shape z.even).width.2
  have l := add_bound (f.accuracy (by decide) b u).1 (r.accuracy (by decide) b u).1
  have q : |2*(g.q:ℝ)| ≤ 4096 := by
    have j : (g.q:ℝ) < 2048 := by exact_mod_cast ((layout z.geo).has _ m).high
    rw [abs_of_nonneg (by positivity)];linarith only [j]
  apply le_trans _ ((mul_bound q l).trans (by norm_num : (4096:ℝ)*(2/10^27+2/10^27) ≤ 2/10^23))
  unfold axialPair;push_cast
  exact le_of_eq (congrArg abs (by ring))

lemma axial_value (z : Ready A E O ps) (u : i < dim E) :
    (axialCode A E i:ℝ)/Z = (∑ j, (axialPair (dim E) i (A.atLayer j):ℝ)/Z)+A.mid*equator i := by
  rw [axialCode,at_sum,mid_eq (data_shape z.even).middle (of_matches z.eSamples).center u]
  push_cast
  rw [add_div,sum_div,cast_one,equator]
  congr 1
  unfold Z T
  ring

theorem Ready.axial_near (z : Ready A E O ps) (u : i < dim E) :
    |(axialCode A E i:ℝ)/Z-moment A i| ≤ 6/10^21 := by
  rw [axial_value z u,moment_value (layout z.geo),add_sub_add_right_eq_sub,←sum_sub_distrib]
  refine (abs_sum_le_sum_abs ..).trans ((sum_le_sum fun j _ =>
    pair_near (g:=A.atLayer j) z (List.get_mem ..) u).trans ?_)
  rw [sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]
  have b : (A.spots.length:ℝ) ≤ 271 := by exact_mod_cast (layout z.geo).num
  linarith only [b]

lemma Ready.axial_target (z : Ready A E O ps) (u : i < dim E) :
    |(axialCode A E i:ℝ)/Z-2*A.L^2*((cd (i+512):ℝ)/2^164)| ≤ 1/2^33 := by
  have b : |(axialDiff A E i:ℝ)| ≤ 2^131 := by exact_mod_cast z.decoded u
  have e : (axialCode A E i:ℝ)/Z-2*A.L^2*((cd (i+512):ℝ)/2^164) =
      (axialDiff A E i:ℝ)/2^164 := by
    unfold Z axialDiff;push_cast;ring
  rw [e,abs_div,abs_of_pos (by norm_num : 0 < (2:ℝ)^164)]
  exact (div_le_div_of_nonneg_right b (by norm_num)).trans (by norm_num)

theorem Ready.moment_bound (z : Ready A E O ps) (u : i < dim E) :
    |moment A i-2*A.L^2*Cint i| ≤ 2/10^10 := by
  have v := (data_shape z.even).width.2
  have b := Cint_error (i+512) (by omega)
  rw [show normIndex (i+512)=i by unfold normIndex;omega] at b
  have l : (A.L:ℝ) ≤ 999 := by exact_mod_cast (layout z.geo).high
  have s : |2*(A.L:ℝ)^2| ≤ 2*999^2 := by
    rw [abs_of_nonneg (by positivity)]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) l 2) (by norm_num)
  have c := mul_bound s b
  rw [mul_sub] at c
  rw [abs_le] at c ⊢
  constructor <;> linarith only [c,abs_le.mp (z.axial_target u),abs_le.mp (z.axial_near u)]

end
end SphericalDesigns.Dense

