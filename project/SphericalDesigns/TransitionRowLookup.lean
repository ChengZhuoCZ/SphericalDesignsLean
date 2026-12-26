import SphericalDesigns.TransitionMass
namespace SphericalDesigns.Construction.Transition.Mass
def offset (i:Fin 50):ℤ:=if rowIx i=25 then -1014 else -960+80*(rowIx i:ℤ)
def width (i:Fin 50):ℤ:=if rowIx i=25 then 2 else 40
private theorem rows:∀i:Fin 50,
   (10586667 + 10*(offset i-width i))*(period i:ℤ)≤10000000*(frequency (period i):ℤ) ∧
   10000000*(frequency (period i):ℤ)≤(10586662 + 10*(offset i+width i))*(period i:ℤ) ∧
   (20000000:ℕ)*(10586664*period i/20000000)<10586662*period i ∧
   10586667*period i<(10586664*period i/20000000+1)*20000000 ∧
   (rowIx i=25 ↔ period i=954) ∧ rowIx i≤25:=by decide

/-- Links each row's actual archived population table to the band's nearest
odd frequency and the correct box; the 954 exceptional row has width 2 ppm. -/
theorem chosen_row (i:Fin 50):
    (frequency (period i):ℤ)=parityNear (nominalRatio*period i) 1 ∧
    |(frequency (period i):ℝ)/period i-(nominalRatio+(offset i:ℝ)/1000000)|≤(width i:ℝ)/1000000 ∧
    (rowIx i=25 ↔ period i=954) ∧ rowIx i≤25:=by
  obtain ⟨a,b,c,d,spec,idx⟩:=rows i
  have L:0<(period i:ℝ):=by unfold period;positivity
  have lo:(10586662/10000000:ℝ)<nominalRatio:=by unfold nominalRatio;linarith [Real.pi_gt_d6]
  have hi:nominalRatio<(10586667/10000000:ℝ):=by unfold nominalRatio;linarith [Real.pi_lt_d6]
  let n:=10586664*period i/20000000
  have c':(20000000:ℝ)*n<10586662*period i:=by exact_mod_cast c
  have d':(10586667:ℝ)*period i<((n:ℝ)+1)*20000000:=by exact_mod_cast d
  have l:=mul_lt_mul_of_pos_right lo L
  have u:=mul_lt_mul_of_pos_right hi L
  have fl:⌊(nominalRatio*period i-1)/2+1/2⌋=(n:ℤ):=by
    apply Int.floor_eq_iff.mpr;push_cast;constructor <;> nlinarith
  have a':(10586667 + 10*((offset i:ℝ)-width i))*(period i:ℝ)≤10000000*(frequency (period i):ℝ):=by exact_mod_cast a
  have b':10000000*(frequency (period i):ℝ)≤(10586662 + 10*((offset i:ℝ)+width i))*(period i:ℝ):=by exact_mod_cast b
  refine ⟨?_,?_,spec,idx⟩
  · unfold parityNear;norm_num only[Int.cast_one];rw[fl];dsimp[n,frequency] <;> push_cast
  · apply abs_le.mpr;constructor
    · rw[le_sub_iff_add_le,le_div_iff₀ L];nlinarith
    · rw[sub_le_iff_le_add,div_le_iff₀ L];nlinarith
end SphericalDesigns.Construction.Transition.Mass
