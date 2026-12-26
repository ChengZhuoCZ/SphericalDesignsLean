import SphericalDesigns.Box954.Merge.W004
import SphericalDesigns.Adjoint954.R004
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T004
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_4(n:Fin 15)(j:ℕ):
 termQ 0 4 (muls[4]!) z4 j n.val =
 (2^20*extterm true n ((4:ℤ)-(j:ℤ))-muR004*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR004.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products4 n
 have mu:muls[4]!=muR004:=by decide +kernel
 rw[mu];exact joint_row_table WR004 true n 4 muR004 z4 j (checkR004 true) p.1 p.2
theorem weight_exact_4:(((List.range 250).map (fun j=>(WR004.w j).natAbs)).sum:Int)=wnum[4]!:=by
 have ew(j:ℕ):WR004.w j=Joint954.dig (if j<125 then x4 else y4) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_4,Int.toNat_of_nonneg (pos_4)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
