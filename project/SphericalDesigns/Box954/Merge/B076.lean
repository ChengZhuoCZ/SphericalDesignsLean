import SphericalDesigns.Box954.Merge.W076
import SphericalDesigns.Adjoint954.R076
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T076
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_76(n:Fin 15)(j:ℕ):
 termQ 1 18 (muls[76]!) z76 j n.val =
 (2^20*extterm false n ((18:ℤ)-(j:ℤ))-muR076*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR076.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products76 n
 have mu:muls[76]!=muR076:=by decide +kernel
 rw[mu];exact joint_row_table WR076 false n 18 muR076 z76 j (checkR076 true) p.1 p.2
theorem weight_exact_76:(((List.range 250).map (fun j=>(WR076.w j).natAbs)).sum:Int)=wnum[76]!:=by
 have ew(j:ℕ):WR076.w j=Joint954.dig (if j<125 then x76 else y76) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_76,Int.toNat_of_nonneg (pos_76)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
