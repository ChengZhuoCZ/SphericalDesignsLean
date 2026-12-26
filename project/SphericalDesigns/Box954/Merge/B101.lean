import SphericalDesigns.Box954.Merge.W101
import SphericalDesigns.Adjoint954.R101
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T101
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_101(n:Fin 15)(j:ℕ):
 termQ 1 43 (muls[101]!) z101 j n.val =
 (2^20*extterm false n ((43:ℤ)-(j:ℤ))-muR101*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR101.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products101 n
 have mu:muls[101]!=muR101:=by decide +kernel
 rw[mu];exact joint_row_table WR101 false n 43 muR101 z101 j (checkR101 true) p.1 p.2
theorem weight_exact_101:(((List.range 250).map (fun j=>(WR101.w j).natAbs)).sum:Int)=wnum[101]!:=by
 have ew(j:ℕ):WR101.w j=Joint954.dig (if j<125 then x101 else y101) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_101,Int.toNat_of_nonneg (pos_101)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
