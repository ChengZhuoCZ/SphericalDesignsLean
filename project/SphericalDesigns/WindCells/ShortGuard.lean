import SphericalDesigns.WindCells.Guard
namespace SphericalDesigns.Mask.Sample
open SphereCert.Support Finset
open Coefficients.Chart (s)
abbrev Pencil:=Bool→Bool→Bool→Fin 4→ZBox
def rawMat (F:Nat→ZBox)(X:ZBox)(K:Pencil)(i j:Fin 4):ZBox:=
 plusB (fourBox (fun a b=>partialBox X (K a b) b i j)) (scalarBox F i j)
def matGuard (c:Bool)(M:Fin 4→Fin 4→ZBox):Bool:=decide (∀i:Fin 4,
 (∑j:Fin 4,if i=j then 0 else edge (M i j))+(M i i).hi≤(constB (boundN c i) 1000000).lo)
lemma from_stages {c:Bool}{F:Nat→ZBox}{X:ZBox}{K:Pencil}{M:Fin 4→Fin 4→ZBox}
 (k:∀j b w i,LK F X j b w i=K j b w i)(m:∀i j,rawMat F X K i j=M i j)(g:matGuard c M=true):
 guard c X F=true:=by
 have a:LK F X=K:=funext fun j=>funext fun b=>funext fun w=>funext fun i=>k j b w i
 have z:Mbox X F=M:=by
  funext i j;change rawMat F X (LK F X) i j=M i j;rw[a];exact m i j
 change matGuard c (Mbox X F)=true;rw[z];exact g
#print axioms from_stages
end SphericalDesigns.Mask.Sample
