import SphericalDesigns.Box954.ExceptionalLanes
import SphericalDesigns.Box954.LanePopulation
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
open Real Finset SphericalDesigns.Polar
noncomputable section
lemma strong_vertex(q:chartCell)(j:Fin 504)(i:VertexAt j):
 (143/100:ℝ)*954*|sin (phi j (chartSign j (globalOffset q j i)))| ≤(firstSize j:ℝ):=by
 let u:=globalOffset q j i
 have hu:=canonical_band q j i
 have cr:=true_clear j (x:=chartSign j u) (by simpa only[chartSign_abs] using hu)
 have pos:0≤sin (phi j (chartSign j u)):=sin_nonneg_of_nonneg_of_le_pi (by linarith only[cr.1]) (by linarith only[cr.2])
 rw[abs_of_nonneg pos]
 exact full_original_ratio q j i
theorem strong_slot(q:chartCell)(i:Slot)(hp:0<pop i):
 (143/100:ℝ)*954*|sin (siteAngle q i.1 i.2)|≤(pop i:ℝ):=by
 rcases i with ⟨j,b⟩
 cases b
 · change 0<secondSize j at hp
   have eq:firstSize j=secondSize j:=by
    have p:=(actual_split j).2;split_ifs at p
    · omega
    · exact p
   have h:=strong_vertex q j (.inr ⟨0,hp⟩)
   simpa only[siteAngle,globalOffset,Bool.false_eq_true,if_false,sub_eq_add_neg,eq,pop] using h
 · change 0<firstSize j at hp
   simpa only[siteAngle,globalOffset,if_true,pop] using strong_vertex q j (.inl ⟨0,hp⟩)
#print axioms strong_slot
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
