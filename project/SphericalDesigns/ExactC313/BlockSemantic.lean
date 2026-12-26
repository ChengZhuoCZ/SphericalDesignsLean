import SphericalDesigns.Interval.AllSites313Base
import SphericalDesigns.ExactC313.RowSemantic
open SphereCert.Support SphereCert.Support.Seed313 SphereCert.Support.Seed313.Endpoint
open scoped BigOperators
namespace SphericalDesigns.ExactC313
open Polar Row328 LastBlock
noncomputable section

lemma trueColNorm (b:ℕ×ℕ) (j:ℕ):
    (colNorm b j).value=eigInv 293 j :=by
  dsimp only[colNorm,SqrtSlot.value,degree,eigInv]
  push_cast
  simp only [Nat.cast_ofNat,Nat.cast_one,one_div,Real.sqrt_inv]

lemma trueDrop (b:ℕ×ℕ) (j:ℕ):
    (dropRoot b (j+1)).value=derivativeRatio 293 j :=by
  dsimp only [dropRoot,SqrtSlot.value,degree,derivativeRatio]
  rw[show 293+(j+1)=294+j by omega]
  rw[show (294+j)^2-293^2=(j+1)*(587+j) by apply Nat.sub_eq_of_eq_add;ring,
     show 2*(294+j)-1=587+2*j by omega]
  push_cast
  congr 1
  ring

lemma polyQ_true {a:ℕ} (h:Real.sin (θ a)≠0) (k:ℕ):
    (polynomialPair a k).2 = actualWave 293 k (Real.sin (θ a)) (Real.cos (θ a))/Real.sin (θ a) :=by
  have hs:diagP 293*Real.sin (θ a)^292=(1/Real.sin (θ a))*actualWave 293 0 (Real.sin (θ a)) (Real.cos (θ a)):=by
    rw[actual_seed_diagonal,trueNormProduct]
    change _=1/Real.sin (θ a)*(diagP 293*Real.sin (θ a)^(292+1))
    rw[pow_succ];field_simp
  unfold polynomialPair
  rw[hs,(realPair_scaled ..).2,trueRealPair]
  ring

def tangentChoice (j:ℕ) (θ:ℝ) (east:Bool):ℝ:=if east then eastCol 293 j θ else northCol 293 j θ

/-- Generic link for every meridional/east derivative, latitude and column
in the true signed endpoint Gram block; combines with interval verification
for all 652 rows as soon as its separate integer certificates are checked. -/
theorem trueWave_actual {a:ℕ} (h:Real.sin (θ a)≠0) (j:ℕ) (kb rb:ℕ×ℕ) (east:Bool):
  trueWave a j (colNorm kb j) (dropRoot rb j) east=tangentChoice j (θ a) east :=by
  cases east
  · cases j with
    | zero=>
      simp only [trueWave,tangentChoice,Bool.false_eq_true,ite_false,trueColNorm,
        polyQ_true h,north_diag 293 _ h,degree,Nat.add_zero]
      change _*(_-_*0)=_
      simp only [mul_zero,sub_zero,radialCol]
      push_cast;ring
    | succ j=>
      simp only [trueWave,tangentChoice,Bool.false_eq_true,ite_false,trueColNorm,
        polyQ_true h,trueDrop,north_step _ _ _ h,degree]
      have hp : (polynomialPair a (j+1)).1=(polynomialPair a j).2:=rfl
      rw[hp,polyQ_true h]
      push_cast;ring
  · simp only [trueWave,tangentChoice,ite_true,trueColNorm,polyQ_true h,eastCol,radialCol]
    norm_num only [Nat.cast_ofNat];ring

#print axioms trueWave_actual
end
end SphericalDesigns.ExactC313
