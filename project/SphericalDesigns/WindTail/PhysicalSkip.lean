import SphericalDesigns.WindTail.OriginalSites
import SphericalDesigns.OmittedSites
namespace SphericalDesigns.Mask.Tail
open Real Finset SphericalDesigns.Wind SphericalDesigns.Construction.Window
noncomputable section
set_option maxHeartbeats 400000
def nonphysical(n j:ℕ):Set ℤ:={k|k≠0 ∨ n≤j ∨ levelN n j<45}
lemma high_distant {L n j:ℕ}(l:0<(L:ℝ))(jm:j<2*n+1)(hl:2≤mesh L (2*n+1))(hu:mesh L (2*n+1)≤6)
 {e:ℝ}(he:|e|≤1/2){k:ℤ}(skip:k∈nonphysical n j):
 centerAt L (2*n+1) j+e+2*π*L*k+280≤550 ∨
 π*L-550+280≤centerAt L (2*n+1) j+e+2*π*L*k:=by
 let h:=mesh L (2*n+1);let c:=centerAt L (2*n+1) j;let P:=π*L
 have hp:0≤h:=by dsimp[h];linarith only[hl]
 have Pp:0≤P:=mul_nonneg pi_pos.le l.le
 have mid:(n+1/2:ℝ)*h=P:=by dsimp[h,mesh,Tperiod,P];push_cast;field_simp <;>ring
 have ce:c=((j:ℝ)+3/4)*h:=by dsimp[c,centerAt,h];ring
 have ee:=abs_le.mp he
 have jl:(j:ℝ)≤2*(n:ℝ):=by exact_mod_cast (show j≤2*n by omega)
 have e1:0≤c+e:=by rw[ce];nlinarith only[ee.1,hl,mul_nonneg (Nat.cast_nonneg j) hp]
 have e2:c+e≤2*P:=by rw[←mid,ce];nlinarith only[ee.2,hl,mul_le_mul_of_nonneg_right jl hp]
 rw[mul_assoc (2:ℝ) π (L:ℝ)]
 change c+e+2*P*k+280≤550 ∨ P-550+280≤c+e+2*P*k
 rcases lt_trichotomy k 0 with km|kz|kp
 · left;have u:(k:ℝ)≤ -1:=by exact_mod_cast (show k≤ -1 by omega)
   linarith only[e2,mul_le_mul_of_nonneg_left u (show 0≤2*P by positivity)]
 · subst k;norm_num only[Int.cast_zero,mul_zero,add_zero]
   rcases skip with bad|other
   · exact (bad rfl).elim
   rcases other with nj|d
   · right;rw[←mid,ce];have hnj:(n:ℝ)≤j:=by exact_mod_cast nj
     linarith only[ee.1,hl,mul_le_mul_of_nonneg_right hnj hp]
   · by_cases jj:j<n
     · change min j (n-1-j)<45 at d
       rcases (min_lt_iff.mp d) with d|d
       · left;rw[ce];have v:(j:ℝ)≤44:=by exact_mod_cast (show j≤44 by omega)
         nlinarith only[ee.2,hu,mul_le_mul_of_nonneg_right v hp]
       · right;rw[←mid,ce]
         have v:(n:ℝ)≤j+45:=by exact_mod_cast (show n≤j+45 by omega)
         nlinarith only[ee.1,hu,mul_le_mul_of_nonneg_right v hp]
     · right;rw[←mid,ce];have v:(n:ℝ)≤j:=by exact_mod_cast le_of_not_gt jj
       linarith only[ee.1,hl,mul_le_mul_of_nonneg_right v hp]
 · right;have u:1≤(k:ℝ):=by exact_mod_cast (show 1≤k by omega)
   linarith only[e1,Pp,mul_le_mul_of_nonneg_left u (show 0≤2*P by positivity)]
theorem high_omitted_cost {L n j:ℕ}(l:950≤(L:ℝ))(jm:j<2*n+1)(hl:2≤mesh L (2*n+1))(hu:mesh L (2*n+1)≤6)
 {e:ℝ}(he:|e|≤1/2):
 let f:=fun k:nonphysical n j=>weightedWindow L 550 (centerAt L (2*n+1) j+e+2*π*L*(k.val:ℝ))
 Summable f ∧ (∑'k,f k)<15/100000:=by
 have q:=all_omitted_copies (L:=(L:ℝ)) (b:=550) (T:=280) (t:=centerAt L (2*n+1) j+e) (by linarith) (by norm_num)
   (by nlinarith only[mul_le_mul_of_nonneg_right Real.pi_gt_three.le (l.trans' (by norm_num:0≤(950:ℝ))),l])
   (by dsimp[speed];linarith only[Real.pi_lt_d6]) (nonphysical n j)
   (fun _ h=>high_distant (by linarith only[l]) jm hl hu he h)
 exact ⟨q.1,q.2.trans_lt losses.2.2.1⟩
#print axioms high_omitted_cost
end
end SphericalDesigns.Mask.Tail
