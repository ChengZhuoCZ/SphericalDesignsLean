import SphericalDesigns.WindCells.Signal
namespace SphericalDesigns.Mask.Sample
open Real Finset
noncomputable section
/-- Coherent choices of four amplitudes at the two sites: no independently
chosen average/difference surrogate. -/
def pack2 {α:Type*}[Field α](v h u k:α)(i:Fin 4):α:=match i.val with
 | 0=>(v+u)/2 | 1=>(h+k)/2 | 2=>(v-u)/2 | _=>(h-k)/2
def component (f:Nat→ℝ)(x a p:ℝ)(j ch:Bool)(v h:ℝ):ℝ:=
 Vtrue f x a p j ch false*v+Vtrue f x a p j ch true*h
def averagePair (swap:Bool)(p q:ℝ):ℝ:=if swap then (p-q)/2 else (p+q)/2
theorem coherent_row(f g:Nat→ℝ)(x a b p q:ℝ)(j ch swap:Bool)(v h u k:ℝ):
 row (LR f g x a b p q j ch swap) (pack2 v h u k)=
 averagePair swap (component f x a p j ch v h) (component g x b q j ch u k):=by
 cases swap <;> simp only[row,Fin.sum_univ_four,LR,component,averagePair,pack2] <;>
 norm_num [Fin.ext_iff,show ((0:ℕ)==1)=false by decide] <;>ring
lemma coherent_scalar(f g:Nat→ℝ)(v h u k:ℝ):
 SE f g (pack2 v h u k)=(f 2)^2/50*(v^2+h^2)+(g 2)^2/50*(u^2+k^2):=by
 simp only[SE,pack2];norm_num <;>ring
def channelPair(x:ℝ)(ch:Bool)(p q:ℝ):ℝ:=
 x*((betaN ch:ℝ)/1000*((p+q)/2)^2+(etaN ch:ℝ)/1000*((p-q)/2)^2)
def trueEnergy(x a b p q v h u k:ℝ)(f g:Nat→ℝ):ℝ:=
 fourReal (fun j ch=>channelPair x ch (component f x a p j ch v h) (component g x b q j ch u k))+
 (f 2)^2/50*(v^2+h^2)+(g 2)^2/50*(u^2+k^2)
lemma coherent (x a b p q v h u k:ℝ)(f g:Nat→ℝ):
 GramCertificate.form (Mreal x a b p q f g) (pack2 v h u k)=trueEnergy x a b p q v h u k f g:=by
 rw[true_sample_energy,coherent_scalar]
 simp only[trueEnergy,PE,channelPair,coherent_row,averagePair,ite_false,ite_true,Bool.false_eq_true]
 ring
#print axioms coherent
end
end SphericalDesigns.Mask.Sample
