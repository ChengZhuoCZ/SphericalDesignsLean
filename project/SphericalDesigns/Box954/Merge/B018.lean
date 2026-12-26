import SphericalDesigns.Box954.Merge.W018
import SphericalDesigns.Adjoint954.R018
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T018
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_18(n:Fin 15)(j:ℕ):
 termQ 0 18 (muls[18]!) z18 j n.val =
 (2^20*extterm true n ((18:ℤ)-(j:ℤ))-muR018*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR018.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products18 n
 have mu:muls[18]!=muR018:=by decide +kernel
 rw[mu];exact joint_row_table WR018 true n 18 muR018 z18 j (checkR018 true) p.1 p.2
theorem weight_exact_18:(((List.range 250).map (fun j=>(WR018.w j).natAbs)).sum:Int)=wnum[18]!:=by
 have ew(j:ℕ):WR018.w j=Joint954.dig (if j<125 then x18 else y18) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_18,Int.toNat_of_nonneg (pos_18)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
