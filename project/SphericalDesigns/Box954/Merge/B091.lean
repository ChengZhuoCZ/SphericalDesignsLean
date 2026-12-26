import SphericalDesigns.Box954.Merge.W091
import SphericalDesigns.Adjoint954.R091
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T091
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_91(n:Fin 15)(j:ℕ):
 termQ 1 33 (muls[91]!) z91 j n.val =
 (2^20*extterm false n ((33:ℤ)-(j:ℤ))-muR091*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR091.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products91 n
 have mu:muls[91]!=muR091:=by decide +kernel
 rw[mu];exact joint_row_table WR091 false n 33 muR091 z91 j (checkR091 true) p.1 p.2
theorem weight_exact_91:(((List.range 250).map (fun j=>(WR091.w j).natAbs)).sum:Int)=wnum[91]!:=by
 have ew(j:ℕ):WR091.w j=Joint954.dig (if j<125 then x91 else y91) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_91,Int.toNat_of_nonneg (pos_91)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
