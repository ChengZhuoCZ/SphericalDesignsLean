import SphericalDesigns.Box954.Merge.W015
import SphericalDesigns.Adjoint954.R015
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T015
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_15(n:Fin 15)(j:ℕ):
 termQ 0 15 (muls[15]!) z15 j n.val =
 (2^20*extterm true n ((15:ℤ)-(j:ℤ))-muR015*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR015.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products15 n
 have mu:muls[15]!=muR015:=by decide +kernel
 rw[mu];exact joint_row_table WR015 true n 15 muR015 z15 j (checkR015 true) p.1 p.2
theorem weight_exact_15:(((List.range 250).map (fun j=>(WR015.w j).natAbs)).sum:Int)=wnum[15]!:=by
 have ew(j:ℕ):WR015.w j=Joint954.dig (if j<125 then x15 else y15) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_15,Int.toNat_of_nonneg (pos_15)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
