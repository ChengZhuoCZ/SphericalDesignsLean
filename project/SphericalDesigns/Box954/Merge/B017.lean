import SphericalDesigns.Box954.Merge.W017
import SphericalDesigns.Adjoint954.R017
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T017
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_17(n:Fin 15)(j:ℕ):
 termQ 0 17 (muls[17]!) z17 j n.val =
 (2^20*extterm true n ((17:ℤ)-(j:ℤ))-muR017*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR017.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products17 n
 have mu:muls[17]!=muR017:=by decide +kernel
 rw[mu];exact joint_row_table WR017 true n 17 muR017 z17 j (checkR017 true) p.1 p.2
theorem weight_exact_17:(((List.range 250).map (fun j=>(WR017.w j).natAbs)).sum:Int)=wnum[17]!:=by
 have ew(j:ℕ):WR017.w j=Joint954.dig (if j<125 then x17 else y17) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_17,Int.toNat_of_nonneg (pos_17)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
