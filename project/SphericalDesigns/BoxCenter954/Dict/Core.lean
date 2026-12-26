import SphericalDesigns.BoxCenter954.Words
import SphericalDesigns.Mass954.SolWords
import SphericalDesigns.Mass954.Data
import SphericalDesigns.SourceSolve954.PWords
import SphericalDesigns.PolarFFT954.Stages
import SphericalDesigns.SourceSolve954.NullBinding
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords
open Real Complex BoxFFT Kernel.Characteristic Kernel.Characteristic.Wide Kernel.Characteristic.Direct954 SourceSolve
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def ix(c:Bool):Nat:=if c then 0 else 1
def side(c:Nat):Bool:=decide (c=0)
def sourcePulse(c:Bool)(j:Nat):Int:=if h:j≤125 then
 (Null954.aggregate ⟨j+125,by omega⟩ (!c)).1 else 0

inductive Dict where | prefix | mass | sour | angular | pulse | linear deriving DecidableEq
def condition:Dict→Nat→Prop
 | .prefix,j=>nomR[j]! = nom j
 | .mass,j=>∀c:Bool,massRaw[ix c*1009+j]! = (if c then massReT else massReF)[j]!
 | .sour,j=>northR[j]! = VN[j]! ∧ southR[j]! = VS[j]! ∧ aR[j]! = Av[j]! ∧ pR[j]! = Pv[j]!
 | .angular,j=>∀c:Bool,polR[ix c*504+j]! = (Packed.word (Polar954FFT.layers c 10) j).1
 | .pulse,j=>∀c:Bool,nulR[ix c*504+j]! = sourcePulse c j
 | .linear,j=>∀r c:Bool,cdata (if r=c then 0 else ix r+1) j=center j r c
instance (d:Dict)(j:Nat):Decidable (condition d j):=by cases d <;> unfold condition <;> infer_instance
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords
