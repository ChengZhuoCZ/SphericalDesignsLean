import SphericalDesigns.LatitudePhysicalDFT
namespace SphericalDesigns.Construction.Latitude.Kernel
open Finset Complex
noncomputable section
set_option maxHeartbeats 550000
/-- Work directly on the true finite cyclic grid. Translation of its entire
physical/exterior word produces the same common character on the output;
no zero extension on ℤ and no assumption of a missing boundary alias. -/
theorem actual_cyclic_convolution {G:Type*}[AddCommGroup G][Fintype G]
 (q:ℤ→G)(A:G→ℂ)(v:G→ℂ)(K:ℤ→ℂ)(mult:∀x y,A (x+y)=A x*A y)
 (absolute:Summable (fun k=>‖K k‖))(sym:ℂ)(hs:HasSum (fun k:ℤ=>K k*A (q k)) sym):
 (∑j:G,A j*∑'k:ℤ,K k*v (j-q k))=sym*(∑j:G,A j*v j):=by
 classical
 let B:ℝ:=∑j:G,‖v j‖
 have hb(j:G):‖v j‖≤B:=single_le_sum (fun i _=>norm_nonneg (v i)) (mem_univ j)
 have sm(j:G):Summable (fun k:ℤ=>K k*v (j-q k)):=by
  apply Summable.of_norm_bounded (absolute.mul_right B)
  intro k;rw[norm_mul];exact mul_le_mul_of_nonneg_left (hb _) (norm_nonneg _)
 have H:=hasSum_sum (s:=univ) (a:=fun j=>A j*∑'k:ℤ,K k*v (j-q k))
      (f:=fun j k=>A j*(K k*v (j-q k))) (fun j _=>(sm j).hasSum.mul_left (A j))
 have tr(k:ℤ): (∑j:G,A j*(K k*v (j-q k)))=K k*A (q k)*(∑j:G,A j*v j):=by
  rw[←Equiv.sum_comp (Equiv.addRight (q k)) (fun j:G=>A j*(K k*v (j-q k)))]
  simp only[Equiv.coe_addRight,add_sub_cancel_right,mult,mul_sum]
  exact sum_congr rfl fun _ _=>by ring
 simp_rw[tr] at H
 exact H.unique (hs.mul_right _)
/-- Evaluate the individual b-th exact nonlinear convolution against every
lattice character. Its symbol is the *physical* smooth two-branch multiplier. -/
theorem concrete_cyclic_symbol {G:Type*}[AddCommGroup G][Fintype G]
 (q:ℤ→G)(A:G→ℂ)(v:G→ℂ)(s:Bool)(n:ℕ){a x:ℝ}(a0:0≤a)(a1:a≤106/100)
 (dd:1/2<Real.sin (a/2))(xx:x∈Set.Icc (-(1/2):ℝ) (1/2))
 (mult:∀u w,A (u+w)=A u*A w)(character:∀k,A (q k)=phase k x):
 (∑j:G,A j*∑'k:ℤ,actualCoefficient s n a (-k)*v (j-q k))=
  component s (kernelPair a x (source n))*(∑j:G,A j*v j):=by
 apply actual_cyclic_convolution q A v _ mult
 · exact (physical_l1 s n a0 a1 dd).1.comp_injective (neg_injective (G:=ℤ))
 · simp_rw[character];simpa only[circle_on xx,rawK] using evaluated_series s n a0 a1 dd x
#print axioms concrete_cyclic_symbol
end
end SphericalDesigns.Construction.Latitude.Kernel
