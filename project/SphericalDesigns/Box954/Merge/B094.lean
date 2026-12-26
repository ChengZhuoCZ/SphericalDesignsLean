import SphericalDesigns.Box954.Merge.W094
import SphericalDesigns.Adjoint954.R094
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T094
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_94(n:Fin 15)(j:ℕ):
 termQ 1 36 (muls[94]!) z94 j n.val =
 (2^20*extterm false n ((36:ℤ)-(j:ℤ))-muR094*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR094.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products94 n
 have mu:muls[94]!=muR094:=by decide +kernel
 rw[mu];exact joint_row_table WR094 false n 36 muR094 z94 j (checkR094 true) p.1 p.2
theorem weight_exact_94:(((List.range 250).map (fun j=>(WR094.w j).natAbs)).sum:Int)=wnum[94]!:=by
 have ew(j:ℕ):WR094.w j=Joint954.dig (if j<125 then x94 else y94) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_94,Int.toNat_of_nonneg (pos_94)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
