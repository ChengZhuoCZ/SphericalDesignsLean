import SphericalDesigns.Box954.Merge.W054
import SphericalDesigns.Adjoint954.R054
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T054
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_54(n:Fin 15)(j:ℕ):
 termQ 0 54 (muls[54]!) z54 j n.val =
 (2^20*extterm true n ((54:ℤ)-(j:ℤ))-muR054*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR054.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products54 n
 have mu:muls[54]!=muR054:=by decide +kernel
 rw[mu];exact joint_row_table WR054 true n 54 muR054 z54 j (checkR054 true) p.1 p.2
theorem weight_exact_54:(((List.range 250).map (fun j=>(WR054.w j).natAbs)).sum:Int)=wnum[54]!:=by
 have ew(j:ℕ):WR054.w j=Joint954.dig (if j<125 then x54 else y54) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_54,Int.toNat_of_nonneg (pos_54)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
