import SphericalDesigns.Mass954.FastNorm
import SphericalDesigns.Mass954.Data
import SphericalDesigns.Mass954.Kernel
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open SphericalDesigns.Construction.BoxFFT Real Complex Finset
noncomputable section
set_option maxHeartbeats 1300000
set_option maxRecDepth 32768
def idx (r:ℤ)(j:Fin 504):Fin 1024 := Mass954.signedBin (Mass954.rep (r-(j.val:ℤ)))
private lemma small {w z:ℤ}(h:w∣z)(lo:-w<z)(hi:z<w):z=0:=by
 rcases le_or_gt 0 z with x|x
 · exact Int.eq_zero_of_dvd_of_nonneg_of_lt x hi h
 · have e:=Int.eq_zero_of_dvd_of_nonneg_of_lt (show 0≤-z by omega) (show -z<w by omega) (dvd_neg.mpr h);omega
lemma distinct (r:ℤ):Function.Injective (idx r):=by
 intro i j eq
 let a:=Mass954.rep (r-(i.val:ℤ));let b:=Mass954.rep (r-(j.val:ℤ))
 have v:=congrArg Fin.val eq
 change (a%1024).toNat=(b%1024).toNat at v
 have m:a≡b [ZMOD 1024]:=by
   change a%1024=b%1024
   omega
 have da:=abs_le.mp (Mass954.rep_range (r-(i.val:ℤ)));change -504≤a ∧ a≤504 at da
 have db:=abs_le.mp (Mass954.rep_range (r-(j.val:ℤ)));change -504≤b ∧ b≤504 at db
 have h:b-a=0:=small (Int.modEq_iff_dvd.mp m) (by omega) (by omega)
 have p:1009∣(r-(i.val:ℤ))-a:=Mass954.rep_period _
 have q:1009∣(r-(j.val:ℤ))-b:=Mass954.rep_period _
 have dv:1009∣(j.val:ℤ)-(i.val:ℤ):=by
   convert dvd_sub p q using 1 <;> linarith only[h]
 have h1:=i.isLt;have h2:=j.isLt
 have z:=small dv (by omega) (by omega)
 apply Fin.ext;omega
def words(c:Bool)(j:ℕ) := Packed.word (Mass954.layers c 10) j
def maj(c:Bool)(n:ℕ):ℤ:=|(words c n).1|+|(words c n).2|
lemma as_fin {A:Type*}[AddCommMonoid A](n:ℕ)(f:ℕ→A):
 ((List.range n).map f).sum=∑i:Fin n,f i:=by
 rw[←List.map_coe_finRange, List.map_map,←List.ofFn_eq_map,Fin.sum_ofFn];rfl
lemma word_total(c:Bool): (∑j:Fin 1024,maj c j) ≤ 18*(1024*10^12):=by
 have x:=Fast.ksum c
 rw[as_fin] at x
 have eq(j:ℕ):(Fast.maj c j:ℤ)=maj c j:=by
  have h:Fast.w c j=words c j:=by cases c <;>rfl
  unfold Fast.maj maj;push_cast;rw[h]
 have y: (∑j:Fin 1024,(Fast.maj c j:ℤ))≤18*(1024*10^12):=by exact_mod_cast x
 simpa only[eq] using y
lemma source_total : (∑j:Fin 504, |gridWord (j.val+1)|) ≤ 277*D :=by
 have x:=Fast.gsum
 rw[as_fin] at x
 have y: (∑j:Fin 504,((Fast.g (j.val+1)).natAbs:ℤ))≤277*D:=by unfold D;exact_mod_cast x
 simpa only[Int.natCast_natAbs] using y
lemma subset_l1 {n m:ℕ}(g:Fin n→Fin m)(hi:Function.Injective g)(f:Fin m→ℝ)(hn:∀j,0≤f j):
 (∑j:Fin n,f (g j)) ≤ ∑j:Fin m,f j :=by
 let e:Fin n↪Fin m:=⟨g,hi⟩
 change (∑j:Fin n,f (e j)) ≤ _
 rw[←sum_map (f:=f) (s:=univ) (e:=e)]
 exact sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun j _ _=>hn j)
lemma fft_sum (c:Bool)(r:ℤ): (∑j:Fin 504,‖Mass954.fftKernel c (r-(j.val:ℤ))‖)≤18:=by
 let b(n:Fin 1024):ℝ:=(maj c n:ℝ)/(1024*10^12)
 have non(n):0≤b n:=by dsimp[b,maj];push_cast;positivity
 have upper(n:Fin 1024): ‖Packed.approx (Mass954.layers c 10) n.val‖≤b n:=by
  apply (Complex.norm_le_abs_re_add_abs_im _).trans
  change |((words c n).1:ℝ)/(1024*10^12)|+|((words c n).2:ℝ)/(1024*10^12)|≤_
  dsimp[b,maj];push_cast;rw[abs_div,abs_div,abs_of_pos (by norm_num:0<(1024:ℝ)*10^12)];ring_nf <;> exact le_rfl
 calc
  _ ≤ ∑j:Fin 504,b (idx r j):=sum_le_sum (fun j _=>upper _)
  _ ≤ ∑j:Fin 1024,b j:=subset_l1 _ (distinct r) _ non
  _ ≤ _:=by
   dsimp[b];rw[←sum_div,div_le_iff₀ (by norm_num)];exact_mod_cast word_total c
#print axioms fft_sum
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
