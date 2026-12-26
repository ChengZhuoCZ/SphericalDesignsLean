import SphericalDesigns.Box954.Merge.W053
import SphericalDesigns.Adjoint954.R053
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T053
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_53(n:Fin 15)(j:ℕ):
 termQ 0 53 (muls[53]!) z53 j n.val =
 (2^20*extterm true n ((53:ℤ)-(j:ℤ))-muR053*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR053.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products53 n
 have mu:muls[53]!=muR053:=by decide +kernel
 rw[mu];exact joint_row_table WR053 true n 53 muR053 z53 j (checkR053 true) p.1 p.2
theorem weight_exact_53:(((List.range 250).map (fun j=>(WR053.w j).natAbs)).sum:Int)=wnum[53]!:=by
 have ew(j:ℕ):WR053.w j=Joint954.dig (if j<125 then x53 else y53) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_53,Int.toNat_of_nonneg (pos_53)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
