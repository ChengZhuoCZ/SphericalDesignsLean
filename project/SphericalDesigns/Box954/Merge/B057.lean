import SphericalDesigns.Box954.Merge.W057
import SphericalDesigns.Adjoint954.R057
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T057
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_57(n:Fin 15)(j:ℕ):
 termQ 0 57 (muls[57]!) z57 j n.val =
 (2^20*extterm true n ((57:ℤ)-(j:ℤ))-muR057*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR057.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products57 n
 have mu:muls[57]!=muR057:=by decide +kernel
 rw[mu];exact joint_row_table WR057 true n 57 muR057 z57 j (checkR057 true) p.1 p.2
theorem weight_exact_57:(((List.range 250).map (fun j=>(WR057.w j).natAbs)).sum:Int)=wnum[57]!:=by
 have ew(j:ℕ):WR057.w j=Joint954.dig (if j<125 then x57 else y57) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_57,Int.toNat_of_nonneg (pos_57)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
