import SphericalDesigns.RadialNormalization
open MeasureTheory
open scoped Interval BigOperators
namespace SphericalDesigns.Polar
noncomputable section

/-- At positive order N=m+1 the actual θ derivative of (sin θ)^N p(cos θ)
divided by (sin θ)^m. The divided factor has no coordinate singularities. -/
def merCore (m l:ℕ)(x:ℝ):ℝ:=((m:ℝ)+1)*x*rawWave (m+1) l x-
                              (1-x^2)*rawWave (m+2) l x
def pairDir (m l j:ℕ)(x:ℝ):ℝ:=W m x*
    (merCore m l x*merCore m j x + ((m:ℝ)+1)^2*rawWave (m+1) l x*rawWave (m+1) j x)
def ward (m l j:ℕ)(x:ℝ):ℝ:=((m:ℝ)+1)*x*radProd (m+1) l j x

lemma pairDir_cont (m l j:ℕ):Continuous (pairDir m l j):=by
  unfold pairDir W merCore rawWave;fun_prop

lemma wardD (m l j:ℕ)(x:ℝ):
  HasDerivAt (ward m l j) (radProd (m+2) l j x+
       spec (m+1)*radProd (m+1) l j x-pairDir m l j x) x:=by
  have d := (((((hasDerivAt_id x).const_mul ((m:ℝ)+1)).mul
     ((((hasDerivAt_id x).pow 2).const_sub 1).pow (m+1))).mul
     (rawD (m+1) l x)).mul (rawD (m+1) j x))
  convert d using 1
  · funext u
    dsimp [ward,radProd,W];ring
  · simp only [radProd,spec,W,merCore,pairDir,Pi.mul_apply,Pi.pow_apply,id,Nat.cast_add,Nat.cast_one,
      Nat.add_sub_cancel,pow_one,one_mul,mul_one]
    rw [pow_succ (1-x^2) (m+1),pow_succ (1-x^2) m]
    ring

/-- Full meridional plus azimuthal energy for degree l+1 and positive order m+1.
The cross term is a total derivative whose factor (1−x²)^(m+1) vanishes at
both poles. The formula is valid for arbitrary other degree j. -/
theorem pairDir_integral (m l j:ℕ):
   (∫x:ℝ in -1..1,pairDir m (l+1) j x)=spec (l+1)*radInn (m+1) (l+1) j:=by
  have h:=intervalIntegral.integral_eq_sub_of_hasDerivAt (a:=(-1:ℝ)) (b:=1)
        (fun x _=>wardD m (l+1) j x)
        ((((cont_radProd ..).add (continuous_const.mul (cont_radProd ..))).sub
            (pairDir_cont ..)).intervalIntegrable _ _)
  rw[intervalIntegral.integral_sub (((cont_radProd ..).add (continuous_const.mul (cont_radProd ..))).intervalIntegrable _ _)
      ((pairDir_cont ..).intervalIntegrable _ _),intervalIntegral.integral_add
      ((cont_radProd ..).intervalIntegrable _ _) ((continuous_const.mul (cont_radProd ..)).intervalIntegrable _ _),
       intervalIntegral.integral_const_mul] at h
  norm_num only [ward,radProd,W,one_pow,sub_self,zero_pow (Nat.succ_ne_zero _),neg_one_sq,
       mul_zero,zero_mul,sub_zero] at h
  have step:=radInn_step (m+1) l j
  change radInn (m+2) (l+1) j + spec (m+1)*radInn (m+1) (l+1) j -
      (∫x:ℝ in -1..1, pairDir m (l+1) j x)=0 at h
  linarith only[h,step]
end
end SphericalDesigns.Polar
