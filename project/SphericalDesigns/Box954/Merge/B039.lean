import SphericalDesigns.Box954.Merge.W039
import SphericalDesigns.Adjoint954.R039
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T039
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_39(n:Fin 15)(j:ℕ):
 termQ 0 39 (muls[39]!) z39 j n.val =
 (2^20*extterm true n ((39:ℤ)-(j:ℤ))-muR039*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR039.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products39 n
 have mu:muls[39]!=muR039:=by decide +kernel
 rw[mu];exact joint_row_table WR039 true n 39 muR039 z39 j (checkR039 true) p.1 p.2
theorem weight_exact_39:(((List.range 250).map (fun j=>(WR039.w j).natAbs)).sum:Int)=wnum[39]!:=by
 have ew(j:ℕ):WR039.w j=Joint954.dig (if j<125 then x39 else y39) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_39,Int.toNat_of_nonneg (pos_39)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
