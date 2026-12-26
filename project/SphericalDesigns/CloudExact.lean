import SphericalDesigns.TrueCloud
open scoped RealInnerProductSpace BigOperators
namespace SphericalDesigns.Polar
noncomputable section

def scaledRows (t:ℕ) (p:Sphere2):FullRows t:=
  WithLp.toLp 2 fun i=>rval (i.1.val+1) p i.2/scaleEig (i.1.val+1)
lemma curveRows_eq (t:ℕ) (F:Frame) (x u s:ℝ):
    curveRows F t x u s=scaledRows t (F.circle (scaleL t u*s+x)):=rfl

lemma test_eq_fm (m k:ℕ) (p:Sphere2): modeFun true m k p = fm (pointDir p) (m+k) m true :=by
  rw[mode_xy,rawWave_complex]
  rfl

lemma complexRead (t:ℕ) (d:Fin t) (m:Fin (d.val+1)) (p:Sphere2):
   let l:=d.val+1
   let k:=l-(m.val+1)
   (scaledRows t p ⟨d,.inr ⟨m,false⟩⟩:ℂ)+
     Complex.I*(scaledRows t p ⟨d,.inr ⟨m,true⟩⟩:ℂ)=measuredMode (m.val+1) k p :=by
  let l:=d.val+1
  let k:=l-(m.val+1)
  have v:m.val+1+k=l:=by dsimp[k,l];omega
  have vR:(m.val:ℝ)+1+k=(l:ℝ):=by exact_mod_cast v
  simp only[scaledRows,rval,WithLp.ofLp_toLp,PiLp.toLp_apply,ite_true,Bool.false_eq_true,ite_false]
  change (↑(Real.sqrt 2 * waveNorm (m.val+1) k * (fm (pointDir p) l (m.val+1) true).re /
     scaleEig l):ℂ)+Complex.I*(↑(Real.sqrt 2 * waveNorm (m.val+1) k *
     (fm (pointDir p) l (m.val+1) true).im/scaleEig l):ℂ)=measuredMode (m.val+1) k p
  rw[measuredMode,test_eq_fm,v]
  have hfm:((fm (pointDir p) l (m.val+1) true).re:ℂ)+
     Complex.I*((fm (pointDir p) l (m.val+1) true).im:ℂ)=fm (pointDir p) l (m.val+1) true :=by
    rw[mul_comm,Complex.re_add_im]
  unfold modeScale scaleEig
  simp only[Nat.succ_ne_zero,ite_false,Nat.cast_add,Nat.cast_one,vR]
  push_cast
  linear_combination (((Real.sqrt 2:ℝ):ℂ)*(waveNorm (m.val+1) k:ℂ)/
      (Real.sqrt ((l:ℝ)*(l+1)):ℂ))*hfm

theorem exact_of_lat_and_motion {t n:ℕ} (hn:0<n) (p:Fin n→Sphere2)
    (lat:∀k,0<k→k≤t→harmonicResidual p 0 k=0)
    (motion:projectOsc t (∑ i,scaledRows t (p i))=0) : ExactTo t p :=by
  apply exact_of_harmonicResidual hn
  intro m k hlow ht
  cases m with
  | zero=>exact lat k (by omega) (by omega)
  | succ m=>
    let j:Fin t:=⟨m+k,by omega⟩
    let q:Fin (j.val+1):=⟨m,by dsimp[j];omega⟩
    have val (b:Bool):
      (∑ i, scaledRows t (p i) ⟨j,.inr ⟨q,b⟩⟩)=0:=by
      have h:=congrArg (fun v:FullRows t=>v ⟨j,.inr ⟨q,b⟩⟩) motion
      change (EuclideanSpace.projₗ (𝕜:=ℝ) (ι:=FullIdx t) ⟨j,Sum.inr (q,b)⟩) (∑ i,scaledRows t (p i))=0 at h
      rw[map_sum] at h
      exact h
    have xy (i:Fin n):measuredMode (m+1) k (p i)=
       (scaledRows t (p i) ⟨j,.inr ⟨q,false⟩⟩:ℂ)+
       Complex.I*(scaledRows t (p i) ⟨j,.inr ⟨q,true⟩⟩:ℂ):=by
      have e:=complexRead t j q (p i)
      change _=measuredMode (m+1) ((m+k+1)-(m+1)) (p i) at e
      simpa only [show (m+k+1)-(m+1)=k by omega] using e.symm
    unfold harmonicResidual
    simp_rw[xy]
    rw[Finset.sum_add_distrib,←Finset.mul_sum,←Complex.ofReal_sum,←Complex.ofReal_sum,val true,val false]
    simp
end
end SphericalDesigns.Polar
