import SphericalDesigns.SourceSolve954.FullBaseline
import SphericalDesigns.Mass954.SolWords
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Finset Real SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
open Kernel.Characteristic SourceSolve Full EndpointMatrix
noncomputable section
set_option maxHeartbeats 1300000
set_option maxRecDepth 65536
def paired(v w:I250→ℝ)(mid:Bool×Fin (middle (4:Fin 50))→ℝ):Node→ℝ
| .inl i=>v i
| .inr (.inl i)=>w i
| .inr (.inr i)=>mid i
lemma paired_reference(v w:I250→ℝ)(m:Bool×Fin (middle (4:Fin 50))→ℝ):
 reference 4 (paired v w m)=paired (op Tm v) (op Tm w) m:=by
 funext i;rw[reference,op_eval]
 rcases i with i|i|i
 all_goals simp[paired,Full.liftM,Matrix.fromBlocks,Fintype.sum_sum_type,op_eval,Matrix.one_apply]
lemma paired_norm {v w:I250→ℝ}{m:Bool×Fin (middle (4:Fin 50))→ℝ}{B:ℝ}
 (hp:0≤B)(a:‖v‖≤B)(b:‖w‖≤B)(c:∀j,|m j|≤B):‖paired v w m‖≤B:=by
 apply (pi_norm_le_iff_of_nonneg hp).mpr;intro i;rcases i with i|i|i
 · exact (norm_le_pi_norm v i).trans a
 · exact (norm_le_pi_norm w i).trans b
 · exact c i
def midval(j:Bool×Fin (middle (4:Fin 50))):ℝ:=(inWord j.1 (-(125+(j.2.val:ℤ))-1):ℝ)/10^12
def proposal :=paired (sol VN) (sol VS) midval
def exactrhs :=paired (rhs (bwords false)) (rhs (bwords true)) midval
theorem paired_residual(e:ℝ)(hp:0≤e)
 (n:‖op Tm (sol VN)-rhs (bwords false)‖≤e)
 (s:‖op Tm (sol VS)-rhs (bwords true)‖≤e):‖reference 4 proposal-exactrhs‖≤e:=by
 unfold proposal exactrhs;rw[paired_reference]
 have eq:paired (op Tm (sol VN)) (op Tm (sol VS)) midval -
     paired (rhs (bwords false)) (rhs (bwords true)) midval =
     paired (op Tm (sol VN)-rhs (bwords false)) (op Tm (sol VS)-rhs (bwords true)) 0:=by
  ext i;rcases i with i|i|i <;>simp[paired]
 rw[eq];apply paired_norm hp n s;simpa using fun (_:Bool×Fin (middle (4:Fin 50)))=>hp
lemma word_at(s:Bool)(i:I250):(bwords s)[i.val]! = bword s i.val:=by simp[bwords,i.isLt]
lemma input_mod(c:Bool)(r s:ℤ)(h:1009∣r-s):inWord c r=inWord c s:=by
 have q:r≡s [ZMOD 1009]:=Int.modEq_iff_dvd.mpr (by simpa using (dvd_neg.mpr h : (1009:ℤ)∣ -(r-s)))
 unfold inWord;rw[show r%1009=s%1009 from q]
lemma word_source(i:Node):exactrhs i=sgn i*(inWord (sector i) (negbin i):ℝ)/10^12:=by
 rw[input_mod (sector i) (negbin i) (-(site i:ℤ)-1) (negbin_congr i)]
 rcases i with i|i|i
 · change (rhs (bwords false)) i=_
   unfold rhs;rw[word_at];simp only[bword,Bool.false_eq_true,if_false,one_mul,sgn,sector,site,block]
   push_cast;ring
 · change (rhs (bwords true)) i=_
   unfold rhs;rw[word_at];simp only[bword,if_true,sgn,sector,site,block,g_id]
   change _=poleSign (decide (i.val<125))*(inWord (decide (i.val<125)) (-((255+249-i.val%125:ℕ):ℤ)-1):ℝ)/10^12
   cases h:decide (i.val<125) <;> simp[southWord,poleSign] <;> ring
 · simp [exactrhs,paired,midval,sgn,sector,site]
#print axioms word_source
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
