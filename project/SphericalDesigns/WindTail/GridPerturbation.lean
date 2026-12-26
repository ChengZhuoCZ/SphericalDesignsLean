import SphericalDesigns.WindTail.PairJets
namespace SphericalDesigns.Construction.Sampling
open Finset Real MeasureTheory
noncomputable section
set_option maxHeartbeats 500000
lemma series_eps {E:Type*}[NormedAddCommGroup E][CompleteSpace E] (v:ℕ→E){x C:ℝ}(bounds:∀n,‖v n‖≤x^n/n.factorial*C):
 Summable v ∧ ‖(∑'n,v n)-v 0‖≤(Real.exp x-1)*C:=by
 let g:=fun n:ℕ=>x^n/n.factorial*C
 have h:HasSum g (Real.exp x*C):=by simpa only[g,Real.exp_eq_exp_ℝ] using (NormedSpace.expSeries_div_hasSum_exp ℝ x).mul_right C
 have s:Summable (fun n=>‖v n‖):=.of_nonneg_of_le (fun _=>norm_nonneg _) bounds h.summable
 have vS:=s.of_norm
 refine ⟨vS,?_⟩
 rw[vS.tsum_eq_zero_add,add_sub_cancel_left]
 have xs:Summable (fun n=>‖v (n+1)‖):=(summable_nat_add_iff 1).2 s
 apply (norm_tsum_le_tsum_norm xs).trans
 have gs:Summable (fun n=>g (n+1)):=(summable_nat_add_iff 1).2 h.summable
 refine (xs.tsum_le_tsum (fun n=>bounds (n+1)) gs).trans ?_
 have hh:=h.summable.tsum_eq_zero_add;rw[h.tsum_eq] at hh
 have g0:g 0=C:=by simp[g]
 rw[g0] at hh;linarith

theorem perturbed_packets {a B D:ℝ}(lo:(661/1250:ℝ)≤a/2)(hi:a/2≤π/2)(ba:B≤a)(b0:0≤B)(d0:0≤D)
 (τ:ℝ)(F:ℝ→ℂ)(cf:Continuous F)(spt:∀x,B≤|x|→F x=0)(d:Grid→ℝ)(hd:∀i,|d i|≤D):
 ∃ v:GridSpace, (∀i,v i=packet a F (idealSite a τ i+d i)) ∧
 √((2*a)*(1-cos (661/1250:ℝ))*(∫x in -a..a,‖F x‖^2))-
   (Real.exp (B*D)-1)*√(4*a*(∫x in -a..a,‖F x‖^2))≤‖v‖:=by
 have ha:0<a:=by linarith
 have l:F (-a)=0:=spt _ (by rw[abs_neg,abs_of_pos ha];exact ba)
 have r:F a=0:=spt _ (by rw[abs_of_pos ha];exact ba)
 let u:=liftedJet ha τ F cf l r d d0 hd
 have h:=series_eps u (all_jet_norm lo hi ba b0 d0 τ F cf spt d hd)
 let v:=∑'n,u n
 refine ⟨v,?_,?_⟩
 · intro i
   have H:HasSum (fun n=>(u n:GridSpace) i) (v i):=by
     have eq:=h.1.hasSum.map (lp.coeFnAddMonoidHom _ _) lp.uniformContinuous_coe.continuous
     exact (Pi.hasSum.mp eq) i
   exact H.unique (packet_taylor a _ _ F cf)
 · have eqz:∀i:Grid,u 0 i=packet a F (idealSite a τ i):=by
     intro i;change jetTerm a τ F d 0 i=_;simp [jetTerm,show freqJet 0 F=F by funext x;simp[freqJet]]
   have norm0:‖u 0‖^2=samples a (τ-1/2) F+samples a (τ+1/2) F:=by
     rw[grid_norm];simp_rw[eqz];exact grid_energy ha τ F cf l r
   have hl:= (two_lattice_sampling lo hi τ F cf l r).1
   have e:= (le_div_iff₀ (show 0<2*a by positivity)).mp hl
   rw[←norm0] at e
   have q:√((2*a)*(1-cos (661/1250:ℝ))*(∫x in -a..a,‖F x‖^2))≤‖u 0‖:=by
     apply Real.sqrt_le_iff.mpr;refine ⟨norm_nonneg _,?_⟩;linear_combination e
   have tri:=norm_sub_norm_le (u 0) v
   rw[norm_sub_rev] at tri
   linarith only[tri,q,h.2]
#print axioms perturbed_packets
end
end SphericalDesigns.Construction.Sampling
