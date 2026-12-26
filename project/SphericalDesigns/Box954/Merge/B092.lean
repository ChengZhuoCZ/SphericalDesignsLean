import SphericalDesigns.Box954.Merge.W092
import SphericalDesigns.Adjoint954.R092
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T092
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_92(n:Fin 15)(j:ℕ):
 termQ 1 34 (muls[92]!) z92 j n.val =
 (2^20*extterm false n ((34:ℤ)-(j:ℤ))-muR092*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR092.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products92 n
 have mu:muls[92]!=muR092:=by decide +kernel
 rw[mu];exact joint_row_table WR092 false n 34 muR092 z92 j (checkR092 true) p.1 p.2
theorem weight_exact_92:(((List.range 250).map (fun j=>(WR092.w j).natAbs)).sum:Int)=wnum[92]!:=by
 have ew(j:ℕ):WR092.w j=Joint954.dig (if j<125 then x92 else y92) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_92,Int.toNat_of_nonneg (pos_92)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
