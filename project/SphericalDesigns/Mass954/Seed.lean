import SphericalDesigns.Mass954.All
import SphericalDesigns.Mass954.SeedAll
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Real Finset
noncomputable section
set_option maxHeartbeats 1000000
set_option maxRecDepth 32768
def d (j:Fin 504) := Fast.lev j.val
def A (j:Fin 504) := mass j.val
def q0 : List ℕ := SphericalDesigns.Construction.Transition.Mass.originalMassRows[(SphericalDesigns.Construction.Transition.Mass.rowIx 4)]!
private lemma low0 : ∀i:Fin 21,Fast.low[i.val]! = q0[i.val]! :=by decide +kernel
lemma actual_discrete :
 (counts 0=0 ∧ counts 504=910116 ∧ counts 252=455057) ∧
 (∀j:Fin 504, counts j.val<counts (j.val+1) ∧
   (if d j<21 then A j=q0[d j]! else True) ∧
   (if d j=0 then A j=13 else 2 ∣ A j)) ∧
 (∀q:Fin 505, (if 1≤q.val ∧ q.val≤503 then counts q.val%2=1 else True) ∧
    (if 22≤q.val ∧ q.val≤482 ∧ q.val≠252 then |gridWord q.val|+1≤D else True)):=by
 refine ⟨by decide +kernel,?_,?_⟩
 · intro j
   have h:=Fast.okPopAll j
   refine ⟨h.1,?_,h.2.2.1⟩
   by_cases e:d j<21
   · rw[if_pos e]
     have hp:=h.2.1
     change (if d j<21 then A j=Fast.low[d j]! else True) at hp
     rw[if_pos e] at hp
     exact hp.trans (low0 ⟨d j,e⟩)
   · simp[e]
 · intro q
   have h:=Fast.okPrefAll q
   refine ⟨h.1,?_⟩
   by_cases e:22≤q.val ∧ q.val≤482 ∧ q.val≠252
   · rw[if_pos e];have z:=h.2
     rw[if_pos e] at z
     have zz:(|(Fast.g q.val)|+1:ℤ)≤1000000000:=by
       rw[Int.abs_eq_natAbs];exact_mod_cast z
     exact zz
   · simp[e]
theorem mass_prefix(q:ℕ)(h:q≤504) : ∑j∈range q,mass j=counts q:=by
 induction q with
 |zero=>simpa using actual_discrete.1.1.symm
 |succ q ih=>
  rw[sum_range_succ,ih (by omega)];unfold mass
  have hx:counts q<counts (q+1):=(actual_discrete.2.1 (⟨q,by omega⟩:Fin 504)).1
  omega
theorem correct_population : ∑j∈range 504,mass j=910116 :=(mass_prefix _ (by decide)).trans actual_discrete.1.2.1
theorem actual_rounding (q:ℕ)(h:22≤q)(u:q≤482) : |(counts q:ℝ)-cumulative q|≤1 :=by
 by_cases eq:q=252
 · subst q;rw[half,actual_discrete.1.2.2];norm_num
 let i:Fin 505:=⟨q,by omega⟩
 have hh:= (actual_discrete.2.2 i).2
 change (if 22≤q ∧ q≤482 ∧ q≠252 then |gridWord q|+1≤D else True) at hh
 rw[if_pos ⟨h,u,eq⟩] at hh
 have hh':|(gridWord q:ℝ)|+1≤(D:ℝ):=by exact_mod_cast hh
 have er:=actual_error q (by omega)
 change |discrepancy q|≤_
 calc
  _ ≤ |discrepancy q-(gridWord q:ℝ)/D|+|(gridWord q:ℝ)/D|:= by
    simpa only[sub_add_cancel] using abs_add_le (discrepancy q-(gridWord q:ℝ)/D) ((gridWord q:ℝ)/D)
  _ ≤ _:=by rw[abs_div,abs_of_pos (show (0:ℝ)<D by norm_num[D])];norm_num [D] at er hh' ⊢;linarith only[er,hh']
/-- The central half-integer tie in the parity lattice is resolved explicitly.
It is not permissible to assert that both central masses coincide by reflection. -/
theorem central_asymmetry : mass 251+2=mass 252 ∧ discrepancy 252 = -1:=by
 constructor
 · decide +kernel
 · unfold discrepancy;rw[half,actual_discrete.1.2.2];norm_num
#print axioms correct_population
#print axioms actual_rounding
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
