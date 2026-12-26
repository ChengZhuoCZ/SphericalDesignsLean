import SphericalDesigns.Box954.Merge.W047
import SphericalDesigns.Adjoint954.R047
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T047
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_47(n:Fin 15)(j:ℕ):
 termQ 0 47 (muls[47]!) z47 j n.val =
 (2^20*extterm true n ((47:ℤ)-(j:ℤ))-muR047*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR047.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products47 n
 have mu:muls[47]!=muR047:=by decide +kernel
 rw[mu];exact joint_row_table WR047 true n 47 muR047 z47 j (checkR047 true) p.1 p.2
theorem weight_exact_47:(((List.range 250).map (fun j=>(WR047.w j).natAbs)).sum:Int)=wnum[47]!:=by
 have ew(j:ℕ):WR047.w j=Joint954.dig (if j<125 then x47 else y47) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_47,Int.toNat_of_nonneg (pos_47)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
