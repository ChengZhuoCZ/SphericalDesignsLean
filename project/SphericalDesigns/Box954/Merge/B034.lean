import SphericalDesigns.Box954.Merge.W034
import SphericalDesigns.Adjoint954.R034
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T034
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_34(n:Fin 15)(j:ℕ):
 termQ 0 34 (muls[34]!) z34 j n.val =
 (2^20*extterm true n ((34:ℤ)-(j:ℤ))-muR034*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR034.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products34 n
 have mu:muls[34]!=muR034:=by decide +kernel
 rw[mu];exact joint_row_table WR034 true n 34 muR034 z34 j (checkR034 true) p.1 p.2
theorem weight_exact_34:(((List.range 250).map (fun j=>(WR034.w j).natAbs)).sum:Int)=wnum[34]!:=by
 have ew(j:ℕ):WR034.w j=Joint954.dig (if j<125 then x34 else y34) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_34,Int.toNat_of_nonneg (pos_34)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
