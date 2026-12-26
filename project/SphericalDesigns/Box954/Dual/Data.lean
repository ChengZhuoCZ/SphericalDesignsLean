import SphericalDesigns.Box954.Tests
import SphericalDesigns.Joint954.Words
import SphericalDesigns.SourceSolve954.PolyData
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Kernel.Characteristic.Direct954 Joint954 SourceSolve
def ww(x y i:Nat):Int:=Joint954.dig (if i<125 then x else y) (i%125)
def fword(a c:Bool):Nat:=if a=c then PolyData.K0 else if a then PolyData.K1 else PolyData.K2
def checks(x y nn ny:Nat)(c:Bool):Prop:=
 x<2^(104*125) ∧ y<2^(104*125) ∧ (if c then nn else ny)<2^(104*250) ∧
 (∀i:Fin 125,(Joint954.dig x i.val).natAbs≤2^45 ∧ (Joint954.dig y i.val).natAbs≤2^45) ∧
 word 125 (fword true c)*word 125 x+word 125 (fword false c)*word 125 y=
 word 250 (if c then nn else ny)
instance(x y nn ny:Nat)(c:Bool):Decidable (checks x y nn ny c):=by unfold checks;infer_instance
def res(x y nn ny r i:Nat):Int:=
 let j:=i%125
 let c:Nat:=if r<58 then 0 else 1
 let a:Nat:=if i<125 then 0 else 1
 let seed:=(2^20:Int)*cfun c a (((r%58:Nat):Int)-(j:Int))-muls[r]!*cfun 1 a (-(j:Int))
 (2^48*ww x y i-Joint954.dig (if i<125 then nn else ny) (124-j))*2^20-seed*10^12
def resTotal(x y n s r:Nat):Nat:=((List.range 250).map (fun i=>(res x y n s r i).natAbs)).sum
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
