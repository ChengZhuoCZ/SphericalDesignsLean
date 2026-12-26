import SphericalDesigns.Box954.RealZones
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Complex Real Kernel.Characteristic.Direct954
noncomputable section
set_option maxHeartbeats 900000
def windowCap (n:Fin 15) (j:ℤ):ℝ:=
 if 48≤j∧j≤455 then middleSrc[n.val]! else allSrc[n.val]!
/-- One-sided exterior packet. Vanishing is a support property of the source,
not a claim that the true kernel is zero there. -/
lemma supported_packet (c p n:ℕ)(v:Fin 250→ℂ){M:ℝ}
 (h:∀i,zoneMem (offs i) p=false→v i=0)(b:∀i,‖v i‖≤M):
 ‖∑i:Fin 250,(kfun c n (offs i):ℂ)*v i‖≤(zoneWord c p n:ℝ)*M:=by
 rw[←kernel_bin];unfold allowance;rw[sum_mul]
 apply (norm_sum_le ..).trans;apply sum_le_sum;intro i _
 by_cases k:zoneMem (offs i) p=true
 · rw[if_pos k,norm_mul]
   have wd:‖(kfun c n (offs i):ℂ)‖=mag c n i:=by
    simp only[mag,←Complex.ofReal_intCast,Complex.norm_real,Real.norm_eq_abs]
   rw[wd];exact mul_le_mul_of_nonneg_left (b _) (abs_nonneg _)
 · have z:zoneMem (offs i) p=false:=by cases az:zoneMem (offs i) p <;>simp_all
   simp [z,h _ z]
/-- Far target physical action of ALL orders at once. Quantification is over a
shared source. In particular, no independence between orders is required. -/
theorem far_orders (c:ℕ)(d:ℤ)(lo:58≤d)(hi:d≤445)(V:Fin 15→ℤ→ℂ)
 (a:∀n j,‖V n j‖≤(allSrc[n.val]!:ℝ))
 (b:∀n j,48≤j→j≤455→‖V n j‖≤(middleSrc[n.val]!:ℝ))
 (words:∀p (n:Fin 15),zoneWord c p n.val=zoneAmt c p n.val):
 ‖∑n:Fin 15, ∑i:Fin 250,(kfun c n.val (offs i):ℂ)*V n (d-offs i)‖≤
 ∑n:Fin 15,((zoneAmt c 0 n.val:ℝ)*middleSrc[n.val]!+(zoneAmt c 1 n.val:ℝ)*allSrc[n.val]!) :=by
 apply (norm_sum_le ..).trans;apply sum_le_sum;intro n _
 simpa only[words] using far_kernel c n.val d lo hi (V n) (a n) (b n)
/-- Zero extension is explicit; physical source need not reflect even across the center. -/
theorem outer_orders (c p:ℕ)(d:ℤ)(V:Fin 15→ℤ→ℂ)
 (a:∀n j,‖V n j‖≤(allSrc[n.val]!:ℝ))
 (ext0:∀n j,j<0→V n j=0)
 (cut:∀i,0≤d-offs i→zoneMem (offs i) p=true)
 (words:∀n:Fin 15,zoneWord c p n.val=zoneAmt c p n.val):
 ‖∑n:Fin 15,∑i:Fin 250,(kfun c n.val (offs i):ℂ)*V n (d-offs i)‖≤
 ∑n:Fin 15,(zoneAmt c p n.val:ℝ)*allSrc[n.val]!:=by
 apply (norm_sum_le ..).trans;apply sum_le_sum;intro n _
 rw[←words]
 apply supported_packet c p n.val
 · intro i h
   apply ext0 n _;by_contra! q
   simp [cut i q] at h
 · exact fun i=>a n _
theorem all_far_charge(c:ℕ):((farCharge c:ℚ):ℝ)=
 (∑n:Fin 15,((zoneAmt c 0 n.val:ℝ)*middleSrc[n.val]!+(zoneAmt c 1 n.val:ℝ)*allSrc[n.val]!))/
    ((dex:ℝ)*srcs):=by
 let f:ℕ→ℤ:=fun n=>zoneAmt c 0 n*middleSrc[n]!+zoneAmt c 1 n*allSrc[n]!
 have h:((List.range 15).foldl (fun (b:ℤ) n=>b+zoneAmt c 0 n*middleSrc[n]!+zoneAmt c 1 n*allSrc[n]!) 0)=
    ((List.range 15).map f).sum:=by
  simp only[add_assoc];exact (additive_fold (List.range 15) f 0).trans (zero_add _)
 unfold farCharge;rw[h,finite_sum];dsimp only[f];push_cast <;> rfl
theorem all_outer_charge(c p:ℕ):((negCharge c p:ℚ):ℝ)=
 (∑n:Fin 15,(zoneAmt c p n.val:ℝ)*allSrc[n.val]!)/((dex:ℝ)*srcs):=by
 let f:ℕ→ℤ:=fun n=>zoneAmt c p n*allSrc[n]!
 have h:((List.range 15).foldl (fun (b:ℤ) n=>b+zoneAmt c p n*allSrc[n]!) 0)=
    ((List.range 15).map f).sum:=(additive_fold (List.range 15) f 0).trans (zero_add _)
 unfold negCharge;rw[h,finite_sum];dsimp only[f];push_cast <;> rfl
#print axioms far_orders
#print axioms outer_orders
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
