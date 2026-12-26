import SphericalDesigns.LatitudeDFTData
namespace SphericalDesigns.Construction.BoxFFT
open Complex Real Finset SphereCert.Support
open Latitude.Kernel
noncomputable section
def zeroC:Box:=⟨⟨0,0⟩,⟨0,0⟩⟩
lemma hzC:Holds B zeroC 0:=by simp[Holds,zeroC,ZBox.Holds]
def sumBoxes (f:ℕ→Box):ℕ→Box
 | 0 => zeroC
 | n + 1 => addB (sumBoxes f n) (f n)
theorem sum_ok {f:ℕ→Box}{g:ℕ→ℂ}(n:ℕ)(h:∀j<n,Holds B (f j) (g j)):Holds B (sumBoxes f n) (∑j∈range n,g j):=by
 induction n with
 |zero=>simpa[sumBoxes] using hzC
 |succ n ih=>rw[Finset.sum_range_succ];exact hadd (ih (fun j hj=>h j (by omega))) (h n (by omega))
def sumDFT (src rot:ℕ→Box)(k:ℕ):Box:=normOut (sumBoxes (fun j=>mulB B (src j) (rot ((k*j)%1024))) 1024) 1024
theorem directed_dft (f:ℝ→ℂ)(hf:Continuous f)(src rot:ℕ→Box)
 (hs:∀j<1024,Holds B (src j) (Operator.period f hf ((j/1024:ℝ):AddCircle (1:ℝ))))
 (hr:∀j<1024,Holds B (rot j) (w 10^j))(k:ℕ):
    Holds B (sumDFT src rot k) (Operator.sample f hf 1024 (k:ℤ)):=by
 let F:=fun j:ℕ=>Operator.period f hf ((j/1024:ℝ):AddCircle (1:ℝ))
 have wEq(j:ℕ):w 10^((k*j)%1024)=(root 1024^(-(k:ℤ)))^j:=by
  change w 10^((k*j)%2^10)=_
  rw[modW,pow_mul];simp only[w,Nat.reducePow,zpow_neg,zpow_natCast,inv_pow]
 have h:=sum_ok (f:=fun j=>mulB B (src j) (rot ((k*j)%1024))) (g:=fun j=>F j*(root 1024^(-(k:ℤ)))^j) 1024
   (fun j hj=>hmul bpos (hs j hj) (wEq j ▸ hr _ (Nat.mod_lt _ (by decide))))
 exact norm_out h (by decide:0<1024)
end
end SphericalDesigns.Construction.BoxFFT
