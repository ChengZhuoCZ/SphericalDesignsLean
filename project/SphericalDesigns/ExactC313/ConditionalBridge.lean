import SphericalDesigns.ExactC313.BlockSemantic
import SphericalDesigns.ExactC313.CenterMatch
import SphericalDesigns.Interval.LastBlock313Entries
open scoped BigOperators
namespace SphericalDesigns.ExactC313
open SphereCert.Support SphereCert.Support.Seed313 SphereCert.Support.Seed313.Endpoint
open LastBlock
noncomputable section

/-- True weighted north/east columns, not defined by a numerical table. -/
def trueBlock (r:Fin 652)(i:Fin 21):ℝ:=
  let g:=F313.rawRow r
  let t:=F313.tag r
  (F313.weight r).value*comboReal t.combo
     (tangentChoice i (θ g.angleLeft) t.east)
     (tangentChoice i (θ (if g.r=0 then g.angleLeft else g.angleRight)) t.east)

lemma translatedBlock (r:Fin 652) (i:Fin 21)
    (a:Real.sin (θ (F313.rawRow r).angleLeft)≠0)
    (b:Real.sin (θ (if (F313.rawRow r).r=0 then (F313.rawRow r).angleLeft
                            else (F313.rawRow r).angleRight))≠0):
    (F313.weight r).value*comboReal (F313.tag r).combo
      (trueWave (F313.rawRow r).angleLeft i (F313.kn i) (F313.rr i) (F313.tag r).east)
      (trueWave (if (F313.rawRow r).r=0 then (F313.rawRow r).angleLeft else (F313.rawRow r).angleRight)
        i (F313.kn i) (F313.rr i) (F313.tag r).east)=trueBlock r i :=by
  rw[F313.kn,F313.rr,trueWave_actual a,trueWave_actual b]
  rfl

lemma rescale_cell {y:ℝ} (r:Fin 652) (i:Fin 21) (h:|y-((F313.center r i:ℤ):ℝ)/S|<1/(S:ℝ)):
    |1099511627776*y-Ar r i|≤1 :=by
  rw [centers_match,S] at h
  unfold Ar
  norm_num only [Nat.reducePow,Int.reducePow,Int.cast_ofNat,Nat.cast_ofNat] at h
  rcases abs_lt.mp h with ⟨lo,hi⟩
  rw[abs_le];constructor <;> linarith
end
end SphericalDesigns.ExactC313
