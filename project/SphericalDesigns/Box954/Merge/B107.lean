import SphericalDesigns.Box954.Merge.W107
import SphericalDesigns.Adjoint954.R107
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T107
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_107(n:Fin 15)(j:ℕ):
 termQ 1 49 (muls[107]!) z107 j n.val =
 (2^20*extterm false n ((49:ℤ)-(j:ℤ))-muR107*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR107.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products107 n
 have mu:muls[107]!=muR107:=by decide +kernel
 rw[mu];exact joint_row_table WR107 false n 49 muR107 z107 j (checkR107 true) p.1 p.2
theorem weight_exact_107:(((List.range 250).map (fun j=>(WR107.w j).natAbs)).sum:Int)=wnum[107]!:=by
 have ew(j:ℕ):WR107.w j=Joint954.dig (if j<125 then x107 else y107) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_107,Int.toNat_of_nonneg (pos_107)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
