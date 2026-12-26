import SphericalDesigns.Box954.Merge.W109
import SphericalDesigns.Adjoint954.R109
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T109
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_109(n:Fin 15)(j:ℕ):
 termQ 1 51 (muls[109]!) z109 j n.val =
 (2^20*extterm false n ((51:ℤ)-(j:ℤ))-muR109*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR109.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products109 n
 have mu:muls[109]!=muR109:=by decide +kernel
 rw[mu];exact joint_row_table WR109 false n 51 muR109 z109 j (checkR109 true) p.1 p.2
theorem weight_exact_109:(((List.range 250).map (fun j=>(WR109.w j).natAbs)).sum:Int)=wnum[109]!:=by
 have ew(j:ℕ):WR109.w j=Joint954.dig (if j<125 then x109 else y109) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_109,Int.toNat_of_nonneg (pos_109)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
