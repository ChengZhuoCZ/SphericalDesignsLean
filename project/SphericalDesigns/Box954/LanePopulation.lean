import SphericalDesigns.Box954.SineLanes
import SphericalDesigns.Box954.SourceFourier
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
open Real Finset SphericalDesigns.Polar
noncomputable section
abbrev Slot:=Fin 504 × Bool
def pop(i:Slot):ℕ:=if i.2 then firstSize i.1 else secondSize i.1
def alpha(i:Slot):ℝ:=if i.2 then phaseA i.1 else phaseB i.1
theorem total_pop:(∑i:Slot,pop i)=910116:=by
 rw[Fintype.sum_prod_type]
 simp only[Fintype.sum_bool,pop,if_true,Bool.false_eq_true,if_false]
 have e:=actual_vertices
 rw[Fintype.card_sigma] at e
 change (∑j:Fin 504,Fintype.card (Fin (firstSize j) ⊕ Fin (secondSize j)))=_ at e
 simp only[Fintype.card_sum,Fintype.card_fin] at e
 simpa only[add_comm] using e
lemma vertex_cone(q:chartCell)(j:Fin 504)(i:VertexAt j):
 (7/5:ℝ)*954*|sin (phi j (chartSign j (globalOffset q j i)))| ≤(firstSize j:ℝ):=by
 let u:=globalOffset q j i
 have hu:=canonical_band q j i
 have cr:=true_clear j (x:=chartSign j u) (by simpa only[chartSign_abs] using hu)
 have pos:0≤sin (phi j (chartSign j u)):=sin_nonneg_of_nonneg_of_le_pi (by linarith only[cr.1]) (by linarith only[cr.2])
 have floor:(7/5:ℝ)≤(un (level j.val):ℝ)/100:=by unfold un;split <;>norm_num
 rw[abs_of_nonneg pos]
 exact (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right floor (by norm_num)) pos).trans (original_ratio j hu).2
theorem slot_cone(q:chartCell)(i:Slot)(hp:0<pop i):
 (7/5:ℝ)*954*|sin (siteAngle q i.1 i.2)|≤(pop i:ℝ):=by
 rcases i with ⟨j,b⟩
 cases b
 · change 0<secondSize j at hp
   have eq:firstSize j=secondSize j:=by
    have p:=(actual_split j).2;split_ifs at p
    · omega
    · exact p
   have h:=vertex_cone q j (.inr ⟨0,hp⟩)
   simpa only[siteAngle,globalOffset,Bool.false_eq_true,if_false,sub_eq_add_neg,eq,pop] using h
 · change 0<firstSize j at hp
   simpa only[siteAngle,globalOffset,if_true,pop] using vertex_cone q j (.inl ⟨0,hp⟩)
#print axioms slot_cone
#print axioms total_pop
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
