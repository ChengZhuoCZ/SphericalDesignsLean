import SphericalDesigns.Terms954.All
import SphericalDesigns.SourceSolve954.NonlinearAction
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Real Complex Finset BoxFFT Wide
noncomputable section
set_option maxHeartbeats 1000000
set_option maxRecDepth 65536
def tabTerm(c:Bool)(n:Fin 15)(k:ℤ):ℂ:=
 if h:(k+125).toNat<251 then number (Terms954.aggregate ⟨(k+125).toNat,h⟩ c n) else 0
theorem tabTerm_sound(c:Bool)(n:Fin 15)(k:ℤ)(h:k∈retained 125):
 ‖tabTerm c n k-termKernel c n k‖≤2/10^12:=by
 have h':=mem_Ico.mp h
 have l:(k+125).toNat<251:=by omega
 rw[tabTerm,dif_pos l,norm_sub_rev]
 have e:=Terms954.all_real ⟨(k+125).toNat,l⟩ c n
 have kk:(((k+125).toNat:ℤ)-125)=k:=by omega
 simpa only[kk] using e
theorem actual_term_action(c:Bool)(n:Fin 15)(x:ℤ→ℂ){B:ℝ}(hx:∀k,‖x k‖≤B):
 ‖(∑'k:ℤ,termKernel c n k*x k)-∑k∈retained 125,tabTerm c n k*x k‖≤
 (2*(Beta.Mhat (n.val+1):ℝ)/(11*124^11)+250*(2/10^12))*B:=
 finite_term_action c n _ _ hx (tabTerm_sound c n)
#print axioms actual_term_action
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
