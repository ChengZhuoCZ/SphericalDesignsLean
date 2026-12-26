import SphericalDesigns.Box954.Merge.W065
import SphericalDesigns.Adjoint954.R065
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T065
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_65(n:Fin 15)(j:ℕ):
 termQ 1 7 (muls[65]!) z65 j n.val =
 (2^20*extterm false n ((7:ℤ)-(j:ℤ))-muR065*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR065.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products65 n
 have mu:muls[65]!=muR065:=by decide +kernel
 rw[mu];exact joint_row_table WR065 false n 7 muR065 z65 j (checkR065 true) p.1 p.2
theorem weight_exact_65:(((List.range 250).map (fun j=>(WR065.w j).natAbs)).sum:Int)=wnum[65]!:=by
 have ew(j:ℕ):WR065.w j=Joint954.dig (if j<125 then x65 else y65) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_65,Int.toNat_of_nonneg (pos_65)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
