import SphericalDesigns.WindTail.TraceField
namespace SphericalDesigns.Mask.Tail
open Real Coefficients SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1100000
def nativeV {m k:ℕ}(L:ℕ)(θ:ℝ)(w:Fin (k+1)→ℂ):ℂ:=(1/(L:ℝ)) • weightedWave w (fun i=>northCol (m+1) i θ)
def nativeH {m k:ℕ}(L:ℕ)(θ:ℝ)(w:Fin (k+1)→ℂ):ℂ:=(1/(L:ℝ)) • weightedWave w (fun i=>eastCol (m+1) i θ)
lemma norm_mode {m k L:ℕ}(θ:ℝ)(w:Fin (k+1)→ℂ):
 ‖nativeV (m:=m) L θ w‖^2+‖nativeH (m:=m) L θ w‖^2=modePoint (m:=m) L θ w:=by
 simp only[nativeV,nativeH,norm_smul,mul_pow,Real.norm_eq_abs,sq_abs,Complex.sq_norm,div_pow,modePoint];ring
lemma scalarCap(x:ℝ): (Bwin x)^2≤16*(growth x)^300:=by
 obtain ⟨z1,xz,ts,_⟩:=growth_props x
 have h:=(windows_z z1 xz ts).2.2.1
 have g:=sq_le_sq' (abs_le.mp h).1 (abs_le.mp h).2
 rw[mul_pow,←pow_mul] at g;norm_num at g;exact g
lemma growth_arg(x:ℝ): |5*x/8|=(5/8)*|x|:=by rw[abs_div,abs_mul,abs_of_pos (by norm_num:0<(5:ℝ)),abs_of_pos (by norm_num:0<(8:ℝ))];ring
/-- Simultaneous actual exterior version of sections 36--37. The polynomial
factor is controlled jointly with the true harmonic signal, including for
arbitrarily close approaches to a pole. -/
theorem transformed_external {m k L:ℕ}(high:310≤m+1)(top:m+1+k<L)(w:Fin (k+1)→ℂ)
 {θ x ρ:ℝ}(hs:sin θ≠0)(rp: |ρ|≤1)(low:287/250≤ |x|)
 (cone: |x| *(L:ℝ)*|sin θ|≤ ↑(m+1)):
 let F:=modePoint (m:=m) L θ w;let D:=nativeEnergy m k w;let M:=((m+1:ℕ):ℝ)
 M^2 * filteredEnergy M ρ x (nativeV (m:=m) L θ w) (nativeH (m:=m) L θ w) ≤ 25/10^6*D ∧
 M^2 * (Bwin x)^2 * F ≤ 16*(27/10^8)*D:=by
 dsimp only
 let M:=((m+1:ℕ):ℝ)
 let F:=modePoint (m:=m) L θ w
 let D:=nativeEnergy m k w
 have mp:310≤M:=by dsimp[M];exact_mod_cast high
 have Dp:0≤D:=enPos .. 
 have Fp:0≤F:=by rw[show F=‖nativeV (m:=m) L θ w‖^2+‖nativeH (m:=m) L θ w‖^2 from (norm_mode θ w).symm];positivity
 have cone' (v:ℝ)(h:v≤ |x|):v*(L:ℝ)*|sin θ|≤ ↑(m+1):=(mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right h (Nat.cast_nonneg _)) (abs_nonneg _)).trans cone
 have nx:x≠0:=abs_pos.mp (by linarith only[low])
 have tr:= by_trace mp rp nx (nativeV (m:=m) L θ w) (nativeH (m:=m) L θ w)
 rw[norm_mode] at tr
 change M^2 * _ ≤ 25/10^6*D ∧ M^2*(Bwin x)^2*F≤16*(27/10^8)*D
 have cost {c e:ℝ}(T:traceAt x≤c)(E:M^2*c*F≤e*D):
     M^2 * filteredEnergy M ρ x (nativeV (m:=m) L θ w) (nativeH (m:=m) L θ w)≤e*D:=by
   have I:=mul_le_mul_of_nonneg_left (tr.trans (mul_le_mul_of_nonneg_right T Fp)) (sq_nonneg M)
   exact I.trans (by linarith only[E])
 have unitCost {q F0:ℝ}(T: (Bwin x)^2≤q)(E:M^2*F≤F0*D)(Q:0≤q):
   M^2*(Bwin x)^2*F≤q*F0*D:=by
   have I:=mul_le_mul_of_nonneg_left T (mul_nonneg (sq_nonneg M) Fp)
   have J:=mul_le_mul_of_nonneg_left E Q
   linarith only[I,J]
 by_cases mid: |x|≤6/5
 · have E:M^2*F≤27/10^8*D:=actual_near high top w hs (cone' _ low)
   have V:=mul_le_mul_of_nonneg_left E (by norm_num:0≤(90:ℝ))
   have B: (Bwin x)^2≤16:=by
     have b:=(windows_near mid).2.2.1
     have g:=sq_le_sq' (abs_le.mp b).1 (abs_le.mp b).2
     norm_num at g;exact g
   exact ⟨cost (trace_near low mid) (by linarith only[V,Dp]),unitCost B E (by norm_num)⟩
 · have h1:6/5≤ |x|:=le_of_lt (lt_of_not_ge mid)
   have T:=trace_outer h1
   have B:=scalarCap x
   by_cases outer: |x|≤8/5
   · have z:growth x=1:=if_pos (by rw[growth_arg];linarith only[outer])
     rw[z,one_pow,mul_one] at T B
     have E:M^2*F≤19/10^14*D:=actual_trans high top w hs (cone' _ h1)
     have V:=mul_le_mul_of_nonneg_left E (by norm_num:0≤(400000:ℝ))
     exact ⟨cost T (by linarith only[V,Dp]),(unitCost B E (by norm_num)).trans (by linarith only[Dp])⟩
   · have hl:8/5≤ |x|:=le_of_lt (lt_of_not_ge outer)
     obtain ⟨z1,_,_,zl⟩:=growth_props x
     rw[growth_arg] at zl
     have E:M^2*400000*(growth x)^303*F≤1/10^8*D:=true_exterior high top w hs hl z1 (zl (by linarith only[hl])) cone
     have T':(Bwin x)^2≤400000*(growth x)^303:=by
       have r:=pow_le_pow_right₀ z1 (by decide:300≤303)
       have z0:=pow_nonneg (zero_le_one.trans z1) 303
       linarith only[B,r,z0]
     have V:=mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left T' (sq_nonneg M)) Fp
     exact ⟨cost T (by linarith only[E,Dp]),by linarith only[V,E,Dp]⟩
#print axioms transformed_external
end
end SphericalDesigns.Mask.Tail
