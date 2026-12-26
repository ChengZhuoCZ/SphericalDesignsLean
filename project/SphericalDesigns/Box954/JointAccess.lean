import SphericalDesigns.Joint954.Coupled
import SphericalDesigns.Box954.Tests
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Kernel.Characteristic.Direct954 Joint954 SourceSolve
set_option maxHeartbeats 1500000
set_option maxRecDepth 64000
def classIx(c:Bool):Nat:=if c then 0 else 1
theorem same_k(c:Bool)(n:Fin 15)(k:ℤ):kfun (classIx c) n.val k=extterm c n k:=by
 unfold kfun extterm
 split
 · unfold cf records classIx
   cases c <;>simp[classIx,Nat.mul_comm]
 · rfl
/-- Corrected signed correlation Q is not an independent, assumed numeric
predicate: this theorem ties its decoded word exactly to the row's actual
signed finite section of the K1...15 coefficient table. -/
theorem joint_row_table(a:AWitness)(c:Bool)(n:Fin 15)(d:Nat)(μ:Int)(zz:Array Nat)(j:Nat)
 (ac:a.check true)(zc:zz[n.val]!<B104^250)
 (hh:word 125 (bank true n.val)*word 125 a.x+word 125 (bank false n.val)*word 125 a.y=word 250 zz[n.val]!):
 termQ (classIx c) d μ zz j n.val=
   (2^20*extterm c n ((d:ℤ)-(j:ℤ))-μ*extterm false n (-(j:ℤ)))*10^12+
   2^20*∑i∈Finset.range 250,a.w i*extterm (sel i) n (-1-(i%125:ℕ)-(j:ℤ)):=by
 rw[←signed_actual_row a n zz[n.val]! c d μ j ac zc hh]
 unfold termQ rawQ
 rw[same_k c n]
 rw[show kfun 1 n.val (-(j:ℤ))=extterm false n (-(j:ℤ)) from same_k false n _]
 -- dig is the same 104-bit signed decoding in both namespaces.
 rfl
#print axioms joint_row_table
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
