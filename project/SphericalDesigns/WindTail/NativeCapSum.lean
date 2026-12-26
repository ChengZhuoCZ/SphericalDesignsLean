import SphericalDesigns.WindTail.CapLedger
import SphericalDesigns.Mass954.AbelIdentity
namespace SphericalDesigns.Mask.Tail
open Real Finset Sample Coefficients SphericalDesigns.Wind SphericalDesigns.Polar
open SphericalDesigns.Construction.Latitude
open PhysicalMass954 (actual_rounding actual_increment)
noncomputable section
set_option maxHeartbeats 1000000
set_option maxRecDepth 65536
theorem original954_upper(j:ℕ)(jn:j<504):
 PhysicalMass954.mass j≤400 ∨ (PhysicalMass954.mass j:ℝ)≤2*954*sin (mesh 954 1009/(4*954))*wScale 954 (centerAt 954 1009 j)+11/2:=by
 by_cases e:22≤j ∧ j+1≤482
 · right
   have a:=actual_rounding j e.1 (by omega);have b:=actual_rounding (j+1) (by omega) e.2
   change |PhysicalMass954.discrepancy j|≤1 at a;change |PhysicalMass954.discrepancy (j+1)|≤1 at b
   have inc:=actual_increment (⟨j,jn⟩:Fin 504)
   change (PhysicalMass954.mass j:ℝ)-PhysicalMass954.ideal j=PhysicalMass954.discrepancy (j+1)-PhysicalMass954.discrepancy j at inc
   have id:PhysicalMass954.ideal j=2*954*sin (mesh 954 1009/(4*954))*wScale 954 (centerAt 954 1009 j):=by
    unfold PhysicalMass954.ideal PhysicalMass954.α mesh Tperiod centerAt wScale mesh Tperiod
    norm_num
    ring_nf
   rw[←id];linarith only[inc,(abs_le.mp a).1,(abs_le.mp b).2]
 · left
   have chk:∀i:Fin 504,¬(22 ≤ i.val ∧ i.val + 1 ≤ 482)→PhysicalMass954.mass i.val≤400:=by decide +kernel
   exact chk ⟨j,jn⟩ e
/-- Worst possible true sign loss on an arbitrary original cap subset;
arbitrary unequal masses on the two sites are allowed in the use of max. -/
theorem signed_cap_sum {r k L n:ℕ}(top:r+2+k<L)(high:310≤r+2)(w:Fin (k+1)→ℂ)
 (U:Finset ℕ)(pop:ℕ→ℕ)(a b:ℕ→ℝ)
 (hl:592/100≤mesh L (2*n+1))(hu:mesh L (2*n+1)≤6)(phys:∀j∈U,j<n)
 (cap:∀j∈U,|wScale L (centerAt L (2*n+1) j)|≤((r:ℝ)+2)/(144/125))
 (d:∀j∈U,|a j-centerAt L (2*n+1) j|≤9/10 ∧ |b j-centerAt L (2*n+1) j|≤9/10)
 (p:∀j∈U,pop j≤400 ∨ (pop j:ℝ)≤2*L*sin (mesh L (2*n+1)/(4*L))*wScale L (centerAt L (2*n+1) j)+11/2):
 let f:=fun z:ℝ=>modePoint (m:=r+1) L (z/L) w
 (∑j∈U,2*(pop j:ℝ)*(sitePenalty (r+2) (wScale L (centerAt L (2*n+1) j))*max (f (a j)) (f (b j))))≤
 (648/10^8)*nativeEnergy (r+1) k w:=by
 intro f
 let m:ℝ:=(r:ℝ)+2;let D:=nativeEnergy (r+1) k w;let h:=mesh L (2*n+1)
 let c:=centerAt L (2*n+1);let P:ℝ:=108/10^8*D/m^2
 have lp:0<(L:ℝ):=by exact_mod_cast (by omega:0<L)
 have mh:310≤m:=by dsimp[m];exact_mod_cast high
 have mp:0<m:=by linarith only[mh]
 have pn:0≤P:=div_nonneg (mul_nonneg (by norm_num) (enPos ..)) (sq_nonneg _)
 have popB:=cap_population (c:=3/4*h) lp mh hl hu U pop
   (fun j hj=>by have jj:=phys j hj;have jm:j<2*n+1:=by omega
                 exact ⟨(center_interval jm (le_trans (by norm_num) hl)).1,((physical_centers lp j jm).1.mp jj)⟩)
   cap p
 have one(j:ℕ)(hj:j∈U):2*(pop j:ℝ)*(sitePenalty m (wScale L (c j))*max (f (a j)) (f (b j)))≤2*(pop j:ℝ)*P:=by
   apply mul_le_mul_of_nonneg_left _ (by positivity)
   apply (le_div_iff₀ (sq_pos_of_pos mp)).mpr;rw[mul_comm _ (m^2)]
   by_cases less:f (a j)≤f (b j)
   · rw[max_eq_right less];exact priced_cap_site top high w (phys j hj) hl (d j hj).2 (cap j hj)
   · rw[max_eq_left (le_of_not_ge less)];exact priced_cap_site top high w (phys j hj) hl (d j hj).1 (cap j hj)
 have S:=sum_le_sum one
 rw[←sum_mul] at S
 have B:=S.trans (mul_le_mul_of_nonneg_right popB pn)
 have eq:6*m^2*P=(648/10^8)*D:=by dsimp[P];field_simp[mp.ne'];ring
 exact B.trans_eq eq
#print axioms original954_upper
#print axioms signed_cap_sum
end
end SphericalDesigns.Mask.Tail
