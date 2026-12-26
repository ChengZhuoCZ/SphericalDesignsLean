import SphericalDesigns.Box954.WindowReadout
import SphericalDesigns.Box954.PhysicalFar
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Complex Real Kernel.Characteristic.Direct954 Joint954
noncomputable section
set_option maxHeartbeats 1100000
namespace AtSite
variable(P:(j:Fin 504)→AtSite j)
def uword(s:Bool)(n:Fin 15)(i:ℕ):ℂ:=((yr P s i n.val + hr P s i n.val :ℝ):ℂ)
def sideOrder(s:Bool)(n:Fin 15):ℂ:=if s then (-1:ℂ)^(n.val+1) else 1
theorem chart_at(s:Bool)(n:Fin 15)(i:ℕ)(inside:i<252):
 extWorld P n (if s then 503-(i:ℤ) else (i:ℤ))= sideOrder s n*uword P s n i:=by
 have yes:i<504:=by omega
 have index:=indexAt_eq s yes
 unfold uword yr hr sideOrder
 cases s
 · simp only[Bool.false_eq_true,↓reduceIte] at index ⊢
   unfold extWorld;rw[dif_pos (by omega)]
   have t:(⟨(i:ℤ).toNat,by omega⟩:Fin 504)=indexAt false i:=by apply Fin.ext;simpa using index.symm
   rw[t];unfold signedWorld;dsimp only
   rw[if_neg (by omega),one_mul];push_cast;ring
 · simp only[↓reduceIte] at index ⊢
   unfold extWorld;rw[dif_pos (by omega)]
   have t:(⟨(503-(i:ℤ)).toNat,by omega⟩:Fin 504)=indexAt true i:=by apply Fin.ext;dsimp;omega
   rw[t];unfold signedWorld;dsimp only;rw[if_pos (by omega)];push_cast;ring
/-- Both real caps, one local outward table, and zero only beyond the
actual foremost latitude. Every index here is strictly in the claimed half. -/
theorem chart_window(s:Bool)(n:Fin 15){m:ℕ}{j:ℤ}
 (jm:j<(m:ℤ))(mh:m≤252):
 extWorld P n (if s then 503-j else j) =
 sideOrder s n * extendWindow (fun i:Fin m=>uword P s n i.val) j:=by
 by_cases h:j<0
 · rw[extendWindow,dif_neg (by omega)]
   cases s <;>simp only[Bool.false_eq_true,↓reduceIte,mul_zero] <;>
    unfold extWorld <;>rw[dif_neg (by omega)]
 · rw[extendWindow,dif_pos (by omega)]
   have v:(j.toNat:ℤ)=j:=by omega
   have w:=chart_at P s n j.toNat (by omega)
   simpa only[v] using w
#print axioms chart_window
end AtSite
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
