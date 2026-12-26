import SphericalDesigns.Box954.Merge.W020
import SphericalDesigns.Adjoint954.R020
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T020
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_20(n:Fin 15)(j:ℕ):
 termQ 0 20 (muls[20]!) z20 j n.val =
 (2^20*extterm true n ((20:ℤ)-(j:ℤ))-muR020*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR020.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products20 n
 have mu:muls[20]!=muR020:=by decide +kernel
 rw[mu];exact joint_row_table WR020 true n 20 muR020 z20 j (checkR020 true) p.1 p.2
theorem weight_exact_20:(((List.range 250).map (fun j=>(WR020.w j).natAbs)).sum:Int)=wnum[20]!:=by
 have ew(j:ℕ):WR020.w j=Joint954.dig (if j<125 then x20 else y20) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_20,Int.toNat_of_nonneg (pos_20)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
