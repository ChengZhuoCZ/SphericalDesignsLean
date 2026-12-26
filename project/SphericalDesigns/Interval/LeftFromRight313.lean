import SphericalDesigns.Interval.LeftCenterDefs
import SphericalDesigns.Interval.LastBlock313Verified
import SphericalDesigns.Interval.AllBands
namespace SphereCert.Support.Seed313.Endpoint.LastBlock.F313
set_option maxRecDepth 80000
set_option maxHeartbeats 900000

def headerLeft:AllBands.Band:=⟨314,293,313,293,82⟩
noncomputable def geomWeightL (g:GroupInfo) (w:RowTag):ℝ:=
  let f:=AllBands.squaredWeight headerLeft g w
  Real.sqrt ((f.1:ℝ)/f.2)
noncomputable def geomLeft (r i:ℕ):ℝ:=
  let g:=rawRow r
  let t:=tag r
  geomWeightL g t*comboReal t.combo
    (trueWave g.angleLeft i (kn i) (rr i) t.east)
    (trueWave (if g.r=0 then g.angleLeft else g.angleRight) i (kn i) (rr i) t.east)

/-- Generic order endpoint normalization for a square-root magnitude with a possibly
negative signed coefficient already represented by its nonnegative absolute value. -/
theorem positive_rescale (x v b e:ℝ) (hx:0≤x) (hv:0≤v) (hb:0<b) (he:0<e):
    Real.sqrt (x*b^2/(v*b^2))=(e/b)*Real.sqrt (x*b^2/(v*e^2)) := by
  by_cases vz:v=0
  · simp[vz]
  have vp:0<v:=lt_of_le_of_ne hv (Ne.symm vz)
  apply (sq_eq_sq₀ (Real.sqrt_nonneg _) (by positivity)).mp
  rw[Real.sq_sqrt (by positivity),mul_pow,Real.sq_sqrt (by positivity)]
  field_simp [vp.ne',hb.ne',he.ne'] <;> ring

private theorem weights_formula (g:GroupInfo) (s:RowTag) (bd:ℕ×ℕ):
    geomWeightL g s=(nScale s.east:ℝ)/293*(weightSlot g s bd).value := by
  cases s with | mk group east combo =>
    cases east <;> cases combo
    · let c:=selectedCoeff g ⟨group,false,.left⟩
      let x:ℕ:=c.n.natAbs*g.q
      let d:ℕ:=c.d*314^2*1
      change Real.sqrt (((x*293^2:ℕ):ℝ)/((d*293^2:ℕ):ℝ)) =
        (313:ℝ)/293*Real.sqrt (((x*293^2:ℕ):ℝ)/((d*313^2:ℕ):ℝ))
      push_cast
      rw [show (85849:ℝ)=293^2 by norm_num,show (97969:ℝ)=313^2 by norm_num]
      exact positive_rescale x d 293 313 (by positivity) (by positivity) (by norm_num) (by norm_num)
    · let c:=selectedCoeff g ⟨group,false,.right⟩
      let x:ℕ:=c.n.natAbs*g.r
      let d:ℕ:=c.d*314^2*1
      change Real.sqrt (((x*293^2:ℕ):ℝ)/((d*293^2:ℕ):ℝ)) =
        (313:ℝ)/293*Real.sqrt (((x*293^2:ℕ):ℝ)/((d*313^2:ℕ):ℝ))
      push_cast
      rw [show (85849:ℝ)=293^2 by norm_num,show (97969:ℝ)=313^2 by norm_num]
      exact positive_rescale x d 293 313 (by positivity) (by positivity) (by norm_num) (by norm_num)
    · let c:=selectedCoeff g ⟨group,false,.plus⟩
      let x:ℕ:=c.n.natAbs*g.q
      let d:ℕ:=c.d*314^2*2
      change Real.sqrt (((x*293^2:ℕ):ℝ)/((d*293^2:ℕ):ℝ)) =
        (313:ℝ)/293*Real.sqrt (((x*293^2:ℕ):ℝ)/((d*313^2:ℕ):ℝ))
      push_cast
      rw [show (85849:ℝ)=293^2 by norm_num,show (97969:ℝ)=313^2 by norm_num]
      exact positive_rescale x d 293 313 (by positivity) (by positivity) (by norm_num) (by norm_num)
    · let c:=selectedCoeff g ⟨group,false,.minus⟩
      let x:ℕ:=c.n.natAbs*g.q
      let d:ℕ:=c.d*314^2*2
      change Real.sqrt (((x*293^2:ℕ):ℝ)/((d*293^2:ℕ):ℝ)) =
        (313:ℝ)/293*Real.sqrt (((x*293^2:ℕ):ℝ)/((d*313^2:ℕ):ℝ))
      push_cast
      rw [show (85849:ℝ)=293^2 by norm_num,show (97969:ℝ)=313^2 by norm_num]
      exact positive_rescale x d 293 313 (by positivity) (by positivity) (by norm_num) (by norm_num)
    · let c:=selectedCoeff g ⟨group,true,.left⟩
      let x:ℕ:=c.n.natAbs*g.q
      let d:ℕ:=c.d*314^2*1
      change Real.sqrt (((x*1^2:ℕ):ℝ)/((d*1^2:ℕ):ℝ)) =
        (293:ℝ)/293*Real.sqrt (((x*1^2:ℕ):ℝ)/((d*1^2:ℕ):ℝ))
      norm_num
    · let c:=selectedCoeff g ⟨group,true,.right⟩
      let x:ℕ:=c.n.natAbs*g.r
      let d:ℕ:=c.d*314^2*1
      change Real.sqrt (((x*1^2:ℕ):ℝ)/((d*1^2:ℕ):ℝ)) =
        (293:ℝ)/293*Real.sqrt (((x*1^2:ℕ):ℝ)/((d*1^2:ℕ):ℝ))
      norm_num
    · let c:=selectedCoeff g ⟨group,true,.plus⟩
      let x:ℕ:=c.n.natAbs*g.q
      let d:ℕ:=c.d*314^2*2
      change Real.sqrt (((x*1^2:ℕ):ℝ)/((d*1^2:ℕ):ℝ)) =
        (293:ℝ)/293*Real.sqrt (((x*1^2:ℕ):ℝ)/((d*1^2:ℕ):ℝ))
      norm_num
    · let c:=selectedCoeff g ⟨group,true,.minus⟩
      let x:ℕ:=c.n.natAbs*g.q
      let d:ℕ:=c.d*314^2*2
      change Real.sqrt (((x*1^2:ℕ):ℝ)/((d*1^2:ℕ):ℝ)) =
        (293:ℝ)/293*Real.sqrt (((x*1^2:ℕ):ℝ)/((d*1^2:ℕ):ℝ))
      norm_num

theorem weights_at_source (r:ℕ):
    geomWeightL (rawRow r) (tag r)=(nScale (tag r).east:ℝ)/293*(weight r).value:=weights_formula _ _ _

theorem true_left_rescaled (r i:ℕ):
    geomLeft r i=(nScale (tag r).east:ℝ)/293*actual r i := by
  unfold geomLeft actual weight
  dsimp only
  rw[weights_formula (rawRow r) (tag r) (weightBound r)]
  ring
theorem unbiased_integer_round (n z:ℤ):|293*nearestLeft n z-n*z|≤146 :=by
  unfold nearestLeft
  apply abs_le.mpr
  constructor <;> omega

/-- Transfer through rational row scaling *without* assuming a signed positive form is
monotone, or recomputing any high-degree spherical polynomial or trigonometric value. -/
theorem transfer_round {a:ℝ} {c:ℤ} (e:Bool)
    (h:|a-(c:ℝ)/S| < 1/(S:ℝ)) :
   |(nScale e:ℝ)/293*a-
     (nearestLeft (nScale e) c:ℝ)/S| < 2/(S:ℝ) := by
  let n:=nScale e
  have ns:(0:ℝ)≤n:=by cases e <;> norm_num [n,nScale]
  have nh:(n:ℝ)≤313:=by cases e <;> norm_num [n,nScale]
  have den:(0:ℝ)<(S:ℝ):=by norm_num [S]
  have p:(0:ℝ)≤n/293:=by positivity
  have hr0:=unbiased_integer_round n c
  have hr:|293*(nearestLeft n c:ℝ)-(n:ℝ)*(c:ℝ)|≤146:=by exact_mod_cast hr0
  have hc:|(n:ℝ)/293*((c:ℝ)/S)-(nearestLeft n c:ℝ)/S| ≤ 146/(293*(S:ℝ)) := by
    have eid:(n:ℝ)/293*((c:ℝ)/S)-(nearestLeft n c:ℝ)/S=
        - (293*(nearestLeft n c:ℝ)-(n:ℝ)*(c:ℝ))/(293*(S:ℝ)):=by field_simp;ring
    rw[eid,abs_div,abs_neg,abs_of_pos (by positivity:0<293*(S:ℝ))]
    exact div_le_div_of_nonneg_right hr (by positivity)
  have t:|(n:ℝ)/293*(a-(c:ℝ)/S)|≤313/293*(1/(S:ℝ)) := by
    rw[abs_mul,abs_of_nonneg p]
    exact mul_le_mul (by linarith) h.le (abs_nonneg _) (by norm_num)
  change |(n:ℝ)/293*a-(nearestLeft n c:ℝ)/S| < 2/(S:ℝ)
  calc
    _ ≤ |(n:ℝ)/293*(a-(c:ℝ)/S)| + |(n:ℝ)/293*((c:ℝ)/S)-(nearestLeft n c:ℝ)/S| := by
      convert abs_add_le ((n:ℝ)/293*(a-(c:ℝ)/S))
        ((n:ℝ)/293*((c:ℝ)/S)-(nearestLeft n c:ℝ)/S) using 1 <;> ring_nf
    _ ≤ _ := add_le_add t hc
    _ < _ :=by norm_num [S]
theorem verifiedLeft (r:Fin 652) (i:Fin 21):
   |geomLeft r i-(leftCenter r i:ℝ)/S|<2/(S:ℝ) :=by
  rw[true_left_rescaled]
  exact transfer_round (tag r).east (verifiedAll r i)
#print axioms verifiedLeft
end SphereCert.Support.Seed313.Endpoint.LastBlock.F313
