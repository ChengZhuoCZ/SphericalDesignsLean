import SphericalDesigns.Box954.FourierPairing
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
open scoped RealInnerProductSpace
noncomputable section
lemma positive_triangular (f:ℕ→ℕ→ℝ)(t:ℕ):
 (∑d:Fin t,∑j:Fin (d.val+1),f (j.val+1) (d.val+1))=
    ∑m∈Ico 1 (t+1),∑l∈Ico m (t+1),f m l:=by
 have step(n:ℕ): (∑j:Fin n,f (j.val+1) n)=∑m∈Ico 1 (n+1),f m n:=by
   rw[sum_Ico_eq_sum_range,Fin.sum_univ_eq_sum_range (fun k=> f (k+1) n)]
   simp only[Nat.add_sub_cancel, Nat.add_comm 1]
 induction t with
 |zero=>simp
 |succ t ih=>
   rw[Fin.sum_univ_castSucc]
   change (∑d:Fin t,∑j:Fin (d.val+1),f (j.val+1) (d.val+1))+(∑j:Fin (t+1),f (j.val+1) (t+1))=_
   rw[ih,step, sum_Ico_succ_top (by omega:1≤t+1) (f:=fun m=>∑l∈Ico m (t+1+1),f m l)]
   have inner(m:ℕ)(hm:m∈Ico 1 (t+1)):
    (∑l∈Ico m (t+1+1),f m l)=(∑l∈Ico m (t+1),f m l)+f m (t+1):=sum_Ico_succ_top (mem_Ico.mp hm).2.le _
   rw[sum_congr rfl inner,sum_add_distrib,sum_Ico_succ_top (by omega:1≤t+1) (f:=fun m=>f m (t+1))]
   simp[add_assoc]
def packRates(t:ℕ)(f:ℕ→ℕ→ℂ):OscRows t:=WithLp.toLp 2 (fun s=>if s.2.2 then (f (s.2.1.val+1) (s.1.val+1)).im else (f (s.2.1.val+1) (s.1.val+1)).re)
lemma pack_read (t:ℕ)(f:ℕ→ℕ→ℂ)(d:Fin t)(m:Fin (d.val+1)):
 complexTest (packRates t f) d m=f (m.val+1) (d.val+1):=by
 unfold complexTest packRates
 apply Complex.ext <;>rfl
theorem norm_pack (t:ℕ)(f:ℕ→ℕ→ℂ):
 ‖packRates t f‖^2=∑m∈Ico 1 (t+1),∑l∈Ico m (t+1),‖f m l‖^2:=by
 rw[test_norm];simp only[pack_read];exact positive_triangular (fun m l=>‖f m l‖^2) t
#print axioms norm_pack
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
