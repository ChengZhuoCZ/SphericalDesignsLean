import SphericalDesigns.Box954.Merge.W033
import SphericalDesigns.Adjoint954.R033
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T033
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_33(n:Fin 15)(j:ℕ):
 termQ 0 33 (muls[33]!) z33 j n.val =
 (2^20*extterm true n ((33:ℤ)-(j:ℤ))-muR033*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR033.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products33 n
 have mu:muls[33]!=muR033:=by decide +kernel
 rw[mu];exact joint_row_table WR033 true n 33 muR033 z33 j (checkR033 true) p.1 p.2
theorem weight_exact_33:(((List.range 250).map (fun j=>(WR033.w j).natAbs)).sum:Int)=wnum[33]!:=by
 have ew(j:ℕ):WR033.w j=Joint954.dig (if j<125 then x33 else y33) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_33,Int.toNat_of_nonneg (pos_33)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
