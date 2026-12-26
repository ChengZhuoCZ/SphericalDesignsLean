import SphericalDesigns.BoxCenter954.All
import SphericalDesigns.Box954.Tests
import Mathlib.Tactic
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords
open Real
noncomputable section
set_option maxHeartbeats 1000000
theorem actual_pair (c:Fin 2)(j:Fin 504):
 ws[c.val*504+j.val]! = convAt 1 c.val j.val+ss*nulR[c.val*504+j.val]! ∧
 bs[c.val*504+j.val]! =
   pop c.val j.val*(bd/dex)+
    (convAt 0 c.val j.val+convAt 2 c.val j.val+sign c.val*convAt 2 c.val (503-j.val))*(bd/(ss*dex))+
    (polR[c.val*504+j.val]!+sign c.val*polR[c.val*504+(503-j.val)]!)*(bd/(16*dex))+
    (if c.val=0 then (1463266740786165:ℤ)*((10^9*910116)-nomR[j.val]!-nomR[j.val+1]!) else 0)*(bd/(10^24*910116)):=by
 have h:=wholeCenters j c
 simp only[Nat.zero_add] at h
 unfold bind_i at h
 rcases of_decide_eq_true h with ⟨x,y⟩
 exact ⟨x,by simpa only [add_assoc] using y⟩
theorem anchor_words (c:Fin 2)(j:Fin 504):
 (wes c.val j.val:ℝ)=(convAt 1 c.val j.val:ℝ)/(2^48*10^12)+(nulR[c.val*504+j.val]!:ℝ)/10^12:=by
 unfold wes;push_cast;rw[(actual_pair c j).1];push_cast;norm_num[ss,dex];ring
theorem base_words (c:Fin 2)(j:Fin 504):
 (bas c.val j.val:ℝ)= (pop c.val j.val:ℝ)/10^12+
   ((convAt 0 c.val j.val:ℝ)+convAt 2 c.val j.val+(sign c.val:ℝ)*convAt 2 c.val (503-j.val))/(2^48*10^12)+
   ((polR[c.val*504+j.val]!:ℝ)+(sign c.val:ℝ)*polR[c.val*504+(503-j.val)]!)/(16*10^12)+
   (if c.val=0 then (1463266740786165:ℝ)*(10^9*910116-(nomR[j.val]!:ℝ)-(nomR[j.val+1]!:ℝ)) else 0)/(10^24*910116):=by
 unfold bas
 push_cast;rw[(actual_pair c j).2];split_ifs <;>push_cast <;>norm_num[bd,ss,dex] <;>ring
#print axioms base_words
#print axioms anchor_words
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords
