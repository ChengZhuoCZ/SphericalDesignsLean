import SphericalDesigns.SourceSolve954.PackedPoly
import SphericalDesigns.SourceSolve954.PolyData
import SphericalDesigns.SourceSolve954.FastJoin
import SphericalDesigns.Direct954.Carry
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open ExactWordConvolution Polynomial Finset
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 16384
def B104:ℕ:=2^104
def selV(v:Array ℤ)(c:Bool)(i:ℕ):ℤ:=v[i+(if c then 0 else 125)]!
def selK(r c:Bool)(i:ℕ):ℤ:=center i r c
def polyCode(n:ℕ)(P:ℕ):ℤ:=(P:ℤ)-zeroOffset B104 n
theorem eval_phys (n:ℕ)(f:ℕ→ℤ)(P:ℕ)(fit:P<B104^n)
 (eq:∀i:Fin n,f i=signed B104 P i):(vec n f).eval (B104:ℤ)=polyCode n P:=by
 have e:vec n f=vec n (signed B104 P):=by
  unfold vec;apply sum_congr rfl;intro i hi;rw[eq ⟨i,mem_range.mp hi⟩]
 rw[e,evalWord fit];rfl
theorem fitK0:PolyData.K0<B104^125:=by decide +kernel
theorem slotK0 : ∀i:Fin 125, selK true true i=signed B104 PolyData.K0 i:=by decide +kernel
theorem evK0:(vec 125 (selK true true)).eval (B104:ℤ)=polyCode 125 PolyData.K0:=eval_phys 125 _ _ fitK0 slotK0
theorem fitK1:PolyData.K1<B104^125:=by decide +kernel
theorem slotK1 : ∀i:Fin 125, selK true false i=signed B104 PolyData.K1 i:=by decide +kernel
theorem evK1:(vec 125 (selK true false)).eval (B104:ℤ)=polyCode 125 PolyData.K1:=eval_phys 125 _ _ fitK1 slotK1
theorem fitK2:PolyData.K2<B104^125:=by decide +kernel
theorem slotK2 : ∀i:Fin 125, selK false true i=signed B104 PolyData.K2 i:=by decide +kernel
theorem evK2:(vec 125 (selK false true)).eval (B104:ℤ)=polyCode 125 PolyData.K2:=eval_phys 125 _ _ fitK2 slotK2
theorem fitAx:PolyData.Ax<B104^125:=by decide +kernel
theorem slotAx : ∀i:Fin 125, selV Av true i=signed B104 PolyData.Ax i:=by decide +kernel
theorem evAx:(vec 125 (selV Av true)).eval (B104:ℤ)=polyCode 125 PolyData.Ax:=eval_phys 125 _ _ fitAx slotAx
theorem fitAy:PolyData.Ay<B104^125:=by decide +kernel
theorem slotAy : ∀i:Fin 125, selV Av false i=signed B104 PolyData.Ay i:=by decide +kernel
theorem evAy:(vec 125 (selV Av false)).eval (B104:ℤ)=polyCode 125 PolyData.Ay:=eval_phys 125 _ _ fitAy slotAy
theorem fitAN:PolyData.AN<B104^250:=by decide +kernel
theorem fitAS:PolyData.AS<B104^250:=by decide +kernel
theorem fitPx:PolyData.Px<B104^125:=by decide +kernel
theorem slotPx : ∀i:Fin 125, selV Pv true i=signed B104 PolyData.Px i:=by decide +kernel
theorem evPx:(vec 125 (selV Pv true)).eval (B104:ℤ)=polyCode 125 PolyData.Px:=eval_phys 125 _ _ fitPx slotPx
theorem fitPy:PolyData.Py<B104^125:=by decide +kernel
theorem slotPy : ∀i:Fin 125, selV Pv false i=signed B104 PolyData.Py i:=by decide +kernel
theorem evPy:(vec 125 (selV Pv false)).eval (B104:ℤ)=polyCode 125 PolyData.Py:=eval_phys 125 _ _ fitPy slotPy
theorem fitPN:PolyData.PN<B104^250:=by decide +kernel
theorem fitPS:PolyData.PS<B104^250:=by decide +kernel
theorem bottom_diagonal(i:ℕ):selK false false i=selK true true i:=by simp[selK,center]
theorem evBottom:(vec 125 (selK false false)).eval (B104:ℤ)=polyCode 125 PolyData.K0:=by
 rw[show selK false false=selK true true from funext bottom_diagonal];exact evK0
theorem kb(r c:Bool)(i:ℕ)(hi:i<125):|selK r c i|≤2^50:=cb i hi r c
theorem Aboundx : ∀i:Fin 125, |selV Av true i|≤2^37:=by decide +kernel
theorem Aboundy : ∀i:Fin 125, |selV Av false i|≤2^37:=by decide +kernel
theorem Pboundx : ∀i:Fin 125, |selV Pv true i|≤2^37:=by decide +kernel
theorem Pboundy : ∀i:Fin 125, |selV Pv false i|≤2^37:=by decide +kernel
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
