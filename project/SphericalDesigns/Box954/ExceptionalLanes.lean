import SphericalDesigns.Box954.SineLanes
import SphericalDesigns.Box954.CanonicalVertices
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
open Real
noncomputable section
set_option maxRecDepth 8192
set_option maxHeartbeats 900000
def zTop(d:ℕ):ℚ:=if d=1 then -74/1000 else if d=2 then -121/1000 else 0
def sTop(d:ℕ):ℚ:=if d=1 then 15/100 else if d=2 then 53/100 else 1/2
def offTop(d:ℕ):ℚ:=if d=1 then 8/100 else if d=2 then 42/100 else 7/10
def rare(d:ℕ):Prop:=d=1 ∨ d=2 ∨ d=5
def rareCert(j:Fin 504):Prop:=
 let d:=level j.val;let b:ℚ:=mass j.val
 (distIx j).val≠0 ∧ 0<b ∧ 0≤sTop d ∧
 (rangeB 0 (distIx j).val).2 / b ≤zTop d ∧
 1/4+2*((rangeB 1 (distIx j).val).2/b)≤(sTop d)^2 ∧
 zTop d+sTop d≤offTop d ∧
 (143/100)*(((d:ℚ)+3/4)*(2*(3141593/1000000:ℚ)*954/1009)+offTop d)≤(firstSize j:ℚ)
instance(j:Fin 504):Decidable (rareCert j):=by unfold rareCert;infer_instance
private theorem rare_table(j:Fin 504)(e:rare (level j.val)):rareCert j:=by
 have v:j.val=1 ∨ j.val=2 ∨ j.val=5 ∨ j.val=498 ∨ j.val=501 ∨ j.val=502:=by unfold rare level at e;omega
 rcases v with h|h|h|h|h|h
 · rw[show j=(1:Fin 504) from Fin.ext h];decide +kernel
 · rw[show j=(2:Fin 504) from Fin.ext h];decide +kernel
 · rw[show j=(5:Fin 504) from Fin.ext h];decide +kernel
 · rw[show j=(498:Fin 504) from Fin.ext h];decide +kernel
 · rw[show j=(501:Fin 504) from Fin.ext h];decide +kernel
 · rw[show j=(502:Fin 504) from Fin.ext h];decide +kernel
/-- Taking the actual signed data in the original box, rather than its
coarse symmetric guard, recovers the full ratio 1.43 even at levels 1,2,5. -/
theorem full_original_ratio(q:chartCell)(j:Fin 504)(i:VertexAt j):
 (143/100:ℝ)*954*sin (phi j (chartSign j (globalOffset q j i)))≤(firstSize j:ℝ):=by
 let d:=level j.val
 by_cases re:rare d
 · have h:=rare_table j re
   rcases h with ⟨nz,p,spos,zu,su,ou,final⟩
   let b:ℝ:=siteMass j
   have bp:0<b:=by dsimp[b,siteMass];exact_mod_cast p
   have hx:q.val true j ≤(((rangeB 0 (distIx j).val).2:ℚ):ℝ):=q.property.2 true j
   have hy:q.val false j ≤(((rangeB 1 (distIx j).val).2:ℚ):ℝ):=q.property.2 false j
   have z:siteZ j (q.val true j)≤(zTop d:ℝ):=
    (div_le_div_of_nonneg_right hx bp.le).trans (by dsimp[b,siteMass,d];exact_mod_cast zu)
   have w:1/4+2*((q.val false j)/b)≤(sTop d:ℝ)^2:=by
    have v:=div_le_div_of_nonneg_right hy bp.le
    have v':(1/4:ℝ)+2*((((rangeB 1 (distIx j).val).2:ℚ):ℝ)/b)≤(sTop d:ℝ)^2:=by
     have x:=(Rat.cast_le (K:=ℝ)).mpr su
     push_cast at x
     exact x
    linarith only[v,v']
   have s:=spread_shape j (in_physical q.property j)
   rw[siteV,if_neg nz] at s
   have sb:physicalSpread j (q.val true j) (q.val false j)≤(sTop d:ℝ):=by
    apply le_of_sq_le_sq _ (by exact_mod_cast spos)
    linarith only[s,w,sq_nonneg (siteZ j (q.val true j))]
   have rs:0≤physicalSpread j (q.val true j) (q.val false j):=sqrt_nonneg _
   have off:globalOffset q j i ≤(offTop d:ℝ):=by
    have zz:(zTop d:ℝ)+(sTop d:ℝ)≤(offTop d:ℝ):=by exact_mod_cast ou
    cases i <;> simp only[globalOffset] <;> linarith only[z,sb,rs,zz]
   rw[global_sine];have ch:0≤localPhi j (globalOffset q j i):=by linarith only[(local_clear j (canonical_band q j i)).1]
   have sine:=Real.sin_le ch
   have fin:(143/100:ℝ)*(((d:ℝ)+3/4)*(2*(3141593/1000000:ℝ)*954/1009)+(offTop d:ℝ))≤(firstSize j:ℝ):=by
    have x:=(Rat.cast_le (K:=ℝ)).mpr final
    push_cast at x
    exact x
   have piu:=mul_le_mul_of_nonneg_left pi_lt_d6.le (show 0≤(d:ℝ)+3/4 by positivity)
   change sin ((((d:ℝ)+3/4)*(2*π*954/1009)+globalOffset q j i)/954)≤(((d:ℝ)+3/4)*(2*π*954/1009)+globalOffset q j i)/954 at sine
   change (143/100:ℝ)*954*sin ((((d:ℝ)+3/4)*(2*π*954/1009)+globalOffset q j i)/954)≤_
   nlinarith only[off,fin,piu,sine]
 · have ru:= (original_ratio j (canonical_band q j i)).2
   change ¬(d=1 ∨ d=2 ∨ d=5) at re
   simpa only[un,show ¬(level j.val=1 ∨ level j.val=2 ∨ level j.val=5) from re,if_neg re,Nat.cast_ofNat] using ru
#print axioms full_original_ratio
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
