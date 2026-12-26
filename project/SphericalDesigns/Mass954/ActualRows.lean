import SphericalDesigns.Mass954.SeedAll
import SphericalDesigns.Mass954.Data
import SphericalDesigns.LatitudePhysicalTail
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Finset Real Transition.Geom
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 65536
def distIx(j:Fin 504):Fin 126:=⟨Fast.lev j.val,by unfold Fast.lev;omega⟩
def sourceIndex :=index (4:Fin 50)
theorem same_mass0 (d:Fin 126):(Fast.low[d.val]!:ℤ)=mass0 sourceIndex d:=by
 revert d;decide +kernel
lemma original_lower(j:Fin 504):
 (mass0 sourceIndex (distIx j):ℝ)≤(mass j.val:ℝ):=by
 rw[←same_mass0];exact_mod_cast (Fast.okPopAll j).2.2.2
lemma original_top(j:Fin 504)(h:(distIx j).val<21):
 (mass j.val:ℝ)=(mass0 sourceIndex (distIx j):ℝ):=by
 rw[←same_mass0];have e:=(Fast.okPopAll j).2.1
 change (if (distIx j).val<21 then mass j.val=Fast.low[(distIx j).val]! else True) at e
 rw[if_pos h] at e;exact_mod_cast e
/-- In particular no assumption connecting the physical 504 masses to the
template's lower mass schedule is left. Both central rows use their own mass. -/
theorem original_tail(j:Fin 504){X Y s:ℝ}
  (hin:(atRing (Tables.grid sourceIndex) (distIx j)).represented X Y)
  (hs:s^2=1/4+2*(if (distIx j).val=0 then ((X/(mass j.val:ℝ))^2-1/4)/2 else Y/(mass j.val:ℝ))-
    (X/(mass j.val:ℝ))^2)(n:ℕ)(hn:2≤n):
  (mass j.val:ℝ)*|rawMoment n (X/(mass j.val:ℝ)) s-
   originLinear n (X/(mass j.val:ℝ)) (if (distIx j).val=0 then ((X/(mass j.val:ℝ))^2-1/4)/2 else Y/(mass j.val:ℝ))|≤
    2500*(9/10:ℝ)^n/n.factorial:=
 physical_cell_all _ (Tables.all_grid sourceIndex (distIx j)) (Tables.all_monomials sourceIndex (distIx j))
 (mass0_cap ..) hin (original_lower j) (original_top j) hs n hn
#print axioms original_tail
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
