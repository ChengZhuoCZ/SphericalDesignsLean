import SphericalDesigns.Box954.Merge.W077
import SphericalDesigns.Adjoint954.R077
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T077
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_77(n:Fin 15)(j:ℕ):
 termQ 1 19 (muls[77]!) z77 j n.val =
 (2^20*extterm false n ((19:ℤ)-(j:ℤ))-muR077*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR077.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products77 n
 have mu:muls[77]!=muR077:=by decide +kernel
 rw[mu];exact joint_row_table WR077 false n 19 muR077 z77 j (checkR077 true) p.1 p.2
theorem weight_exact_77:(((List.range 250).map (fun j=>(WR077.w j).natAbs)).sum:Int)=wnum[77]!:=by
 have ew(j:ℕ):WR077.w j=Joint954.dig (if j<125 then x77 else y77) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_77,Int.toNat_of_nonneg (pos_77)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
