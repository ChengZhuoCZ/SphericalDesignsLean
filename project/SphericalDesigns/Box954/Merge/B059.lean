import SphericalDesigns.Box954.Merge.W059
import SphericalDesigns.Adjoint954.R059
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T059
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_59(n:Fin 15)(j:ℕ):
 termQ 1 1 (muls[59]!) z59 j n.val =
 (2^20*extterm false n ((1:ℤ)-(j:ℤ))-muR059*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR059.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products59 n
 have mu:muls[59]!=muR059:=by decide +kernel
 rw[mu];exact joint_row_table WR059 false n 1 muR059 z59 j (checkR059 true) p.1 p.2
theorem weight_exact_59:(((List.range 250).map (fun j=>(WR059.w j).natAbs)).sum:Int)=wnum[59]!:=by
 have ew(j:ℕ):WR059.w j=Joint954.dig (if j<125 then x59 else y59) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_59,Int.toNat_of_nonneg (pos_59)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
