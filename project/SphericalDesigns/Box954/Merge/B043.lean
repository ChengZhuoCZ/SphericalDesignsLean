import SphericalDesigns.Box954.Merge.W043
import SphericalDesigns.Adjoint954.R043
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T043
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_43(n:Fin 15)(j:ℕ):
 termQ 0 43 (muls[43]!) z43 j n.val =
 (2^20*extterm true n ((43:ℤ)-(j:ℤ))-muR043*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR043.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products43 n
 have mu:muls[43]!=muR043:=by decide +kernel
 rw[mu];exact joint_row_table WR043 true n 43 muR043 z43 j (checkR043 true) p.1 p.2
theorem weight_exact_43:(((List.range 250).map (fun j=>(WR043.w j).natAbs)).sum:Int)=wnum[43]!:=by
 have ew(j:ℕ):WR043.w j=Joint954.dig (if j<125 then x43 else y43) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_43,Int.toNat_of_nonneg (pos_43)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
