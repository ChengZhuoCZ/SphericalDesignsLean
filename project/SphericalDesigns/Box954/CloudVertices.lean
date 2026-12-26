import SphericalDesigns.Box954.CloudSeparation
import SphericalDesigns.SphericalChart
import SphericalDesigns.Separation
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000
abbrev VertexAt(j:Fin 504):=Fin (firstSize j) ⊕ Fin (secondSize j)
abbrev CloudVertex:=Σ j:Fin 504,VertexAt j
lemma small_polygon(j:Fin 504):secondSize j≤firstSize j:=by
 have h:=(actual_split j).2
 by_cases e:(distIx j).val=0
 · rw[if_pos e] at h;omega
 · rw[if_neg e] at h;omega
def longitudeSlot{j:Fin 504}:VertexAt j→Fin (2*firstSize j)
 | .inl i=>⟨2*i.val,by omega⟩
 | .inr i=>⟨2*i.val+1,by have h:=small_polygon j;omega⟩
lemma slot_injective(j:Fin 504):Function.Injective (@longitudeSlot j):=by
 intro a b h;have p:=congrArg Fin.val h;cases a with
 | inl x=>cases b with
           |inl y=>dsimp[longitudeSlot] at p;exact congrArg Sum.inl (Fin.ext (by omega))
           |inr y=>dsimp[longitudeSlot] at p;omega
 | inr x=>cases b with
           |inl y=>dsimp[longitudeSlot] at p;omega
           |inr y=>dsimp[longitudeSlot] at p;exact congrArg Sum.inr (Fin.ext (by omega))
def chartSign(j:Fin 504)(u:ℝ):ℝ:=if 252≤j.val then -u else u
lemma chartSign_abs(j:Fin 504)(u:ℝ):|chartSign j u|=|u|:=by unfold chartSign;split_ifs <;>simp
lemma global_sine(j:Fin 504)(u:ℝ):sin (phi j (chartSign j u))=sin (localPhi j u):=by
 unfold chartSign;by_cases e:252≤j.val
 · rw[if_pos e,←south_global_angle _ e,sin_pi_sub]
 · have g:geoSlot j=j:=by apply Fin.ext;change min j.val (503-j.val)=j.val;omega
   simp only[if_neg e,localPhi,g]
lemma chart_cap(j:Fin 504){u:ℝ}(e:|u|≤(Transition.Geom.Raw.threshold (distIx j).val:ℝ)):
 |chartSign j u|≤9/10:=by
 rw[chartSign_abs];apply e.trans;have a:=(Rat.cast_le (K:=ℝ)).2 (actual_threshold j)
 split_ifs at a <;>norm_num at a ⊢ <;>linarith
lemma chart_nopoles(j:Fin 504){u:ℝ}(e:|u|≤(Transition.Geom.Raw.threshold (distIx j).val:ℝ)):
 phi j (chartSign j u)∈Set.Icc 0 π:=by
 have h:=true_clear j (x:=chartSign j u) (by rwa[chartSign_abs])
 exact ⟨by linarith only[h.1],by linarith only[h.2]⟩
def originalLongitude(j:Fin 504)(v:VertexAt j):ℝ:=
 (if j.val<252 then 0 else π/(2*firstSize j))+π*(longitudeSlot v:ℝ)/firstSize j
/-- Throughout the real transition box, choosing the allowed half-step stagger
at level 40 as well yields strictly separated Gaussian correction sites. Both
ordinary central populations remain distinct and are computed independently. -/
def seed954(u:(j:Fin 504)→VertexAt j→ℝ)(v:CloudVertex):Sphere2:=
 latlon (phi v.1 (chartSign v.1 (u v.1 v.2))) (originalLongitude v.1 v.2)
lemma seed954_same(j:Fin 504)(u:VertexAt j→ℝ)
 (band:∀i,|u i|≤(Transition.Geom.Raw.threshold (distIx j).val:ℝ))
 (a b:VertexAt j)(ab:a≠b):
 2*(85/1000/954:ℝ)<dist (latlon (phi j (chartSign j (u a))) (originalLongitude j a))
                         (latlon (phi j (chartSign j (u b))) (originalLongitude j b)):=by
 have g(i:VertexAt j):(firstSize j:ℝ)<4*954*sin (phi j (chartSign j (u i))):=by
  rw[global_sine];exact (physical_poly_count j (band i)).1
 apply lt_trans (by norm_num:2*(85/1000/954:ℝ)<1/(2*954))
 exact same_group_separated 954 (firstSize j) _ _ ((slot_injective j).ne ab) _ (by norm_num) (g a) (g b)
theorem genuine_separation (u:(j:Fin 504)→VertexAt j→ℝ)
 (band:∀j i,|u j i|≤(Transition.Geom.Raw.threshold (distIx j).val:ℝ))
 (a b:CloudVertex)(ne:a≠b):
 2*(85/1000/954:ℝ)<dist (seed954 u a) (seed954 u b):=by
 rcases a with ⟨j,p⟩;rcases b with ⟨k,q⟩
 rcases lt_trichotomy j k with hj|e|hk
 · exact cross_group_gap hj (chart_cap j (band j p)) (chart_cap k (band k q)) _ _ (chart_nopoles j (band j p)) (chart_nopoles k (band k q))
 · subst k; exact seed954_same _ _ (band j) _ _ (fun t=>ne (congrArg (Sigma.mk j) t))
 · rw[dist_comm];exact cross_group_gap hk (chart_cap k (band k q)) (chart_cap j (band j p)) _ _ (chart_nopoles k (band k q)) (chart_nopoles j (band j p))
theorem moved_vertices_injective (u:(j:Fin 504)→VertexAt j→ℝ)
 (band:∀j i,|u j i|≤(Transition.Geom.Raw.threshold (distIx j).val:ℝ))
 (w:CloudVertex→Ambient)(ortho:∀i,inner ℝ (seed954 u i).val (w i)=0)
 (small:∀i,‖w i‖≤85/1000/954):
 Function.Injective (fun i=>exponential (seed954 u i) (w i) (ortho i)):=by
 apply injective_of_separated_motion (seed954 u) _ (85/1000/954) (fun i j ne=>genuine_separation u band i j ne)
 intro i
 rw[dist_comm]
 exact (exponential_distance _ _ _).trans (small i)
#print axioms genuine_separation
#print axioms moved_vertices_injective
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
