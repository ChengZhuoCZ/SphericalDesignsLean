import SphericalDesigns.Box954.TangentHilbert
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset
open scoped RealInnerProductSpace
noncomputable section
/-- Orthogonal projection onto the exact zero-meridian-average tangent space.
Even the one-ring polar site with empty second polygon is included. -/
def northAverage {N:ℕ}(a:Fin N→ℝ):ℝ:=(∑i,a i)/(N:ℝ)
lemma north_sum {N:ℕ}(a:Fin N→ℝ):∑i,(a i-northAverage a)=0:=by
  cases N with
  | zero=>simp
  | succ n=>
    have hp:0<((n+1:ℕ):ℝ):=by exact_mod_cast Nat.zero_lt_succ n
    rw[sum_sub_distrib];simp only[sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul,northAverage]
    field_simp [ne_of_gt hp];ring
def fieldMean (b:CloudVertex×Bool→ℝ)(j:Fin 504):VertexAt j→ℝ
 | .inl _=>northAverage (fun i:Fin (firstSize j)=>b (⟨j,.inl i⟩,true))
 | .inr _=>northAverage (fun i:Fin (secondSize j)=>b (⟨j,.inr i⟩,true))
def centeredField (b:CloudVertex×Bool→ℝ):allowedMotion:=
 ⟨WithLp.toLp 2 (fun v=>b v - (if v.2 then fieldMean b v.1.1 v.1.2 else 0)),by
  intro j;exact ⟨north_sum _,north_sum _⟩⟩
private lemma center_pair {N:ℕ}(a v:Fin N→ℝ)(zero:∑i,v i=0):
  (∑i,v i*(a i-northAverage a))=∑i,v i*a i:=by
    simp only[mul_sub,sum_sub_distrib,←sum_mul,zero,zero_mul,sub_zero]
theorem centered_pair (b:CloudVertex×Bool→ℝ)(v:allowedMotion):
 ⟪centeredField b,v⟫=∑i:CloudVertex,(v.val (i,true)*b (i,true)+v.val (i,false)*b (i,false)):=by
 change ⟪(centeredField b).val,v.val⟫=_
 rw[EuclideanSpace.inner_eq_star_dotProduct]
 simp only[dotProduct,Pi.star_apply,star_trivial,Fintype.sum_prod_type,Fintype.sum_bool]
 change (∑i:CloudVertex,(v.val (i,true)*(b (i,true)-fieldMean b i.1 i.2)
     +v.val (i,false)*(b (i,false)-0)))=_
 have h:(∑i:CloudVertex,v.val (i,true)*(b (i,true)-fieldMean b i.1 i.2))
       =(∑i:CloudVertex,v.val (i,true)*b (i,true)):=by
   rw[Fintype.sum_sigma,Fintype.sum_sigma]
   apply sum_congr rfl;intro j _
   rw[Fintype.sum_sum_type,Fintype.sum_sum_type]
   exact congrArg₂ (·+·) (center_pair _ _ (v.property j).1) (center_pair _ _ (v.property j).2)
 simp only[sub_zero,sum_add_distrib,h]
theorem centered_power (b:CloudVertex×Bool→ℝ):
 ‖centeredField b‖^2=∑i:CloudVertex,((b (i,true)-fieldMean b i.1 i.2)^2+b (i,false)^2):=by
 change ‖(centeredField b).val‖^2=_
 rw[EuclideanSpace.norm_sq_eq,Fintype.sum_prod_type]
 simp only[Fintype.sum_bool,Real.norm_eq_abs,sq_abs,centeredField,PiLp.toLp_apply,
    if_true,if_false,sub_zero,Bool.false_eq_true]
#print axioms centered_pair
#print axioms centered_power
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
