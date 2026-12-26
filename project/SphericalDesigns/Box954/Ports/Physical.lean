import SphericalDesigns.Box954.Ports.Checked
import SphericalDesigns.Box954.Ports.HalfReal
import SphericalDesigns.Box954.MotionAction
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Real Complex Kernel Kernel.Characteristic.Direct954 SourceSolve
noncomputable section
set_option maxHeartbeats 1200000
namespace AtSite
variable(P:(j:Fin 504)→AtSite j) (total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2)
include total
theorem physical_pole_size (s:Bool):‖actualNL P false (PortCheck.slotY s)‖<385/1000+(ep:ℝ):=by
 let j:=PortCheck.slotY s
 have b:=cropped_packet P total (1:Fin 2) j
 change ‖packetNL P false j‖ ≤ _ at b
 have t: (PortCheck.up 1 j:ℝ)<385/1000:=by simpa only[j,Rat.cast_div,Rat.cast_ofNat] using (Rat.cast_lt (K:=ℝ)).2 (PortCheck.polar_cases s)
 have a:=range_enclosure P false j (by cases s <;>decide) (by cases s <;>decide) total
 exact lt_of_le_of_lt (norm_le_norm_sub_add _ _) ((add_lt_add a (b.trans_lt t)).trans_eq (add_comm ..))
theorem physical_exterior (c:Bool)(j:ℤ)(lo: -252≤j)(hi:j≤756)(outside:j<0 ∨ 503<j):
 ‖actualNL P c j‖<(ext:ℝ):=by
 let C:Fin 2:=⟨classIx c,by cases c <;> decide⟩
 have a:=range_enclosure P c j (by omega) (by omega) total
 suffices ‖packetNL P c j‖+(ep:ℝ)<(ext:ℝ) by
  linarith only[norm_le_norm_sub_add (actualNL P c j) (packetNL P c j),a,this]
 by_cases h:j≤ -(if C.val=0 then 1 else 12) ∨ 503+(if C.val=0 then 1 else 12)≤j
 · rcases h with h|h
   · have b:=half_packet P total C j false h
     change ‖packetNL P c j‖≤_ at b
     have q:(PortCheck.halfCharge C.val false:ℝ)+ep < (ext:ℝ):=by exact_mod_cast PortCheck.outer_cases C false
     linarith only[b,q]
   · have b:=half_packet P total C j true h
     change ‖packetNL P c j‖≤_ at b
     have q:(PortCheck.halfCharge C.val true:ℝ)+ep < (ext:ℝ):=by exact_mod_cast PortCheck.outer_cases C true
     linarith only[b,q]
 · have bit:C.val=1:=by split_ifs at h <;>omega
   have hg:=h
   rw[if_neg (by omega:¬C.val=0)] at hg
   let i:Fin 22:=if p:j<0 then ⟨(-j-1).toNat,by omega⟩ else ⟨(j-504).toNat+11,by omega⟩
   have eq:PortCheck.edge i.val=j:=by
    dsimp[i];split <;>rename_i p <;>simp only[Fin.val_mk]
    · rw[PortCheck.edge,if_pos (by omega)];omega
    · rw[PortCheck.edge,if_neg (by omega)];omega
   have b:=cropped_packet P total C j
   change ‖packetNL P c j‖≤_ at b
   have q:((PortCheck.up 1 (PortCheck.edge i.val):ℝ)+ep)<(ext:ℝ):=by exact_mod_cast PortCheck.cropped_cases i
   rw[eq] at q;rw[bit] at b;linarith only[b,q]
#print axioms physical_exterior
#print axioms physical_pole_size
end AtSite
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
