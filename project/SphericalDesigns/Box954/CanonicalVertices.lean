import SphericalDesigns.Box954.CanonicalTrial
import SphericalDesigns.Box954.CloudCount
open scoped RealInnerProductSpace
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1000000
def phaseA(j:Fin 504):ℝ:=if j.val<252 then 0 else 1/4
def phaseB(j:Fin 504):ℝ:=phaseA j+1/2
theorem actual_phase_A(j:Fin 504)(i:Fin (firstSize j)):
 originalLongitude j (.inl i)=polygonAngle _ (phaseA j) i:=by
 unfold originalLongitude polygonAngle phaseA
 simp only[longitudeSlot,Fin.val_mk,Nat.cast_mul,Nat.cast_ofNat]
 split_ifs <;>ring
theorem actual_phase_B(j:Fin 504)(i:Fin (secondSize j)):
 originalLongitude j (.inr i)=polygonAngle _ (phaseB j) i:=by
 have eq:firstSize j=secondSize j:=by
  have s:=(actual_split j).2;split_ifs at s with h
  · have z:=s.2;have :=i.isLt;omega
  · exact s
 unfold originalLongitude polygonAngle phaseB phaseA
 simp only[longitudeSlot,Fin.val_mk,Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat,Nat.cast_one]
 have d:((firstSize j:ℕ):ℝ)=((secondSize j:ℕ):ℝ):=by exact_mod_cast eq
 rw[d];split_ifs <;>ring
def globalOffset(q:chartCell)(j:Fin 504):VertexAt j→ℝ
 | .inl _=>siteZ j (q.val true j)+physicalSpread j (q.val true j) (q.val false j)
 | .inr _=>siteZ j (q.val true j)-physicalSpread j (q.val true j) (q.val false j)
theorem canonical_band(q:chartCell)(j:Fin 504)(i:VertexAt j):
 |globalOffset q j i|≤(Transition.Geom.Raw.threshold (distIx j).val:ℝ):=by
 have h:=((offsets_in_band j (in_physical q.property j) (spread_shape j (in_physical q.property j))).le)
 cases i with
 | inl i => exact (abs_add_le ..).trans h
 | inr i => exact (abs_sub ..).trans h
def vNorth{j}(V:LocalDirections j):VertexAt j→ℝ
 | .inl i=>V.an i
 | .inr i=>V.bn i
def vEast{j}(V:LocalDirections j):VertexAt j→ℝ
 | .inl i=>V.ae i
 | .inr i=>V.be i
def actualVelocity(q:chartCell)(V:(j:Fin 504)→LocalDirections j)(i:CloudVertex):Ambient:=
 tangentAt (phi i.1 (chartSign i.1 (globalOffset q i.1 i.2))) (originalLongitude i.1 i.2)
  (chartSign i.1 (vNorth (V i.1) i.2)) (vEast (V i.1) i.2)
theorem actualOrtho(q:chartCell)(V:(j:Fin 504)→LocalDirections j)(i:CloudVertex):
 ⟪(seed954 (globalOffset q) i).val,actualVelocity q V i⟫=0:=tangent_normal ..
lemma directionEnergy_nonneg{j}(V:LocalDirections j):0≤V.energy:=by
 apply add_nonneg <;>exact sum_nonneg (fun _ _=>add_nonneg (sq_nonneg _) (sq_nonneg _))
theorem joint_vertex_bound(q:chartCell)(V:(j:Fin 504)→LocalDirections j)
 (budget:(∑j,(V j).energy)≤(85/1000:ℝ)^2)(i:CloudVertex):‖actualVelocity q V i‖≤85/1000/954:=by
 rcases i with ⟨j,i⟩
 have sumj: (V j).energy≤(85/1000:ℝ)^2:=(single_le_sum (f:=fun j=>(V j).energy)
   (fun j _=>directionEnergy_nonneg (V j)) (mem_univ j)).trans budget
 have one:vNorth (V j) i^2+vEast (V j) i^2≤(V j).energy:=by
   unfold LocalDirections.energy
   cases i with
   | inl k=>
     apply (single_le_sum (f:=fun i=>(V j).an i^2+(V j).ae i^2)
       (fun _ _=>add_nonneg (sq_nonneg _) (sq_nonneg _)) (mem_univ k)).trans
     exact le_add_of_nonneg_right (sum_nonneg (fun _ _=>add_nonneg (sq_nonneg _) (sq_nonneg _)))
   | inr k=>
     apply (single_le_sum (f:=fun i=>(V j).bn i^2+(V j).be i^2)
       (fun _ _=>add_nonneg (sq_nonneg _) (sq_nonneg _)) (mem_univ k)).trans
     exact le_add_of_nonneg_left (sum_nonneg (fun _ _=>add_nonneg (sq_nonneg _) (sq_nonneg _)))
 have eq: (954*‖actualVelocity q V ⟨j,i⟩‖)^2=vNorth (V j) i^2+vEast (V j) i^2:=by
   unfold actualVelocity;dsimp only;rw[tangent_norm,←sq_abs (chartSign j _),chartSign_abs,sq_abs]
 have a:=one.trans sumj
 nlinarith only[eq,a,sq_nonneg (954*‖actualVelocity q V ⟨j,i⟩‖-85/1000)]
/-- All 910,116 vertices of this very same bounded motion remain distinct.
No information about vanishing exact moments is inferred from separation. -/
theorem actual_cloud_injective(q:chartCell)(V:(j:Fin 504)→LocalDirections j)
 (budget:(∑j,(V j).energy)≤(85/1000:ℝ)^2):
 Function.Injective (fun k:Fin (954^2)=>let i:=numberedVertex k
   exponential (seed954 (globalOffset q) i) (actualVelocity q V i) (actualOrtho q V i)):=
 numbered_motion (globalOffset q) (canonical_band q) _ _ (joint_vertex_bound q V budget)
#print axioms actual_cloud_injective
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
