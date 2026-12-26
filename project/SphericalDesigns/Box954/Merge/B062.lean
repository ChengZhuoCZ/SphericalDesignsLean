import SphericalDesigns.Box954.Merge.W062
import SphericalDesigns.Adjoint954.R062
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T062
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_62(n:Fin 15)(j:ℕ):
 termQ 1 4 (muls[62]!) z62 j n.val =
 (2^20*extterm false n ((4:ℤ)-(j:ℤ))-muR062*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR062.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products62 n
 have mu:muls[62]!=muR062:=by decide +kernel
 rw[mu];exact joint_row_table WR062 false n 4 muR062 z62 j (checkR062 true) p.1 p.2
theorem weight_exact_62:(((List.range 250).map (fun j=>(WR062.w j).natAbs)).sum:Int)=wnum[62]!:=by
 have ew(j:ℕ):WR062.w j=Joint954.dig (if j<125 then x62 else y62) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_62,Int.toNat_of_nonneg (pos_62)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
