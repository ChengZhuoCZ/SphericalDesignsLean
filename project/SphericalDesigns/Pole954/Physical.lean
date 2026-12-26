import SphericalDesigns.Pole954.Tail
import SphericalDesigns.Pole954.Block
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Pole
open Real Finset EndpointMatrix Matrix
noncomputable section
set_option maxHeartbeats 400000
set_option maxRecDepth 12000
def localA:M I250:=fun i j=>if d i j≤125 then cm (block i) (block j) (-(d i j:ℤ)) else 0
theorem true_eq : Ttrue = (1:M I250)-localA:=by
 ext i j;simp[Ttrue,localA,Matrix.one_apply,diag]
def retainedA:M Ext:=fun i j=>if near i j then sgn i*sgn j*cm (sector i) (sector j) (primary i j) else 0
lemma cm_flip(r c:Bool)(k:ℤ):cm r c (-k-1)=poleSign r*poleSign c*cm r c k:=by
 unfold cm;have z:=Operator.true_parameters (4:Fin 50)
 rw[actual_flip r c z.1 (by linarith [pi_gt_three,z.2.1]),physical_scalar r c z.1 (by linarith [pi_gt_three,z.2.1])]
 rw[←Complex.ofReal_mul,Complex.ofReal_re,Complex.ofReal_re]
lemma north(i j:I250):retainedA (.inl i) (.inl j) = localA i j:=by
 simp only[retainedA,primary,near,phase,site,sgn,sector,one_mul,localA,d]
 split <;>rename_i h
 · have q:(i.val%125+j.val%125+1:ℕ)≤125:=by omega
   rw[if_pos (by omega),if_pos q];congr 2 <;>push_cast
 · rw[if_neg (by omega)]
lemma south(i j:I250):retainedA (.inr (.inl i)) (.inr (.inl j))=localA i j:=by
 unfold retainedA localA;change (if near _ _ then poleSign _ * poleSign _ * cm _ _ _ else 0)=_
 have ph:phase (.inr (.inl i)) (.inr (.inl j))=1010-(d i j:ℤ):=by simp only[phase,site,d];omega
 by_cases h:d i j≤125
 · rw[if_pos (show near _ _ from Or.inr (ph ▸ by omega)),if_pos h]
   rw[primary,if_neg (ph ▸ by omega),ph]
   change poleSign _ * poleSign _ * cm (block i) (block j) (1009-(1010-(d i j:ℤ)))=_
   have k:1009-(1010-(d i j:ℤ))= -(-(d i j:ℤ))-1:=by ring
   rw[k,cm_flip]
   cases u:block i <;> cases v:block j <;> simp[poleSign]
 · rw[if_neg (show ¬near _ _ from by unfold near;rw[ph];unfold d at *;omega),if_neg h]
lemma all_retained : retainedA = liftM localA 0:=by
 ext i j;rcases i with i|i|i <;> rcases j with j|j|j
 · exact north i j
 rotate_left 3
 · exact south i j
 all_goals change (if near _ _ then _ else 0)=0;rw[if_neg];unfold near phase;simp only[site];omega
def genuinePart(i j:Ext)(k:ℤ):ℝ:=if hits i j k then sgn i*sgn j*cm (sector i) (sector j) k else 0
/-- The literal periodization of all Fourier shifts, in north/south local gauge. -/
def physicalA : M Ext := fun i j=> ∑'k:ℤ,genuinePart i j k
theorem genuine_split(i j:Ext):physicalA i j=retainedA i j+forgotten i j:=by
 classical
 let f:=fun k:ℤ=>if k∈retained 125 then genuinePart i j k else 0
 have z(k:ℤ):genuinePart i j k=f k+part i j k:=by
  by_cases m:k∈retained 125 <;> by_cases h:hits i j k <;> simp [f,part,cut,genuinePart,m,h]
 have h:HasSum f (retainedA i j):=by
  by_cases n:near i j
  · apply (hasSum_ite_eq (primary i j) (retainedA i j)).congr_fun
    intro k
    by_cases a:k∈retained 125
    · simp only[f,if_pos a,genuinePart,classify i j k a,n,true_and,retainedA,if_true]
      by_cases b:k=primary i j
      · subst k;simp
      · simp [b,Ne.symm b]
    · have ne:k≠primary i j:=fun h=>a (h ▸ principal i j n)
      simp[f,a,ne,Ne.symm ne]
  · rw[retainedA,if_neg n];apply hasSum_zero.congr_fun;intro k
    by_cases a:k∈retained 125
    · simp[f,a,genuinePart,classify i j k a,n]
    · simp[f,a]
 have g:Summable (part i j):=Summable.of_norm (summ_part i j)
 exact ((h.add g.hasSum).congr_fun (fun k=>z k)).tsum_eq
theorem true_periodic : (1:M Ext)-physicalA=liftM Ttrue 1-forgotten:=by
 rw[show physicalA=retainedA+forgotten by ext i j;exact genuine_split i j,all_retained,true_eq,←lift_one]
 have h:=lift_sub (1:M I250) localA (1:M (Fin 510)) 0
 rw[sub_zero] at h;rw[←h];abel
#print axioms true_periodic
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Pole
