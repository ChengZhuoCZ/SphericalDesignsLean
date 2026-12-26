import SphericalDesigns.Dense.Sampling

/-! The real inequality supplied by a band, before cancelling the
polynomial penalties and identifying the exact integral. -/
namespace SphericalDesigns.Dense
open Real Finset
noncomputable section
set_option maxHeartbeats 2300000
set_option maxRecDepth 8192

def extra (l u i : ℕ) : ℤ :=
  if l=0 ∧ u=0 ∧ i=0 then 1000*(one*one) else 0
def equator (i : ℕ) := (-1:ℝ)^i
def energy0 (d p h : ℕ) (x : Vec) :=
  value d x (vert p) + value d x (horiz p)*(h:ℝ)^2

def collected (A : Chart) (d p l h : ℕ) (x : Vec) :=
  (A.spots.map (sample A.L p d l h x)).sum +
    100*A.mid * (dot d x equator)^2 * (l:ℝ)^2

variable {d l h u i p : ℕ} {A : Chart} {D : Data} (x : Vec)

lemma value_extra (a : l = 0 → x 0 = 0) : value d x (extra l) = 0 := by
  unfold value quad
  rw [sum_eq_zero (fun u _ => sum_eq_zero fun i _ => ?_),zero_div]
  simp only [extra]
  split
  · rename_i h;rw [h.2.1,a h.1,mul_zero,zero_mul]
  · simp

lemma value_M (v : Shape D) (h : midOk (dim D) D.bank.middle = true) :
    value (dim D) x (M D) = 100*D.mid*(dot (dim D) x equator)^2 := by
  have eq : dot (dim D) x (rawCol (dim D) 83 D.bank.middle) =
      dot (dim D) x equator := by
    apply dot_congr
    intro i hi
    rw [rawCol,mid_eq v.middle h hi,Int.cast_mul,cast_one,mul_div_cancel_right₀ _ Tpos.ne']
    simp [equator]
  change value _ _ (rankOne (dim D) 83 (100*(D.mid:ℤ)) D.bank.middle) = _
  rw [value_rank,eq,weighted];push_cast;rfl

lemma mat_eq (D : Data) (l h : ℕ) : mat D l h =
    fun u i => fromSites (dim D) D.L l h D.bank.groups u i +
      basis (dim D) (D.bank.poly.take (l/2)) u i + M D u i * (l:ℤ)^2 + extra l u i -
      vert D.p u i * D.margin - horiz D.p u i * D.margin * (h:ℤ)^2 := by
  funext u i
  simp only [mat,fromSites,accV,accH,accJ,accF,addM,reduceCtorEq,if_false,extra]
  ring

lemma value_mat (v : Shape D) (f : midOk (dim D) D.bank.middle = true)
    (a : l = 0 → x 0 = 0) :
    value (dim D) x (mat D l h) =
      value (dim D) x (fromSites (dim D) D.L l h D.bank.groups) +
      value (dim D) x (basis (dim D) (D.bank.poly.take (l/2))) +
      100*D.mid*(dot (dim D) x equator)^2 * (l:ℝ)^2 -
      D.margin*energy0 (dim D) D.p h x := by
  rw [mat_eq,value_sub,value_sub,value_add,value_add,value_add,value_extra x a,value_mul,
    value_M x v f,value_mul,value_mul,value_mul,energy0]
  push_cast;ring

theorem discrete (q : Layout A) (v : Shape D) (e : Match A p D)
    (m : l ≤ h) (n : h < D.L) (a : l = 0 → x 0 = 0) {bs : List Batch}
    (w : ∀ u < dim D, ∀ i < dim D, |err D l h bs u i| ≤ 2^155) :
    (A.margin:ℝ)*energy0 (dim D) p h x + 1/100*size (dim D) x^2 ≤
      collected A (dim D) p l h x +
      value (dim D) x (basis (dim D) (D.bank.poly.take (l/2))) := by
  have est := all_estimates (D:=D) x v.high e.spots
    (by rw [e.lens];exact q.has) v.small (e.parity ▸ v.bit) v.width.2 m (n.le.trans v.high)
  have k : (A.spots.length:ℝ) ≤ 271 := by exact_mod_cast q.num
  have y := lower x v w
  change 1/40*size (dim D) x^2 ≤ value (dim D) x (mat D l h) at y
  rw [value_mat x v e.center a,e.mid,e.parity,e.margin,e.lens] at y
  rw [e.lens] at est
  unfold collected
  linarith only [y,(abs_le.mp est).2,
    mul_le_mul_of_nonneg_right k (sq_nonneg (size (dim D) x)),sq_nonneg (size (dim D) x)]

end
end SphericalDesigns.Dense
