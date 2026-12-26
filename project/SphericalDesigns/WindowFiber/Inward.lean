import SphericalDesigns.WindowFiber.Action
namespace SphericalDesigns.Wind
open Real Finset Complex
noncomputable section
set_option maxHeartbeats 1600000
lemma discount_all {L M:ℕ}[NeZero M](A:Frequencies L→ℂ)(r:ℝ)(z s:Shift M)(hz:∀j,|z j|≤Z)(hs:∀j,|s j|≤S):
 (∑k:Channel,rate k*∑j:ZMod M,‖charSample r A k j‖^2)≤
 ∑p:Bool×Bool×ZMod M,wSigned p.1 p.2.1*
  (‖JX A r z s 0 p‖^2+2*inner ℝ (JX A r z s 0 p) (JX A r z s 1 p)):=by
 have t:=sum_le_sum (s:=univ) (fun i _=>sum_le_sum (s:=univ) (fun j _=>discount_point A r z s hz hs i j))
 simpa only[Fintype.sum_prod_type,Fintype.sum_bool,rate,mul_sum,ideal_norm,sum_add_distrib] using t
/-- Page 32, for every admissible perturbation of every point pair. The
matrix certificates represent all real frequencies, not a finite sample. -/
theorem true_shifted_of_certificate {L M:ℕ}[NeZero M](l:0<L)(lm:L<M)(al:1057/1000≤(M:ℝ)/L)(ah:(M:ℝ)/L≤1060/1000)
 (ds:∀(j:Fin 32),passDiag (diagBox j)=true)(pa:∀(i:Fin 2)(j:Fin 32),seedPair i j=true)
 (R:Bool)(A:Frequencies L→ℂ)(z s:Shift M)(hz:∀j,|z j|≤Z)(hs:∀j,|s j|≤S):
 (M:ℝ)*(21/10000)*(∑v,spectralWeight (valRadius R) (valK v)*‖A v‖^2)≤
 ∑p:Bool×Bool×ZMod M,wSigned p.1 p.2.1*‖JY A (valRadius R) z s p‖^2:=by
 let r:=valRadius R
 let X:=JX A r z s 0
 let Y:=JY A r z s
 let T:=JX A r z s 1
 let W:ℝ:=201/1000
 let H:=size M r A
 let E:=∑v,spectralWeight r (valK v)*‖A v‖^2
 have sz:H^2=2*(M:ℝ)*E:=size_sq M r A
 have nz:0≤H:=Real.sqrt_nonneg _
 have ideal0:(M:ℝ)*(21/10000+rem)*E≤_:=true_grid_of_certificate l lm al ah ds pa R A
 have lin:=ideal0.trans (discount_all A r z s hz hs)
 have w0:0≤W:=by norm_num[W]
 have sg:=signed_change (fun p:Bool×Bool×ZMod M=>wSigned p.1 p.2.1) w0 (fun p=>wSigned_cap p.1 p.2.1) X (Y-X) T
 simp only[PiLp.sub_apply,add_sub_cancel] at sg
 have ph:=physical_bounds l lm A r z s hz hs
 have pc:‖X‖*‖Y-X-T‖≤H*((Real.exp δ-1-δ)*H):=mul_le_mul ph.1 ph.2.2 (norm_nonneg _) nz
 have hδ:0≤δ:=by norm_num[δ,Z,S]
 have ed:0≤Real.exp δ-1:=by linarith only[Real.add_one_le_exp δ,hδ]
 have ps:‖Y-X‖^2≤((Real.exp δ-1)*H)^2:=(sq_le_sq₀ (norm_nonneg _) (mul_nonneg ed nz)).mpr ph.2.1
 have penalty:2*W*‖X‖*‖Y-X-T‖+W*‖Y-X‖^2≤rem*(M:ℝ)*E:=by
   calc _≤2*W*(H*((Real.exp δ-1-δ)*H))+W*((Real.exp δ-1)*H)^2:=by
          have v:=mul_le_mul_of_nonneg_left pc (mul_nonneg (by norm_num : (0:ℝ)≤2) w0)
          linarith only[v,mul_le_mul_of_nonneg_left ps w0]
        _=rem*((2*(M:ℝ)*E)/2):=by rw[←sz];unfold W rem;ring
        _=_:=by ring
 change (M:ℝ)*(21/10000)*E≤∑p:Bool×Bool×ZMod M,wSigned p.1 p.2.1*‖Y p‖^2
 linarith only[lin,sg,penalty]
#print axioms true_shifted_of_certificate
end
end SphericalDesigns.Wind
