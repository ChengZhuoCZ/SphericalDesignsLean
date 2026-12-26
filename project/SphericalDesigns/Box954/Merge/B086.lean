import SphericalDesigns.Box954.Merge.W086
import SphericalDesigns.Adjoint954.R086
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T086
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_86(n:Fin 15)(j:ℕ):
 termQ 1 28 (muls[86]!) z86 j n.val =
 (2^20*extterm false n ((28:ℤ)-(j:ℤ))-muR086*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR086.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products86 n
 have mu:muls[86]!=muR086:=by decide +kernel
 rw[mu];exact joint_row_table WR086 false n 28 muR086 z86 j (checkR086 true) p.1 p.2
theorem weight_exact_86:(((List.range 250).map (fun j=>(WR086.w j).natAbs)).sum:Int)=wnum[86]!:=by
 have ew(j:ℕ):WR086.w j=Joint954.dig (if j<125 then x86 else y86) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_86,Int.toNat_of_nonneg (pos_86)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
