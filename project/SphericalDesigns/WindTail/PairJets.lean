import SphericalDesigns.WindTail.PacketJets
namespace SphericalDesigns.Construction.Sampling
open Finset Real Set MeasureTheory
noncomputable section
set_option maxHeartbeats 1000000
abbrev Grid := Bool × ℤ
abbrev GridSpace := lp (fun _:Grid=>ℂ) 2
def tauSite (τ:ℝ)(b:Bool):ℝ:=if b then τ+1/2 else τ-1/2
def idealSite (a τ:ℝ)(i:Grid):ℝ:=tauSite τ i.1-2*π/a*i.2
lemma grid_sum {a:ℝ}(ha:0<a)(τ:ℝ)(F:ℝ→ℂ)(cf:Continuous F)(l:F (-a)=0)(r:F a=0):
 Summable (fun i:Grid=>‖packet a F (idealSite a τ i)‖^2):=by
 apply (summable_prod_of_nonneg (by intro i;positivity)).mpr
 refine ⟨?_,(hasSum_fintype _).summable⟩
 intro b
 change Summable (fun j:ℤ=>‖packet a F (tauSite τ b-2*π/a*j)‖^2)
 exact square_summable ha F cf l r (tauSite τ b)
lemma grid_energy {a:ℝ}(ha:0<a)(τ:ℝ)(F:ℝ→ℂ)(cf:Continuous F)(l:F (-a)=0)(r:F a=0):
 (∑'i:Grid,‖packet a F (idealSite a τ i)‖^2)=samples a (τ-1/2) F+samples a (τ+1/2) F:=by
 rw[(grid_sum ha τ F cf l r).tsum_prod,tsum_fintype]
 simp [idealSite,tauSite,samples,Fintype.sum_bool,add_comm]
def jetTerm (a τ:ℝ)(F:ℝ→ℂ)(d:Grid→ℝ)(n:ℕ)(i:Grid):ℂ:=
 (d i:ℂ)^n/(n.factorial:ℂ)*packet a (freqJet n F) (idealSite a τ i)
lemma jetTerm_norm {a τ D:ℝ}{F:ℝ→ℂ}{d:Grid→ℝ}(bd:∀ i,|d i|≤D)(n:ℕ)(i:Grid):
 ‖jetTerm a τ F d n i‖≤(D^n/n.factorial)*‖packet a (freqJet n F) (idealSite a τ i)‖:=by
 simp [jetTerm,norm_mul,norm_div,norm_pow,Complex.norm_real]
 gcongr;exact bd i
lemma mem_grid_of_bound {V:Grid→ℂ}{T:ℝ}(h:Summable fun i=>‖V i‖^2)(t:0≤T){v:Grid→ℂ}(hv:∀i,‖v i‖≤T*‖V i‖):
 Memℓp v 2 ∧ (∑'i,‖v i‖^2)≤T^2*∑'i,‖V i‖^2:=by
 have b(i:Grid):‖v i‖^2≤T^2*‖V i‖^2:=by rw[←mul_pow];exact pow_le_pow_left₀ (norm_nonneg _) (hv i) _
 have hh:=h.mul_left (T^2)
 have ss:Summable (fun i=>‖v i‖^2):=.of_nonneg_of_le (fun _=>sq_nonneg _) b hh
 refine ⟨(memℓp_gen_iff (p:=2) (by norm_num)).mpr (by simpa using ss),?_⟩
 simpa only[tsum_mul_left] using ss.tsum_le_tsum b hh
def liftedJet {a:ℝ}(ha:0<a)(τ:ℝ)(F:ℝ→ℂ)(cf:Continuous F)(l:F (-a)=0)(r:F a=0)
 (d:Grid→ℝ){D:ℝ}(d0:0≤D)(hd:∀i,|d i|≤D)(n:ℕ):GridSpace:=
 ⟨jetTerm a τ F d n,(mem_grid_of_bound (grid_sum ha τ _ (jet_cont n cf) (by simp[freqJet,l]) (by simp[freqJet,r]))
   (show 0≤D^n/n.factorial by positivity) (jetTerm_norm hd n)).1⟩
lemma grid_norm (V:GridSpace):‖V‖^2=∑'i,‖V i‖^2:=by
 apply_mod_cast lp.norm_rpow_eq_tsum (p:=2) (by norm_num) V
theorem all_jet_norm {a B D:ℝ}(lo:(661/1250:ℝ)≤a/2)(hi:a/2≤π/2)(ba:B≤a)(b0:0≤B)(d0:0≤D)
 (τ:ℝ)(F:ℝ→ℂ)(cf:Continuous F)(spt:∀x,B≤|x|→F x=0)(d:Grid→ℝ)(hd:∀i,|d i|≤D)(n:ℕ):
 let ha:0<a:=by linarith
 let l:F (-a)=0:=spt _ (by rw[abs_neg,abs_of_pos ha];exact ba)
 let r:F a=0:=spt _ (by rw[abs_of_pos ha];exact ba)
 ‖liftedJet ha τ F cf l r d d0 hd n‖≤(B*D)^n/n.factorial*√(4*a*(∫x in -a..a,‖F x‖^2)):=by
 intro ha l r
 let J:=freqJet n F
 have cfj:=jet_cont n cf
 have lj:J (-a)=0:=by simp[J,freqJet,l]
 have rj:J a=0:=by simp[J,freqJet,r]
 have hh:=(mem_grid_of_bound (grid_sum ha τ J cfj lj rj) (show 0≤D^n/n.factorial by positivity) (jetTerm_norm hd n)).2
 rw[grid_energy ha τ J cfj lj rj] at hh
 have f:=(two_lattice_sampling lo hi τ J cfj lj rj).2
 have f':= (div_le_iff₀ (show 0<2*a by positivity)).mp f
 have ee:=jet_energy ha.le b0 cf spt n
 let E:=∫x in -a..a,‖F x‖^2
 have ep:0≤E:=intervalIntegral.integral_nonneg (by linarith) (fun _ _=>sq_nonneg _)
 have up:0≤(B*D)^n/(n.factorial:ℝ)*√(4*a*E):=by positivity
 apply le_of_sq_le_sq _ up
 rw[grid_norm];change (∑'i,‖jetTerm a τ F d n i‖^2)≤_
 refine hh.trans ?_
 have m:=mul_le_mul_of_nonneg_left f' (sq_nonneg (D^n/(n.factorial:ℝ)))
 refine m.trans ?_
 have k:=mul_le_mul_of_nonneg_left ee (show 0≤4*a*(D^n/(n.factorial:ℝ))^2 by positivity)
 change _≤((B*D)^n/(n.factorial:ℝ)*√(4*a*E))^2
 rw[mul_pow,Real.sq_sqrt (by positivity),mul_pow B D];dsimp[E,J] at *;linear_combination k
#print axioms all_jet_norm
end
end SphericalDesigns.Construction.Sampling
