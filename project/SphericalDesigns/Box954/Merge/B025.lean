import SphericalDesigns.Box954.Merge.W025
import SphericalDesigns.Adjoint954.R025
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T025
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_25(n:Fin 15)(j:ℕ):
 termQ 0 25 (muls[25]!) z25 j n.val =
 (2^20*extterm true n ((25:ℤ)-(j:ℤ))-muR025*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR025.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products25 n
 have mu:muls[25]!=muR025:=by decide +kernel
 rw[mu];exact joint_row_table WR025 true n 25 muR025 z25 j (checkR025 true) p.1 p.2
theorem weight_exact_25:(((List.range 250).map (fun j=>(WR025.w j).natAbs)).sum:Int)=wnum[25]!:=by
 have ew(j:ℕ):WR025.w j=Joint954.dig (if j<125 then x25 else y25) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_25,Int.toNat_of_nonneg (pos_25)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
