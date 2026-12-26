import SphericalDesigns.Box954.ExteriorSource
import SphericalDesigns.Box954.PhysicalContinuity
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
open Real Finset Complex Kernel Kernel.Characteristic Kernel.Characteristic.Direct954 SourceSolve
noncomputable section
set_option maxHeartbeats 1100000
variable {T:Type*}[TopologicalSpace T]
/-- Inputs are the ordinary physical chart and actual polygon velocities,
not a continuity assumption about the untruncated output. -/
structure FamilyCharts(P:T→(j:Fin 504)→AtSite j):Prop where
 X:∀j,Continuous (fun x=>(P x j).X)
 Y:∀j,Continuous (fun x=>(P x j).Y)
 s:∀j,Continuous (fun x=>(P x j).s)
 wa:∀j i,Continuous (fun x=>(P x j).a.w i)
 wb:∀j i,Continuous (fun x=>(P x j).b.w i)
 ua:∀j i,Continuous (fun x=>(P x j).a.u i)
 ub:∀j i,Continuous (fun x=>(P x j).b.u i)
lemma cont_delta {N:ℕ}{tt:T→ℝ}(G:(x:T)→Ring N (tt x))(ht:Continuous tt)(i:Fin N)
 (hw:Continuous (fun x=>(G x).w i))(hu:Continuous (fun x=>(G x).u i)):
 Continuous (fun x=>(G x).δ i):=by
 have h:∀x,((SphericalDesigns.Polar.exponential ((G x).p i) ((G x).w i) ((G x).orth i)).val 2)=
    Real.cos ‖(G x).w i‖*Real.cos (tt x)+Real.sinc ‖(G x).w i‖*(-((G x).u i/954)*Real.sin (tt x)):=by
  intro x;change Real.cos _*((G x).p i).val 2+Real.sinc _*((G x).w i 2)=_
  rw[(G x).height,(G x).vertical]
 simp only[Ring.δ,h]
 exact continuous_const.mul ((Real.continuous_arccos.comp (((Real.continuous_cos.comp hw.norm).mul
   (Real.continuous_cos.comp ht)).add ((Real.continuous_sinc.comp hw.norm).mul
   ((hu.div_const 954).neg.mul (Real.continuous_sin.comp ht))))).sub ht)
variable(P:T→(j:Fin 504)→AtSite j)(H:FamilyCharts P)
include H
lemma cont_fullword(n:ℕ)(j:Fin 504):Continuous (fun x=>fullWord (P x) n j):=by
 have hx:=H.X j;have hy:=H.Y j;have hs:=H.s j
 have hz:Continuous (fun x=>siteZ j (P x j).X):=hx.div_const _
 have hv:Continuous (fun x=>siteV j (P x j).X (P x j).Y):=by
   unfold siteV;split_ifs
   · exact ((hz.pow 2).sub continuous_const).div_const _
   · exact hy.div_const _
 have thp:Continuous (fun x=>localPhi j (siteZ j (P x j).X+(P x j).s)):=by
   exact (continuous_const.add (hz.add hs)).div_const _
 have thm:Continuous (fun x=>localPhi j (siteZ j (P x j).X-(P x j).s)):=by
   exact (continuous_const.add (hz.sub hs)).div_const _
 have ca:=fun i=>cont_delta (fun x=>(P x j).a) thp i (H.wa j i) (H.ua j i)
 have cb:=fun i=>cont_delta (fun x=>(P x j).b) thm i (H.wb j i) (H.ub j i)
 have orig:Continuous (fun x=>originLinear n (siteZ j (P x j).X) (siteV j (P x j).X (P x j).Y)):=by
    unfold originLinear;split_ifs <;>fun_prop (disch:=assumption)
 have raw:Continuous (fun x=>rawMoment n (siteZ j (P x j).X) (P x j).s):=
    (((hz.add hs).pow n).add ((hz.sub hs).pow n)).div_const _
 have aa:Continuous (fun x=>motionNumer n (siteZ j (P x j).X+(P x j).s) (P x j).a.δ):=by
  apply continuous_finset_sum;intro i _
  exact (((hz.add hs).add (ca i)).pow n).sub ((hz.add hs).pow n)
 have bb:Continuous (fun x=>motionNumer n (siteZ j (P x j).X-(P x j).s) (P x j).b.δ):=by
  apply continuous_finset_sum;intro i _
  exact (((hz.sub hs).add (cb i)).pow n).sub ((hz.sub hs).pow n)
 have all:Continuous (fun x=>(P x j).base n+(P x j).moved n):=
   (continuous_const.mul (raw.sub orig)).add ((aa.add bb).div_const _)
 unfold fullWord
 apply Complex.continuous_ofReal.comp
 split_ifs
 · exact continuous_const.mul all
 · exact all
lemma cont_wrapped(n:ℕ)(j:ℤ):Continuous (fun x=>wrapped (P x) n j):=by
 unfold wrapped;split_ifs
 · exact cont_fullword P H _ _
 · exact continuous_const
theorem cont_actualNL(total:∀x,(∑j:Fin 504,(P x j).E)≤(85/1000:ℝ)^2)(c:Bool)(j:ℤ):
 Continuous (fun x=>actualNL (P x) c j):=by
 have pr:=Operator.true_parameters 4
 unfold actualNL
 apply Continuous.add
 · apply continuous_finset_sum;intro n _
   apply continuous_tsum (fun k=>continuous_const.mul (cont_wrapped P H _ _))
     ((Operator.absolute (term_decays c n)).mul_right (normCap n:ℝ))
   intro k x;rw[norm_mul];apply mul_le_mul_of_nonneg_left (wrapped_low _ (total x) n _) (norm_nonneg _)
 · apply physical_tail_cont c pr.1.le pr.2.1 pr.2.2.1 _ (fun n k=>cont_wrapped P H n _)
   exact fun n hn k x=>wrapped_high _ (total x) n hn _
#print axioms cont_delta
#print axioms cont_actualNL
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
