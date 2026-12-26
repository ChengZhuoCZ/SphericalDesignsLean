import SphericalDesigns.UniformParameter
namespace SphericalDesigns.Construction.Transition
noncomputable section

private def ix (i:Fin 50):ℕ:=i.val+950
private def count (i:Fin 50):ℕ:=10586664*ix i/20000000
private def freq (i:Fin 50):ℕ:=2*count i+1
private theorem cert :∀i:Fin 50, 502≤count i ∧
  20000000*count i<10586662*ix i ∧ 10586667*ix i<(count i+1)*20000000 ∧
  (if ix i=954 then
     (10586667-10160)*ix i≤freq i*10000000 ∧ freq i*10000000≤(10586662-10120)*ix i
   else (10586667-10000)*ix i≤freq i*10000000 ∧ freq i*10000000≤(10586662+10000)*ix i):=by decide

/-- Every degree in the transition strip chooses its own nearest admissible
odd M. Exactly 954 requires the additional box centered at -1014 ppm,
with radius 2 ppm. The returned n is at least 502. -/
theorem cover (L:ℕ)(hl:950≤L)(hh:L<1000) :
  ∃n:ℕ, 502≤n ∧ (2*(n:ℤ)+1=parityNear (nominalRatio*L) 1) ∧
  let a:ℝ:=(2*(n:ℝ)+1)/L
  if L=954 then |a-(nominalRatio-1014/1000000)|≤2/1000000
  else ∃j:Fin 25,|a-(nominalRatio+relativeBox j)|≤40/1000000:=by
  let i:Fin 50:=⟨L-950,by omega⟩
  have li:ix i=L:=by dsimp[i,ix];omega
  have raw:=cert i
  rw[li] at raw
  obtain ⟨nn,na,nb,which⟩:=raw
  have lp:0<(L:ℝ):=by exact_mod_cast (show 0<L by omega)
  have lo:(10586662/10000000:ℝ)<nominalRatio:=by unfold nominalRatio;linarith[Real.pi_gt_d6]
  have hi:nominalRatio<(10586667/10000000:ℝ):=by unfold nominalRatio;linarith[Real.pi_lt_d6]
  have x0:(20000000:ℝ)*count i<10586662*L:=by exact_mod_cast na
  have x1:(10586667:ℝ)*L<((count i:ℝ)+1)*20000000:=by exact_mod_cast nb
  have fa:(count i:ℝ)≤(nominalRatio*L-1)/2+1/2:=by
    nlinarith[mul_lt_mul_of_pos_right lo lp]
  have fb:(nominalRatio*L-1)/2+1/2<(count i:ℝ)+1:=by
    nlinarith[mul_lt_mul_of_pos_right hi lp]
  have fl:⌊(nominalRatio*L-1)/2+1/2⌋=(count i:ℤ):=Int.floor_eq_iff.mpr ⟨by simpa using fa,by simpa using fb⟩
  refine ⟨count i,nn,?_,?_⟩
  · unfold parityNear;norm_num only [Int.cast_one];rw[fl]
  · dsimp only
    by_cases ex:L=954
    · simp only [if_pos ex] at which ⊢
      obtain ⟨a,b⟩:=which
      norm_num [freq] at a b
      have v: (10576507:ℝ)*L≤(2*(count i:ℝ)+1)*10000000:=by exact_mod_cast a
      have w: (2*(count i:ℝ)+1)*10000000≤10576542*L:=by exact_mod_cast b
      have lower:=mul_lt_mul_of_pos_right lo lp
      have upper:=mul_lt_mul_of_pos_right hi lp
      apply abs_le.mpr
      constructor
      · rw[le_sub_iff_add_le,le_div_iff₀ lp];nlinarith
      · rw[sub_le_iff_le_add,div_le_iff₀ lp];nlinarith
    · simp only [if_neg ex] at which ⊢
      obtain ⟨a,b⟩:=which
      norm_num [freq] at a b
      have v:(10576667:ℝ)*L≤(2*(count i:ℝ)+1)*10000000:=by exact_mod_cast a
      have w:(2*(count i:ℝ)+1)*10000000≤10596662*L:=by exact_mod_cast b
      have lower:=mul_lt_mul_of_pos_right lo lp
      have upper:=mul_lt_mul_of_pos_right hi lp
      apply choose_box;apply abs_le.mpr;constructor
      · rw[le_sub_iff_add_le,le_div_iff₀ lp];nlinarith
      · rw[sub_le_iff_le_add,div_le_iff₀ lp];nlinarith
end
end SphericalDesigns.Construction.Transition
