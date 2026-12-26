import SphericalDesigns.Pole954.Sym
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Pole
open Real Finset
noncomputable section
set_option maxRecDepth 12000
set_option maxHeartbeats 1200000
abbrev Ext:=I250 ⊕ (I250 ⊕ Fin 510)
def site:Ext→ℕ
 | .inl i=>i.val%125
 | .inr (.inl i)=>504-i.val%125
 | .inr (.inr i)=>125+i.val%255
def sector:Ext→Bool
 | .inl i|.inr (.inl i)=>block i
 | .inr (.inr i)=>decide (i.val<255)
def sgn:Ext→ℝ
 | .inr (.inl i)=>poleSign (block i)
 | _=>1
lemma abs_sgn(i:Ext):|sgn i|=1:=by rcases i with i|i|i <;> simp [sgn,poleSign,apply_ite]
lemma site_lt(i:Ext):site i<505:=by rcases i with i|i|i <;> simp only[site] <;> omega
lemma distinct_coords(i j:Ext)(a:sector i=sector j)(b:site i=site j):i=j:=by
 rcases i with i|i|i <;> rcases j with j|j|j <;> simp only[sector,site,block,decide_eq_decide] at a b <;> 
   (first | (congr 2; apply Fin.ext;omega) | omega)
def given(c:Bool)(p:Fin 505):Ext:=
 if h:p.val<125 then .inl ⟨p.val+(if c then 0 else 125),by split <;>omega⟩
 else if g:380≤p.val then .inr (.inl ⟨504-p.val+(if c then 0 else 125),by split <;>omega⟩)
 else .inr (.inr ⟨p.val-125+(if c then 0 else 255),by split <;>omega⟩)
theorem given_inverse(c:Bool)(p:Fin 505):sector (given c p)=c ∧ site (given c p)=p.val:=by
 have h:∀(b:Bool)(j:Fin 505),sector (given b j)=b ∧ site (given b j)=j.val:=by decide +kernel
 exact h c p
/-- A residue on the true 1009-cycle: Fourier frequency k sends original exterior
column p to the exterior label l precisely when k = -l-p-1 (mod 1009). -/
def hits(i j:Ext)(k:ℤ):Prop:=(k+site i+site j+1)%1009=0
instance(i j:Ext)(k:ℤ):Decidable (hits i j k):=inferInstanceAs (Decidable ((_ : ℤ)%1009=0))
theorem hits_unique(i j h:Ext)(k:ℤ)(eq:sector j=sector h)(a:hits i j k)(b:hits i h k):j=h:=by
 apply distinct_coords _ _ eq; have _:=site_lt j;have _:=site_lt h
 unfold hits at a b;omega
def phase(i j:Ext):ℤ:=site i+site j+1
def primary(i j:Ext):ℤ:=if phase i j ≤ 125 then -phase i j else 1009-phase i j
def near(i j:Ext):Prop:=phase i j≤125 ∨ 885≤phase i j
instance(i j:Ext):Decidable (near i j):=inferInstanceAs (Decidable (_ ∨ _))
theorem classify(i j:Ext)(k:ℤ)(h:k∈retained 125): hits i j k ↔ near i j ∧ primary i j=k:=by
 obtain ⟨lo,hi⟩:=mem_Ico.mp h;change -125≤k at lo;change k<125 at hi
 have _:=site_lt i;have _:=site_lt j
 unfold hits near primary phase;split <;> omega
theorem principal(i j:Ext)(h:near i j):primary i j∈retained 125:=by
 have _:=site_lt i;have _:=site_lt j
 unfold near phase at h;apply mem_Ico.mpr;change -125≤_ ∧ _<125
 unfold primary phase;split <;> omega
#print axioms classify
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Pole
