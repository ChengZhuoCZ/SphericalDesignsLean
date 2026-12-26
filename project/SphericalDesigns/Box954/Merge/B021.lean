import SphericalDesigns.Box954.Merge.W021
import SphericalDesigns.Adjoint954.R021
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T021
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_21(n:Fin 15)(j:ℕ):
 termQ 0 21 (muls[21]!) z21 j n.val =
 (2^20*extterm true n ((21:ℤ)-(j:ℤ))-muR021*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR021.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products21 n
 have mu:muls[21]!=muR021:=by decide +kernel
 rw[mu];exact joint_row_table WR021 true n 21 muR021 z21 j (checkR021 true) p.1 p.2
theorem weight_exact_21:(((List.range 250).map (fun j=>(WR021.w j).natAbs)).sum:Int)=wnum[21]!:=by
 have ew(j:ℕ):WR021.w j=Joint954.dig (if j<125 then x21 else y21) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_21,Int.toNat_of_nonneg (pos_21)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
