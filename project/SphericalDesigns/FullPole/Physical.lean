import SphericalDesigns.FullPole.Tail
import SphericalDesigns.FullPole.Block
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Full
open Real Finset EndpointMatrix Matrix
noncomputable section
set_option maxHeartbeats 400000
set_option maxRecDepth 12000
variable (z:Fin 50) {g:ℕ}
def localA:M I250:=fun i j=>if d i j≤125 then realCoef z (block i) (block j) (-(d i j:ℤ)) else 0
theorem true_eq : nearbyT (Operator.realRatio z) = (1:M I250)-localA z:=by
 have par:=Operator.true_parameters z
 ext i j;simp[nearbyT,localA,Matrix.one_apply,diag,realCoef,actualCoef,physical_scalar _ _ par.1 (by linarith [pi_gt_three,par.2.1])]
def retainedA:M (Ext g):=fun i j=>if near i j then sgn i*sgn j*realCoef z (sector i) (sector j) (primary i j) else 0
lemma real_flip(r c:Bool)(k:ℤ):realCoef z r c (-k-1)=poleSign r*poleSign c*realCoef z r c k:=by
 unfold realCoef actualCoef;have pr:=Operator.true_parameters z
 rw[actual_flip r c pr.1 (by linarith [pi_gt_three,pr.2.1]),physical_scalar r c pr.1 (by linarith [pi_gt_three,pr.2.1])]
 rw[←Complex.ofReal_mul,Complex.ofReal_re,Complex.ofReal_re]
lemma north(i j:I250):retainedA (g:=g) z (.inl i) (.inl j) = localA z i j:=by
 simp only[retainedA,primary,near,phase,site,sgn,sector,one_mul,localA,d,modulus]
 split <;>rename_i h
 · have q:(i.val%125+j.val%125+1:ℕ)≤125:=by omega
   rw[if_pos (by omega),if_pos q];congr 2 <;>push_cast
 · rw[if_neg (by omega)]
lemma south(i j:I250):retainedA (g:=g) z (.inr (.inl i)) (.inr (.inl j))=localA z i j:=by
 unfold retainedA localA;change (if near _ _ then poleSign _ * poleSign _ * realCoef z _ _ _ else 0)=_
 have ph:phase (g:=g) (.inr (.inl i)) (.inr (.inl j))=modulus g+1-(d i j:ℤ):=by simp only[phase,site,d,modulus];omega
 have dh: d i j≤249:=by unfold d;omega
 have mh : 499 ≤ modulus g:=by unfold modulus;omega
 have no:¬ phase (g:=g) (.inr (.inl i)) (.inr (.inl j)) ≤ 125:=by rw[ph];omega
 have nn : near (g:=g) (.inr (.inl i)) (.inr (.inl j)) ↔ d i j≤125:=by
  unfold near;rw[ph];omega
 by_cases h:d i j≤125
 · rw[if_pos (nn.mpr h),if_pos h,primary,if_neg no,ph]
   have k:modulus g-(modulus g+1-(d i j:ℤ))= -(-(d i j:ℤ))-1:=by ring
   rw[k,real_flip]
   cases u:block i <;> cases v:block j <;> simp[sector,poleSign,u,v]
 · rw[if_neg (fun q=>h (nn.mp q)),if_neg h]
lemma all_retained : retainedA (g:=g) z = liftM (localA z) 0:=by
 ext i j;rcases i with i|i|i <;> rcases j with j|j|j
 · exact north z i j
 rotate_left 3
 · exact south z i j
 all_goals change (if near _ _ then _ else 0)=0;rw[if_neg];unfold near phase;simp only[site,modulus];omega
def genuinePart(i j:Ext g)(k:ℤ):ℝ:=if hits i j k then sgn i*sgn j*realCoef z (sector i) (sector j) k else 0
/-- The literal periodization of all Fourier shifts, in north/south local gauge. -/
def physicalA : M (Ext g) := fun i j=> ∑'k:ℤ,genuinePart z i j k
theorem genuine_split(i j:Ext g):physicalA z i j=retainedA z i j+forgotten z i j:=by
 classical
 let f:=fun k:ℤ=>if k∈retained 125 then genuinePart z i j k else 0
 have dz(k:ℤ):genuinePart z i j k=f k+part z i j k:=by
  by_cases m:k∈retained 125 <;> by_cases h:hits i j k <;> simp [f,part,cut,genuinePart,m,h]
 have h:HasSum f (retainedA z i j):=by
  by_cases n:near i j
  · apply (hasSum_ite_eq (primary i j) (retainedA z i j)).congr_fun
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
 have sg:Summable (part z i j):=Summable.of_norm (summ_part z i j)
 exact ((h.add sg.hasSum).congr_fun (fun k=>dz k)).tsum_eq
theorem true_periodic : (1:M (Ext g))-physicalA z=liftM (nearbyT (Operator.realRatio z)) 1-forgotten z:=by
 rw[show physicalA (g:=g) z=retainedA z+forgotten z by ext i j;exact genuine_split z i j,all_retained,true_eq,←lift_one]
 have h:=lift_sub (1:M I250) (localA z) (1:M (Bool × Fin g)) 0
 rw[sub_zero] at h;rw[←h];abel
#print axioms true_periodic
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Full
