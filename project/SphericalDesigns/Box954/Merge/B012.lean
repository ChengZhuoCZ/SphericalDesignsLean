import SphericalDesigns.Box954.Merge.W012
import SphericalDesigns.Adjoint954.R012
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T012
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_12(n:Fin 15)(j:ℕ):
 termQ 0 12 (muls[12]!) z12 j n.val =
 (2^20*extterm true n ((12:ℤ)-(j:ℤ))-muR012*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR012.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products12 n
 have mu:muls[12]!=muR012:=by decide +kernel
 rw[mu];exact joint_row_table WR012 true n 12 muR012 z12 j (checkR012 true) p.1 p.2
theorem weight_exact_12:(((List.range 250).map (fun j=>(WR012.w j).natAbs)).sum:Int)=wnum[12]!:=by
 have ew(j:ℕ):WR012.w j=Joint954.dig (if j<125 then x12 else y12) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_12,Int.toNat_of_nonneg (pos_12)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
