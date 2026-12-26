import SphericalDesigns.Box954.Merge.W006
import SphericalDesigns.Adjoint954.R006
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T006
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_6(n:Fin 15)(j:ℕ):
 termQ 0 6 (muls[6]!) z6 j n.val =
 (2^20*extterm true n ((6:ℤ)-(j:ℤ))-muR006*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR006.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products6 n
 have mu:muls[6]!=muR006:=by decide +kernel
 rw[mu];exact joint_row_table WR006 true n 6 muR006 z6 j (checkR006 true) p.1 p.2
theorem weight_exact_6:(((List.range 250).map (fun j=>(WR006.w j).natAbs)).sum:Int)=wnum[6]!:=by
 have ew(j:ℕ):WR006.w j=Joint954.dig (if j<125 then x6 else y6) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_6,Int.toNat_of_nonneg (pos_6)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
