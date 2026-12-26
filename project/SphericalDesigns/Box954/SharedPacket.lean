import SphericalDesigns.Box954.OutwardSouth
import SphericalDesigns.Box954.MirrorReadout
import SphericalDesigns.Box954.ExteriorSource
import SphericalDesigns.Box954.Dual.Rows
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Real Complex Kernel Kernel.Characteristic Kernel.Characteristic.Direct954 Joint954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 1500000
set_option maxRecDepth 65536
namespace AtSite
variable(P:(j:Fin 504)→AtSite j)
lemma true_period(c:Bool){j k:ℤ}(h:1009∣j-k):actualNL P c j=actualNL P c k:=by
 have w:(fun b i=>wrapped P b (j-i))=(fun b i=>wrapped P b (k-i)):=by
    funext b i
    have d:(k-i) ≡ (j-i) [ZMOD 1009]:=Int.modEq_iff_dvd.2 (by convert h using 1 <;>ring)
    unfold wrapped;rw[show (j-i)%1009=(k-i)%1009 from d.symm]
 unfold actualNL;rw[w]
def frontBin(i:I250):ℤ:= -1-(i.val%125:ℕ)
lemma viewed_source(s:Bool)(i:I250):
 viewed s (exteriorNL P) (.inl i)=
 direction s (sel i.val)*(actualNL P (sel i.val) (realSlot s (frontBin i))).re:=by
 cases s
 · change (1:ℝ)*(actualNL P (block i) (negbin (.inl i))).re=
    1*(actualNL P (sel i.val) (frontBin i)).re
   rw[north_neg];unfold frontBin;rw[show (-(i.val%125:ℕ):ℤ)-1= -1-(i.val%125:ℕ) by ring];rfl
 · change SourceSolve.orient (.inl i)*(sgn (other (.inl i))*(actualNL P (sector (other (.inl i)))
     (negbin (other (.inl i)))).re)=poleSign (sel i.val)*(actualNL P _ _).re
   rw[other_sector,←true_period P _ (north_reflected_bin i)]
   unfold SourceSolve.orient;change (sgn (other (.inl i))*1*poleSign (sel i.val))*
    (sgn (other (.inl i))*_)=_
   rw[mul_one];change sgn (other (.inl i))*poleSign (sel i.val)*(sgn (other (.inl i))*(actualNL P (sel i.val) (realSlot true (frontBin i))).re)=_;linear_combination (poleSign (sel i.val)*(actualNL P (sel i.val) (realSlot true (frontBin i))).re)*(SourceSolve.ss (other (.inl i)))
def sampleWindow(s:Bool)(m:ℕ):Node→ℝ
 | .inl i=>(windowPacket P s (sel i.val) (frontBin i) m).re
 | .inr i=>viewed s (exteriorNL P) (.inr i)
lemma packet_eps (s c:Bool)(d:ℤ){m:ℕ}(lo: -126≤d)(ok:d+125<m)(mh:m≤252)
 (total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 |(windowPacket P s c d m).re-direction s c*(actualNL P c (realSlot s d)).re|≤(ep:ℝ):=by
 have a:=(Complex.abs_re_le_norm _).trans (outward_near P c s d lo ok mh total).le
 cases s <;>cases c <;>simpa only[realSlot,direction,orient,poleSign,Bool.false_eq_true,↓reduceIte,
 Complex.sub_re,one_mul,neg_one_mul,Complex.neg_re] using a
lemma whole_window_error(s:Bool)(r:Fin 116)
 (total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 ‖sampleWindow P s (r.val%58+126)-viewed s (exteriorNL P)‖≤(ep:ℝ):=by
 apply (pi_norm_le_iff_of_nonneg (by norm_num[ep])).2;intro i
 rcases i with i|i
 · simp only[Pi.sub_apply,Real.norm_eq_abs,sampleWindow,viewed_source]
   apply packet_eps P s (sel i.val) _ _ _ _ total <;>(try unfold frontBin) <;>omega
 · change |viewed s (exteriorNL P) (.inr i)-viewed s (exteriorNL P) (.inr i)|≤_
   norm_num[ep]
lemma signed_readout_error(r:Fin 116)(a:FastDual.RawRow)(good:FastDual.Numeric r.val a)(s:Bool)
 (total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 let W:=FastDual.witness a.x a.y a.n a.s
 |rowCL (wr W) (viewed s (exteriorNL P))-rowCL (wr W) (sampleWindow P s (r.val%58+126))|≤
 (wnum[r.val]!:ℝ)/10^12*(ep:ℝ):=by
 dsimp only;rw[←(rowCL _).map_sub,←Real.norm_eq_abs]
 have a1:=(FastDual.verified_row r.val a good).1
 have b:=whole_window_error P s r total;rw[norm_sub_rev] at b
 exact ((rowCL _).le_opNorm _).trans (mul_le_mul a1 b (norm_nonneg _) ((norm_nonneg _).trans a1))
#print axioms signed_readout_error
end AtSite
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
