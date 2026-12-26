import SphericalDesigns.Box954.Merge.W071
import SphericalDesigns.Adjoint954.R071
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T071
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_71(n:Fin 15)(j:ℕ):
 termQ 1 13 (muls[71]!) z71 j n.val =
 (2^20*extterm false n ((13:ℤ)-(j:ℤ))-muR071*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR071.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products71 n
 have mu:muls[71]!=muR071:=by decide +kernel
 rw[mu];exact joint_row_table WR071 false n 13 muR071 z71 j (checkR071 true) p.1 p.2
theorem weight_exact_71:(((List.range 250).map (fun j=>(WR071.w j).natAbs)).sum:Int)=wnum[71]!:=by
 have ew(j:ℕ):WR071.w j=Joint954.dig (if j<125 then x71 else y71) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_71,Int.toNat_of_nonneg (pos_71)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
