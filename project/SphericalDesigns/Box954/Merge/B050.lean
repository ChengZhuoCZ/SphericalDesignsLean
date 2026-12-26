import SphericalDesigns.Box954.Merge.W050
import SphericalDesigns.Adjoint954.R050
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T050
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_50(n:Fin 15)(j:ℕ):
 termQ 0 50 (muls[50]!) z50 j n.val =
 (2^20*extterm true n ((50:ℤ)-(j:ℤ))-muR050*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR050.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products50 n
 have mu:muls[50]!=muR050:=by decide +kernel
 rw[mu];exact joint_row_table WR050 true n 50 muR050 z50 j (checkR050 true) p.1 p.2
theorem weight_exact_50:(((List.range 250).map (fun j=>(WR050.w j).natAbs)).sum:Int)=wnum[50]!:=by
 have ew(j:ℕ):WR050.w j=Joint954.dig (if j<125 then x50 else y50) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_50,Int.toNat_of_nonneg (pos_50)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
