import SphericalDesigns.WindCells.Tile
namespace SphericalDesigns.Mask.Sample
open Finset SphericalDesigns.GramCertificate
noncomputable section
abbrev Vec:=Fin 4→ℝ
abbrev Mat:=Fin 4→Fin 4→ℝ
def row(v x:Vec):ℝ:=∑i,v i*x i
def outer(v:Vec)(i j:Fin 4):ℝ:=v i*v j
lemma rankOneForm(v x:Vec):form (outer v) x=(row v x)^2:=by
 unfold form outer row;rw[pow_two,sum_mul];apply sum_congr rfl;intro i _
 rw[mul_sum];apply sum_congr rfl;intro j _;ring
lemma sumForm(A B:Mat)(x:Vec):form (fun i j=>A i j+B i j) x=form A x+form B x:=by
 unfold form;simp only[add_mul,sum_add_distrib]
lemma scaleForm(A:Mat)(c:ℝ)(x:Vec):form (fun i j=>c*A i j) x=c*form A x:=by
 unfold form;simp only[mul_assoc,mul_sum]
def PE(x:ℝ)(A:Bool→Vec)(ch:Bool)(u:Vec):ℝ:=
 x*((betaN ch:ℝ)/1000*(row (A false) u)^2+(etaN ch:ℝ)/1000*(row (A true) u)^2)
lemma partialForm(x:ℝ)(A:Bool→Vec)(ch:Bool)(v:Vec):form (partialReal x A ch) v=PE x A ch v:=by
 have eq:partialReal x A ch=fun i j=>x*(((betaN ch:ℝ)/1000)*outer (A false) i j+((etaN ch:ℝ)/1000)*outer (A true) i j):=by
  funext i j;unfold partialReal outer;ring
 rw[eq,scaleForm,sumForm,scaleForm,scaleForm,rankOneForm,rankOneForm];rfl
def SE(f g:Nat→ℝ)(v:Vec):ℝ:=(f 2)^2/50*((v 0+v 2)^2+(v 1+v 3)^2)+
 (g 2)^2/50*((v 0-v 2)^2+(v 1-v 3)^2)
lemma scalarForm(f g:Nat→ℝ)(v:Vec):form (scalarReal f g) v=SE f g v:=by
 unfold form SE scalarReal
 simp only[Fin.sum_univ_four]
 norm_num [Fin.ext_iff] <;>ring
theorem true_sample_energy (x a b p q:ℝ)(f g:Nat→ℝ)(v:Vec):
 form (Mreal x a b p q f g) v=
 fourReal (fun j k=>PE x (LR f g x a b p q j k) k v)+SE f g v:=by
 unfold Mreal fourReal
 rw[sumForm,sumForm,sumForm,sumForm,scalarForm]
 simp only[partialForm]
theorem available_energy(c:Bool)(v:Vec):form (fun i j=>if i=j then boundR c i else 0) v=∑i,boundR c i*(v i)^2:=by
 unfold form
 simp only[ite_mul,zero_mul,sum_ite_eq,sum_ite_eq',mem_univ,ite_true,mul_assoc,pow_two]
#print axioms true_sample_energy
end
end SphericalDesigns.Mask.Sample
