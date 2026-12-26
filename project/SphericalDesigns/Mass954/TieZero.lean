import SphericalDesigns.Mass954.Tie
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Finset
noncomputable section
set_option maxRecDepth 65536
/-- The zero-frequency defect does not cancel: the odd central tie
has a genuine signed residue, even though the final total population is exact. -/
theorem zero_mode : (∑j:Fin 504,discrepancy (j.val+1))= -1:=by
 have eq:=Equiv.sum_comp (@Fin.revPerm 505) (fun j:Fin 505=>discrepancy j.val)
 have rd(j:Fin 505) : discrepancy j.val + discrepancy ((Fin.revPerm j).val) =
      if j=(252:Fin 505) then (-2:ℝ) else 0:=by
    have e:=mirrored_discrepancy j.val (by omega)
    have h:(Fin.revPerm j).val = 504-j.val:=by change 505-(j.val+1)=504-j.val;omega
    rw[h,e]
    by_cases m:j.val=252
    · have h':j=252:=Fin.ext m;simp[m,h']
    · have h':j≠252:=fun h=>m (congrArg Fin.val h);simp[m,h']
 have eq2: (∑j:Fin 505,(discrepancy j.val + discrepancy ((Fin.revPerm j).val))) = -2:=
   (sum_congr rfl fun j _=>rd j).trans (by simp)
 rw[sum_add_distrib,eq] at eq2
 have ss:=Fin.sum_univ_succ (fun j:Fin 505=>discrepancy j.val)
 have z0:counts 0=0:=by decide +kernel
 have z:discrepancy 0=0:=by unfold discrepancy;rw[z0];simp[cumulative]
 change (∑j:Fin 505,discrepancy j.val)=discrepancy 0+∑j:Fin 504,discrepancy (j.val+1) at ss
 rw[z,zero_add] at ss
 linarith only[ss,eq2]
#print axioms zero_mode
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
