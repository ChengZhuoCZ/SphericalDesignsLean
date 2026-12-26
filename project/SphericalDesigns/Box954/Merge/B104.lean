import SphericalDesigns.Box954.Merge.W104
import SphericalDesigns.Adjoint954.R104
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T104
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_104(n:Fin 15)(j:ℕ):
 termQ 1 46 (muls[104]!) z104 j n.val =
 (2^20*extterm false n ((46:ℤ)-(j:ℤ))-muR104*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR104.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products104 n
 have mu:muls[104]!=muR104:=by decide +kernel
 rw[mu];exact joint_row_table WR104 false n 46 muR104 z104 j (checkR104 true) p.1 p.2
theorem weight_exact_104:(((List.range 250).map (fun j=>(WR104.w j).natAbs)).sum:Int)=wnum[104]!:=by
 have ew(j:ℕ):WR104.w j=Joint954.dig (if j<125 then x104 else y104) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_104,Int.toNat_of_nonneg (pos_104)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
