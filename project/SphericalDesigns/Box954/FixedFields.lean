import SphericalDesigns.Mass954.Seed
import SphericalDesigns.Box954.FixedPhysicalData
import SphericalDesigns.Box954.CanonicalTrial
import SphericalDesigns.Box954.CloudVertices
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
open Real Kernel Kernel.PoleNormalization Kernel.Characteristic Kernel.Characteristic.Direct954 SourceSolve
noncomputable section
set_option maxHeartbeats 650000
lemma positive_group(j:Fin 504):0<siteMass j:=by
 have a:counts j.val<counts (j.val+1):=(actual_discrete.2.1 j).1
 unfold siteMass mass
 exact_mod_cast Nat.sub_pos_of_lt a
private lemma scaled_div(m x:ℝ)(p:m≠0):m*(x/m)=x:=by rw[mul_comm,div_mul_cancel₀ _ p]
private lemma scaled_pole(m x:ℝ)(p:m≠0):
 m*(((x/m)^2-1/4)/2)=x^2/(2*m)-m/8:=by field_simp;ring
private lemma polar_index(j:Fin 504)(h:(distIx j).val=0):loc (decide (252≤j.val)) 0=j:=by
 change min 125 (min j.val (503-j.val))=0 at h
 apply Fin.ext
 unfold loc
 split_ifs with p
 · change 503-0=j.val
   have v:252≤j.val:=of_decide_eq_true p
   omega
 · change 0=j.val
   have v:¬252≤j.val:=by simpa only[decide_eq_true_eq] using p
   omega
/-- At a fixed point the true global X and Y, rather than the bookkeeping
values X and zero in the polar boxes, coincide with the reconstructed
physical linear correction at every one of the 504 original group indices. -/
theorem fixed_fields(P:(j:Fin 504)→AtSite j)(D:FixedData)(u:Node→ℝ)
 (x:∀j,coordOut P D u true j=(P j).X)(y:∀j,coordOut P D u false j=(P j).Y)(j:Fin 504):
 chartSign j (siteMass j*siteZ j (P j).X)=physicalOut P D u true j ∧
 siteMass j*siteV j (P j).X (P j).Y=physicalOut P D u false j:=by
 have p:siteMass j≠0:=(positive_group j).ne'
 have e:=x j;have f:=y j
 constructor
 · rw[siteZ,scaled_div _ _ p]
   by_cases h:252≤j.val
   · rw[chartSign,if_pos h]
     simp only[coordOut,direction,poleSign,Bool.not_true,Bool.false_and,Bool.false_eq_true,ite_false,
       h,decide_true,ite_true,neg_one_mul] at e
     exact neg_eq_iff_eq_neg.mpr e.symm
   · rw[chartSign,if_neg h]
     simpa only[coordOut,direction,poleSign,Bool.not_true,Bool.false_and,Bool.false_eq_true,ite_false,
       h,decide_false,one_mul] using e.symm
 · by_cases h:(distIx j).val=0
   · let s:=decide (252≤j.val)
     have q:loc s 0=j:=polar_index j h
     have a:=actual_poles P D u s
     unfold polarValue at a;rw[q] at a
     rw[a,siteV,if_pos h];exact scaled_pole (siteMass j) ((P j).X) p
   · rw[siteV,if_neg h,scaled_div _ _ p]
     by_cases south:252≤j.val
     · simpa only[coordOut,direction,poleSign,Bool.not_false,Bool.true_and,h,south,decide_false,
          decide_true,ite_true,ite_false,Bool.false_eq_true,one_mul] using f.symm
     · simpa only[coordOut,direction,poleSign,Bool.not_false,Bool.true_and,h,south,decide_false,
          ite_false,Bool.false_eq_true,one_mul] using f.symm
#print axioms fixed_fields
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
