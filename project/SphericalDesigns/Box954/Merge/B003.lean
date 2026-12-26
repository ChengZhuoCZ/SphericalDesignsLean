import SphericalDesigns.Box954.Merge.W003
import SphericalDesigns.Adjoint954.R003
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T003
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_3(n:Fin 15)(j:ℕ):
 termQ 0 3 (muls[3]!) z3 j n.val =
 (2^20*extterm true n ((3:ℤ)-(j:ℤ))-muR003*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR003.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products3 n
 have mu:muls[3]!=muR003:=by decide +kernel
 rw[mu];exact joint_row_table WR003 true n 3 muR003 z3 j (checkR003 true) p.1 p.2
theorem weight_exact_3:(((List.range 250).map (fun j=>(WR003.w j).natAbs)).sum:Int)=wnum[3]!:=by
 have ew(j:ℕ):WR003.w j=Joint954.dig (if j<125 then x3 else y3) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_3,Int.toNat_of_nonneg (pos_3)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
