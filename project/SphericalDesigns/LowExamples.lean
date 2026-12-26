import SphericalDesigns.LowRegular
open scoped BigOperators
namespace SphericalDesigns.Polar
noncomputable section

private lemma sqrt_fourth {x:ℝ} (hx:0≤x):(Real.sqrt x)^4=x^2:=by
  calc _ = ((Real.sqrt x)^2)^2:=by ring
       _= _:=by rw[Real.sq_sqrt hx]

theorem degree3 : HasSquareDesign 3 := by
  apply small3 (Real.sqrt (1/6)) (Real.sqrt (1/2))
  · positivity
  · exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  · exact (Real.sqrt_lt' zero_lt_one).mpr (by norm_num)
  · rw [Real.sq_sqrt (by norm_num),Real.sq_sqrt (by norm_num)];norm_num

theorem degree4 : HasSquareDesign 4 := by
  let r:=Real.sqrt 11
  have hr:r^2=11 := Real.sq_sqrt (by norm_num)
  have h0:0≤r:=Real.sqrt_nonneg _
  have hlo:3<r:=by nlinarith
  have hhi:r<4:=by nlinarith
  let x:ℝ:=(5-r)/12
  let y:ℝ:=(5+r)/12
  have hx:0<x:=by dsimp [x];linarith
  have hy:0<y:=by dsimp [y];linarith
  apply small4 (Real.sqrt x) (Real.sqrt y) (Real.sqrt_pos_of_pos hx)
  · apply Real.sqrt_lt_sqrt hx.le;dsimp[x,y];linarith
  · apply (Real.sqrt_lt' zero_lt_one).mpr;dsimp[y];linarith
  · rw [Real.sq_sqrt hx.le,Real.sq_sqrt hy.le];dsimp[x,y];ring
  · rw [sqrt_fourth hx.le,sqrt_fourth hy.le]
    dsimp [x,y];linear_combination (1/72:ℝ)*hr

theorem degree5 : HasSquareDesign 5 := by
  let r:=Real.sqrt 37
  have hr:r^2=37 := Real.sq_sqrt (by norm_num)
  have h0:0≤r:=Real.sqrt_nonneg _
  have hlo:6<r:=by nlinarith
  have hhi:r<7:=by nlinarith
  let x:ℝ:=1/10
  let y:ℝ:=(9-r)/20
  let z:ℝ:=(9+r)/20
  have hx:0<x:=by norm_num[x]
  have hy:0<y:=by dsimp[y];linarith
  have hz:0<z:=by dsimp[z];linarith
  apply small5 (Real.sqrt x) (Real.sqrt y) (Real.sqrt z) (Real.sqrt_pos_of_pos hx)
  · apply Real.sqrt_lt_sqrt hx.le;dsimp[x,y];linarith
  · apply Real.sqrt_lt_sqrt hy.le;dsimp[y,z];linarith
  · apply (Real.sqrt_lt' zero_lt_one).mpr;dsimp[z];linarith
  · rw [Real.sq_sqrt hx.le,Real.sq_sqrt hy.le,Real.sq_sqrt hz.le];dsimp[x,y,z];ring
  · rw [sqrt_fourth hx.le,sqrt_fourth hy.le,sqrt_fourth hz.le]
    dsimp [x,y,z];linear_combination (1/200:ℝ)*hr

end
end SphericalDesigns.Polar
