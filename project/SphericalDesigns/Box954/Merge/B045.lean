import SphericalDesigns.Box954.Merge.W045
import SphericalDesigns.Adjoint954.R045
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T045
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_45(n:Fin 15)(j:ℕ):
 termQ 0 45 (muls[45]!) z45 j n.val =
 (2^20*extterm true n ((45:ℤ)-(j:ℤ))-muR045*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR045.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products45 n
 have mu:muls[45]!=muR045:=by decide +kernel
 rw[mu];exact joint_row_table WR045 true n 45 muR045 z45 j (checkR045 true) p.1 p.2
theorem weight_exact_45:(((List.range 250).map (fun j=>(WR045.w j).natAbs)).sum:Int)=wnum[45]!:=by
 have ew(j:ℕ):WR045.w j=Joint954.dig (if j<125 then x45 else y45) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_45,Int.toNat_of_nonneg (pos_45)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
