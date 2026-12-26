import SphericalDesigns.Box954.Merge.W000
import SphericalDesigns.Adjoint954.R000
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T000
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_0(n:Fin 15)(j:ℕ):
 termQ 0 0 (muls[0]!) z0 j n.val =
 (2^20*extterm true n ((0:ℤ)-(j:ℤ))-muR000*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR000.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products0 n
 have mu:muls[0]!=muR000:=by decide +kernel
 rw[mu];exact joint_row_table WR000 true n 0 muR000 z0 j (checkR000 true) p.1 p.2
theorem weight_exact_0:(((List.range 250).map (fun j=>(WR000.w j).natAbs)).sum:Int)=wnum[0]!:=by
 have ew(j:ℕ):WR000.w j=Joint954.dig (if j<125 then x0 else y0) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_0,Int.toNat_of_nonneg (pos_0)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
