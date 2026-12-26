import SphericalDesigns.Pole954.Sym
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Full
open Real Finset
noncomputable section
set_option maxHeartbeats 350000
abbrev Ext(g:ℕ):=I250 ⊕ (I250 ⊕ (Bool × Fin g))
def modulus(g:ℕ):ℤ:=2*(g:ℤ)+499
def site{g:ℕ}:Ext g→ℕ
 | .inl i=>i.val%125
 | .inr (.inl i)=>g+249-i.val%125
 | .inr (.inr i)=>125+i.2.val
def sector{g:ℕ}:Ext g→Bool
 | .inl i|.inr (.inl i)=>block i
 | .inr (.inr i)=>i.1
def sgn{g:ℕ}:Ext g→ℝ
 | .inr (.inl i)=>poleSign (block i)
 | _=>1
lemma abs_sgn{g:ℕ}(i:Ext g):|sgn i|=1:=by rcases i with i|i|i <;> simp [sgn,poleSign,apply_ite]
lemma site_lt{g:ℕ}(i:Ext g):site i<g+250:=by rcases i with i|i|i <;> simp only[site] <;> omega
lemma distinct_coords{g:ℕ}(i j:Ext g)(a:sector i=sector j)(b:site i=site j):i=j:=by
 rcases i with i|i|⟨u,i⟩ <;> rcases j with j|j|⟨v,j⟩ <;> simp only[sector,site,block,decide_eq_decide] at a b
 all_goals first | omega | (congr 2;apply Fin.ext;omega) | (subst v;congr 3;apply Fin.ext;omega)
def given{g:ℕ}(c:Bool)(p:Fin (g+250)):Ext g:=
 if h:p.val<125 then .inl ⟨p.val+(if c then 0 else 125),by split <;>omega⟩
 else if z:g+125≤p.val then .inr (.inl ⟨g+249-p.val+(if c then 0 else 125),by split <;>omega⟩)
 else .inr (.inr (c,⟨p.val-125,by omega⟩))
theorem given_inverse{g:ℕ}(c:Bool)(p:Fin (g+250)):sector (given c p)=c ∧ site (given c p)=p.val:=by
 by_cases h:p.val<125
 · cases c <;> simp [given,h,site,sector,block] <;> omega
 · by_cases z:g+125≤p.val
   · cases c <;> simp [given,h,z,site,sector,block] <;> omega
   · simp [given,h,z,site,sector];omega
def hits{g:ℕ}(i j:Ext g)(k:ℤ):Prop:=modulus g ∣ k+site i+site j+1
instance{g:ℕ}(i j:Ext g)(k:ℤ):Decidable (hits i j k):=inferInstanceAs (Decidable (modulus g ∣ _))
lemma small_dvd{p z:ℤ}(pz:p ∣ z)(lo: -p<z)(hi:z<p):z=0:=by
 rcases le_or_gt 0 z with b|b
 · exact Int.eq_zero_of_dvd_of_nonneg_of_lt b hi pz
 · have e:=Int.eq_zero_of_dvd_of_nonneg_of_lt (show 0≤-z by omega) (show -z<p by omega) (dvd_neg.mpr pz);omega
lemma small_mod{p z:ℤ}(lo: -p<z)(hi:z<2*p):p ∣ z ↔ z=0 ∨ z=p:=by
 constructor
 · intro d;by_cases h:z<p
   · exact Or.inl (small_dvd d lo h)
   · exact Or.inr (by have zz:=small_dvd (dvd_sub d (dvd_refl p)) (by omega) (by omega);omega)
 · rintro (rfl|rfl) <;> simp
theorem hits_unique{g:ℕ}(i j h:Ext g)(k:ℤ)(eq:sector j=sector h)(a:hits i j k)(b:hits i h k):j=h:=by
 apply distinct_coords _ _ eq;have _:=site_lt j;have _:=site_lt h
 have dv:=dvd_sub a b
 have E:k+site i+site j+1-(k+site i+site h+1)=(site j:ℤ)-site h:=by ring
 rw[E] at dv
 have zz:=small_dvd dv (by unfold modulus;omega) (by unfold modulus;omega)
 omega
def phase{g:ℕ}(i j:Ext g):ℤ:=site i+site j+1
def primary{g:ℕ}(i j:Ext g):ℤ:=if phase i j ≤ 125 then -phase i j else modulus g-phase i j
def near{g:ℕ}(i j:Ext g):Prop:=phase i j≤125 ∨ modulus g-124≤phase i j
instance{g:ℕ}(i j:Ext g):Decidable (near i j):=inferInstanceAs (Decidable (_ ∨ _))
theorem classify{g:ℕ}(i j:Ext g)(k:ℤ)(h:k∈retained 125): hits i j k ↔ near i j ∧ primary i j=k:=by
 obtain ⟨lo,hi⟩:=mem_Ico.mp h;change -125≤k at lo;change k<125 at hi
 have _:=site_lt i;have _:=site_lt j
 unfold hits;rw[small_mod (by unfold modulus;omega) (by unfold modulus;omega)]
 unfold near primary phase modulus;split <;>omega
theorem principal{g:ℕ}(i j:Ext g)(h:near i j):primary i j∈retained 125:=by
 have _:=site_lt i;have _:=site_lt j
 unfold near phase modulus at h;apply mem_Ico.mpr;change -125≤_ ∧ _<125
 unfold primary phase modulus;split <;>omega
def middle(i:Fin 50):ℕ:=(Transition.Mass.frequency (Transition.Mass.period i))/2+1-250
theorem actual_modulus:∀i:Fin 50,modulus (middle i)=(Transition.Mass.frequency (Transition.Mass.period i):ℤ):=by decide +kernel
#print axioms classify
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Full
