import SphericalDesigns.ExactC313Left.WholeBand
import SphericalDesigns.NativeBand
open scoped BigOperators
namespace SphericalDesigns.ExactC313Left
open SphereCert.Support SphereCert.Support.Seed313 SphereCert.Support.Seed313.Endpoint
open LastBlock NativeBand Polar
noncomputable section

private def θL (r:Fin 652):ℝ:=θ (F313.rawRow r).angleLeft
private def θR (r:Fin 652):ℝ:=let g:=F313.rawRow r; θ (if g.r=0 then g.angleLeft else g.angleRight)

def nativeBlock (m:ℕ)(r:Fin 652)(i:ℕ):ℝ:=
  let t:=F313.tag r
  F313.geomWeightL (F313.rawRow r) t *
    comboReal t.combo (axisColumn t.east m i (θL r)) (axisColumn t.east m i (θR r))

private lemma right_description (r:Fin 652)(i:Fin 21):
    ExactC313.trueBlock r i=(F313.weight r).value*comboReal (F313.tag r).combo
    (axisColumn (F313.tag r).east 293 i (θL r)) (axisColumn (F313.tag r).east 293 i (θR r)):=rfl

private lemma weights_left (r:Fin 652):
    F313.geomWeightL (F313.rawRow r) (F313.tag r)=rowScale 293 r*(F313.weight r).value:=by
  rw[left_scale]
  exact F313.weights_at_source r

private lemma native_sample {k m:ℕ} (hm:0<m)(y:Fin (k+1)→ℝ)(v:Fin 21→ℝ)
    (h:∀θ,channel m k y θ=channel 293 20 v θ)(r:Fin 652):
    (∑i:Fin (k+1),nativeBlock m r i*y i)=(m:ℝ)/293*(∑i,trueBlock m r i*v i):=by
  let t:=F313.tag r
  have eh:=combo_tangents (b:=293) (by decide) y v h t.combo t.east (θL r) (θR r)
  have a (i:Fin (k+1)):nativeBlock m r i*y i=
    F313.geomWeightL (F313.rawRow r) t*(y i*comboReal t.combo
    (axisColumn t.east m i (θL r)) (axisColumn t.east m i (θR r))):=by
    unfold nativeBlock; dsimp only [t];ring
  have b (i:Fin 21):trueBlock m r i*v i=
    (rowScale m r*(F313.weight r).value)*(v i*comboReal t.combo
    (axisColumn t.east 293 i (θL r)) (axisColumn t.east 293 i (θR r))):=by
    rw[trueBlock,right_description];change _=_;ring
  simp_rw[a,b,←Finset.mul_sum]
  rw[eh]
  dsimp only[t]
  rw[weights_left]
  have mn:(m:ℝ)≠0:=by exact_mod_cast hm.ne'
  cases e:(F313.tag r).east <;> simp only [rowScale,e,ite_true,Bool.false_eq_true,ite_false]
  all_goals field_simp <;> ring

/-- Every odd native Fourier order in the final t=313 Appendix C group has
the certified signed Gram gap on its own normalized spherical-gradient
columns. The order-dependent native basis need not equal the common base
basis, and the coefficient norm loss is proved by continuous integration. -/
theorem native_orders (j k:ℕ)(len:2*j+k=20)(y:Fin (k+1)→ℝ)(hy:(∑i,(y i)^2)=1):
    3/500<∑r,trueSign r*(∑i:Fin (k+1),nativeBlock (293+2*j) r i*y i)^2:=by
  let m:=293+2*j
  have hm:0<m:=by dsimp[m];omega
  have lo:(293:ℝ)≤m:=by exact_mod_cast (show 293≤m by dsimp[m];omega)
  have hi:(m:ℝ)≤313:=by exact_mod_cast (show m≤313 by dsimp[m];omega)
  obtain ⟨v,eq,norm⟩:=native_representation j k len y
  have zpos:0<((m:ℝ)/293)^2:=by positivity
  change _≤((m:ℝ)/293)^2*_ at norm
  rw[hy] at norm
  have vn:0<∑i,(v i)^2:=by
    by_contra! h; have:=mul_nonpos_of_nonneg_of_nonpos zpos.le h;linarith
  have gap:=signed_homogeneous (trueBlock m) trueSign (3/500) (grouped_larger_basis lo hi) v vn
  have es:∀r:Fin 652,(∑i:Fin (k+1),nativeBlock m r i*y i)=(m:ℝ)/293*(∑i,trueBlock m r i*v i):=native_sample hm y v eq
  change _<∑r,trueSign r*(∑i:Fin (k+1),nativeBlock m r i*y i)^2
  calc
    3/500≤((m:ℝ)/293)^2*((3/500)*(∑i,(v i)^2)):=by linarith [mul_le_mul_of_nonneg_left norm (show (0:ℝ)≤3/500 by norm_num)]
    _ < _ :=mul_lt_mul_of_pos_left gap zpos
    _ = _ :=by
      rw[Finset.mul_sum];apply Finset.sum_congr rfl;intro r _;rw[es,mul_pow];ring
end
end SphericalDesigns.ExactC313Left
