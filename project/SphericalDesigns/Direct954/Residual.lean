import SphericalDesigns.Direct954.Sparse
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
set_option maxHeartbeats 2000000
def sc:ℤ:=2^48
def sq0:ℤ:=2^26
def slot(p:ℕ):ℕ:=if p<32 then p else p+93
def loc(i:ℕ):ℕ:= if i<125 then i else i-93
def U(i p:ℕ):ℤ:=if i%125<32 then (sparseU[loc i]!)[p]! else 0
def di(i j:ℕ):ℤ:=if i=j then 1 else 0
def cellT(i j:ℕ):ℤ:=
 let b:=i%125+j%125+1
 di i j*sc - (if b≤125 then center (125-b) (decide (i<125)) (decide (j<125)) else 0)
def rowWord(i j:ℕ):ℤ:=(di i j*sc-cellT i j)*sq0-
 (if i%125<32 then ((List.range 64).map fun p=>U i p*cellT (slot p) j).sum else 0)
def rowL(i:ℕ):ℕ:=((List.range 250).map fun j=>(rowWord i j).natAbs).sum
def UC(i j:ℕ):ℤ:= if j%125<32 then U i (loc j) else 0
def coeffQ(i j:ℕ):ℤ:=di i j*sq0+UC i j
def qrow(i:ℕ):ℕ:=((List.range 250).map fun j=>(coeffQ i j).natAbs).sum
/-- All residual entries and Q are concretely fixed. The .01 and 2.71
bounds leave room for integer rounding and for the true Fourier kernel. -/
def residualOk(i:ℕ):Bool:= decide (100*rowL i≤2^74 ∧ 100*qrow i≤271*2^26)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
