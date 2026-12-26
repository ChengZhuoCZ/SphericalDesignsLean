import SphericalDesigns.PolarSincDisk
namespace SphericalDesigns.Construction.PolarSinc
open Complex Finset PowerSeries
noncomputable section
set_option maxHeartbeats 1800000
def cscale(z:ℂ):ℂ:=z^2/9
def sincC(z:ℂ):ℂ:=if z=0 then 1 else Complex.sin z/z
def weighted(n:ℕ):ℚ:=PowerSeries.coeff n B
lemma cnormsum {f:ℕ→ℚ}{M:ℝ}(hf:∀n,|(f n:ℝ)|≤M){u:ℂ}(hu:‖u‖<1):
 Summable fun n:ℕ=>‖(f n:ℂ)*u^n‖:=by
 apply Summable.of_nonneg_of_le (fun _=>norm_nonneg _) _ ((summable_geometric_of_lt_one (norm_nonneg _) hu).mul_left M)
 intro n;rw[norm_mul,norm_pow,Complex.norm_ratCast];exact mul_le_mul_of_nonneg_right (hf _) (by positivity)
lemma cdriver(z:ℂ):HasSum (fun n:ℕ=>(a n:ℂ)*(cscale z)^n) (sincC z):=by
 by_cases nz:z=0
 · subst z;convert hasSum_ite_eq 0 (1:ℂ) using 1
   · funext n;cases n <;>norm_num[a,cscale]
   · simp[sincC]
 · rw[sincC,if_neg nz]
   convert (Complex.hasSum_sin z).div_const z using 1
   funext n;unfold a cscale;push_cast;rw[div_pow,←pow_mul,pow_succ];field_simp;ring_nf
   rw[show (-9:ℂ)^n=(-1:ℂ)^n*9^n by simpa only[neg_one_mul] using mul_pow (-1:ℂ) 9 n];ring
lemma weighted_sum (z:ℂ)(hz:‖z‖<3):
 HasSum (fun n:ℕ=>(weighted n:ℂ)*(cscale z)^n) (sincC z)⁻¹:=by
 let u:=cscale z
 have unit:‖u‖<1:=by dsimp[u,cscale];rw[norm_div,norm_pow,Complex.norm_ofNat];nlinarith[norm_nonneg z]
 have na:=cnormsum (f:=a) (M:=2) (fun n=>by exact_mod_cast a_bounded n) unit
 have nb:=cnormsum (f:=weighted) (M:=8) (fun n=>by exact_mod_cast bound n) unit
 have prod:=tsum_mul_tsum_eq_tsum_sum_range_of_summable_norm na nb
 have cv(n:ℕ):∑k∈range (n+1),((a k:ℂ)*u^k)*((weighted (n-k):ℂ)*u^(n-k))=if n=0 then 1 else 0:=by
  have q:(∑k∈range (n+1),(a k:ℂ)*(weighted (n-k):ℂ))=if n=0 then 1 else 0:=by
   have h:=congrArg (fun x:ℚ=>(x:ℂ)) (ab_convolve n);push_cast at h
   unfold weighted;split_ifs at h ⊢ <;> simp_all
  calc
   _ = (∑k∈range (n+1),(a k:ℂ)*(weighted (n-k):ℂ))*u^n:=by
      rw[Finset.sum_mul];apply sum_congr rfl;intro k hk
      have e:k+(n-k)=n:=by have h:=mem_range.mp hk;omega
      calc
       _ = ((a k:ℂ)*(weighted (n-k):ℂ))*(u^k*u^(n-k)):=by ring
       _ = _:=by rw[←pow_add,e]
   _ = _:=by rw[q];split_ifs with h <;> simp_all
 simp_rw[cv] at prod
 rw[tsum_ite_eq 0,(cdriver z).tsum_eq] at prod
 have nn:=left_ne_zero_of_mul_eq_one prod
 have e:(∑'n:ℕ,(weighted n:ℂ)*u^n)=(sincC z)⁻¹:=by apply mul_left_cancel₀ nn;rw[prod,mul_inv_cancel₀ nn]
 rw[←e];exact nb.of_norm.hasSum
theorem complex_reciprocal(z:ℂ)(hz:‖z‖<3):HasSum (fun n:ℕ=>(b n:ℂ)*z^(2*n)) (sincC z)⁻¹:=by
 apply (weighted_sum z hz).congr
 intro t;apply Finset.sum_congr rfl;intro n hn;unfold weighted b cscale;push_cast;rw[div_pow,←pow_mul];ring
#print axioms complex_reciprocal
end
end SphericalDesigns.Construction.PolarSinc
