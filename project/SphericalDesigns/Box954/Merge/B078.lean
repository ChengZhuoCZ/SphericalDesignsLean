import SphericalDesigns.Box954.Merge.W078
import SphericalDesigns.Adjoint954.R078
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T078
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_78(n:Fin 15)(j:ℕ):
 termQ 1 20 (muls[78]!) z78 j n.val =
 (2^20*extterm false n ((20:ℤ)-(j:ℤ))-muR078*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR078.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products78 n
 have mu:muls[78]!=muR078:=by decide +kernel
 rw[mu];exact joint_row_table WR078 false n 20 muR078 z78 j (checkR078 true) p.1 p.2
theorem weight_exact_78:(((List.range 250).map (fun j=>(WR078.w j).natAbs)).sum:Int)=wnum[78]!:=by
 have ew(j:ℕ):WR078.w j=Joint954.dig (if j<125 then x78 else y78) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_78,Int.toNat_of_nonneg (pos_78)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
