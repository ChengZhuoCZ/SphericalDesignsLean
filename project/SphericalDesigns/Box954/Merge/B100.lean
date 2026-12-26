import SphericalDesigns.Box954.Merge.W100
import SphericalDesigns.Adjoint954.R100
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T100
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_100(n:Fin 15)(j:ℕ):
 termQ 1 42 (muls[100]!) z100 j n.val =
 (2^20*extterm false n ((42:ℤ)-(j:ℤ))-muR100*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR100.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products100 n
 have mu:muls[100]!=muR100:=by decide +kernel
 rw[mu];exact joint_row_table WR100 false n 42 muR100 z100 j (checkR100 true) p.1 p.2
theorem weight_exact_100:(((List.range 250).map (fun j=>(WR100.w j).natAbs)).sum:Int)=wnum[100]!:=by
 have ew(j:ℕ):WR100.w j=Joint954.dig (if j<125 then x100 else y100) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_100,Int.toNat_of_nonneg (pos_100)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
