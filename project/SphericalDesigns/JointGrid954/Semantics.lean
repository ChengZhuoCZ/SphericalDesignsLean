import SphericalDesigns.JointGrid954.Input
import SphericalDesigns.Mass954.JointSources
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid
open SphereCert.Support Kernel.Characteristic
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 2000000
def zbox(I:BoxI):ZBox:=⟨I.1,I.2⟩
lemma cell_den(I:BoxI)(d:ℤ):zbox (cell I d)=divPos (zbox I) d:=rfl
lemma plus_den(I J:BoxI):zbox (plusI I J)=Joint.plus (zbox I) (zbox J):=rfl
lemma prod_den(I J:BoxI):zbox (prodI I J)=mulOut Joint.Q (zbox I) (zbox J):=rfl
lemma pow_den(I:BoxI)(k:ℕ):zbox (powI I k)=Joint.powR (zbox I) k:=by
 induction k with
 |zero=>rfl
 |succ k ih=>rw[powI,prod_den,ih,Joint.powR]
def encode(p:Term):TmI:=(p.1.num,p.1.den,p.2.1,p.2.2)
lemma term_source(k:Fin 15):ts (k.val+1)=(terms (k.val+1)).map encode:=by revert k;decide +kernel
lemma mono_den(I J:BoxI)(p:Term):zbox (monoI I J (encode p))=Joint.mon (zbox I) (zbox J) p:=by
 unfold monoI Joint.mon;rw[prod_den,prod_den,pow_den,pow_den];rfl
def raw(r:Row):Transition.Geom.Raw:=⟨r.xl,r.xu,r.yl,r.yu⟩
lemma source_den(r:Row)(k:Fin 15):
 zbox (fromRow r (k.val+1))=Joint.sourceCell (raw r) r.mass r.dist (k.val+1):=by
 let I:=cell (rawI r.xl r.xu) r.mass
 let J:=if r.dist=0 then cell (plusI (powI I 2) (coeff (-1) 4)) 2 else cell (rawI r.yl r.yu) r.mass
 have hI:zbox I=Joint.zcell (raw r) r.mass:=rfl
 have hJ:zbox J=Joint.vcell (raw r) r.mass r.dist:=by
  unfold J Joint.vcell
  split <;> rename_i h
  · rw[cell_den,plus_den,pow_den,hI];congr 2 <;> decide +kernel
  · rfl
 have h(p:List Term):zbox ((p.map encode).foldr (fun t a=>plusI (monoI I J t) a) (0,0))=Joint.poly (zbox I) (zbox J) p:=by
  induction p with
  |nil=>rfl
  |cons a p ih=>simp only[List.map_cons,List.foldr_cons,Joint.poly] at ih ⊢;rw[plus_den,mono_den,ih]
 have eq:=h (terms (k.val+1));rw[←term_source,hI,hJ] at eq
 change Joint.times r.mass (zbox ((ts (k.val+1)).foldr (fun t a=>plusI (monoI I J t) a) (0,0)))=_
 rw[eq];rfl
def segment(v:Three)(k:Fin 15):ZBox:=⟨unword v.1 k.val,unword v.2.1 k.val⟩
theorem actual_source(r:Row)(v:Three)(k:Fin 15){X Y s:ℝ}(hp:0<r.mass)(h:certified r v k=true)
 (box:(raw r).represented X Y)(n0:3≤k.val+1)
 (ex:s^2=1/4+2*(if r.dist=0 then ((X/r.mass)^2-1/4)/2 else Y/r.mass)-(X/r.mass)^2):
 (segment v k).Holds e (r.mass*(rawMoment (k.val+1) (X/r.mass) s-originLinear (k.val+1) (X/r.mass)
 (if r.dist=0 then ((X/r.mass)^2-1/4)/2 else Y/r.mass))):=by
 have ok:=Joint.source_sound (raw r) hp box n0 (by omega) ex
 rw[←source_den r k] at ok
 simp only[certified,decide_eq_true_eq] at h
 rcases h with ⟨lo,hi⟩
 have l:(unword v.1 k.val:ℝ)*q≤((fromRow r (k.val+1)).1:ℝ)*e:=by exact_mod_cast lo
 have u:((fromRow r (k.val+1)).2:ℝ)*e≤(unword v.2.1 k.val:ℝ)*q:=by exact_mod_cast hi
 rcases ok with ⟨a,b⟩;change (_:ℝ) ≤ _ ∧ _≤_ 
 unfold q e Joint.Q at *;norm_num only[Int.cast_pow,Int.cast_ofNat,Nat.cast_pow,Nat.cast_ofNat] at *
 simp only [zbox,segment] at a b ⊢
 constructor <;> linarith only[a,b,l,u]
theorem low_zero (k:Fin 15)(h:k.val<2)(z v s:ℝ)(shape:s^2=1/4+2*v-z^2):
 rawMoment (k.val+1) z s-originLinear (k.val+1) z v=0:=by
 rcases (show k.val=0 ∨ k.val=1 by omega) with a|a
 · rw[a];norm_num [rawMoment,originLinear] <;> ring
 · rw[a];norm_num [rawMoment,originLinear];nlinarith only[shape]

/-- Includes the two canceled linear orders as well as the thirteen true
nonlinear polynomials. It is not valid to set the *motion* in these orders to zero. -/
theorem actual_all(r:Row)(v:Three)(k:Fin 15){X Y s:ℝ}(hp:0<r.mass)(h:certified r v k=true)
 (box:(raw r).represented X Y)
 (ex:s^2=1/4+2*(if r.dist=0 then ((X/r.mass)^2-1/4)/2 else Y/r.mass)-(X/r.mass)^2):
 (segment v k).Holds e (r.mass*(rawMoment (k.val+1) (X/r.mass) s-originLinear (k.val+1) (X/r.mass)
 (if r.dist=0 then ((X/r.mass)^2-1/4)/2 else Y/r.mass))):=by
 by_cases h3:3≤k.val+1
 · exact actual_source r v k hp h box h3 ex
 · have a:k.val<2:=by omega
   rw[low_zero k a _ _ s ex,mul_zero]
   have no:fromRow r (k.val+1)=(0,0):=by
    rcases (show k.val=0∨k.val=1 by omega) with f|f <;>simp[f,fromRow,ts]
   simp only[certified,decide_eq_true_eq,no,mul_zero,zero_mul] at h
   have qp:0<q:=by decide
   have lo:unword v.1 k.val≤0:=by nlinarith only[h.1,qp]
   have hi:0≤unword v.2.1 k.val:=by nlinarith only[h.2,qp]
   change (unword v.1 k.val:ℝ)≤(e:ℝ)*0 ∧ (e:ℝ)*0≤(unword v.2.1 k.val:ℝ)
   rw[mul_zero];exact ⟨by exact_mod_cast lo,by exact_mod_cast hi⟩
#print axioms actual_all
#print axioms actual_source
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid
