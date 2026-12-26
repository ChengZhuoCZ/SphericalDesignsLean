import SphericalDesigns.Box954.Merge.W063
import SphericalDesigns.Adjoint954.R063
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T063
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_63(n:Fin 15)(j:ℕ):
 termQ 1 5 (muls[63]!) z63 j n.val =
 (2^20*extterm false n ((5:ℤ)-(j:ℤ))-muR063*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR063.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products63 n
 have mu:muls[63]!=muR063:=by decide +kernel
 rw[mu];exact joint_row_table WR063 false n 5 muR063 z63 j (checkR063 true) p.1 p.2
theorem weight_exact_63:(((List.range 250).map (fun j=>(WR063.w j).natAbs)).sum:Int)=wnum[63]!:=by
 have ew(j:ℕ):WR063.w j=Joint954.dig (if j<125 then x63 else y63) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_63,Int.toNat_of_nonneg (pos_63)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
