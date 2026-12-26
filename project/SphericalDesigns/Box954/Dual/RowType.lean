import SphericalDesigns.Box954.Dual.Data
import SphericalDesigns.Box954.Stripes
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 2500000
structure RawRow where
 x:Nat
 y:Nat
 n:Nat
 s:Nat
 z:Array Nat
deriving Inhabited
def Numeric(r:Nat)(a:RawRow):Prop :=
 (∀b, checks a.x a.y a.n a.s b) ∧ resTotal a.x a.y a.n a.s r≤70*2^20*2^48 ∧
 (((List.range 250).map (fun j=>(ww a.x a.y j).natAbs)).sum=(wnum[r]!).toNat ∧ 0≤wnum[r]!) ∧
 (∀k:Fin 15,let z:=a.z[k.val]!; z<(2^104:Nat)^250 ∧
  word 125 (bank true k.val)*word 125 a.x+word 125 (bank false k.val)*word 125 a.y=word 250 z)
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
