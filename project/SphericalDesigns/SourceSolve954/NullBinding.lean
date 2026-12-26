import SphericalDesigns.SourceSolve954.Approx
import SphericalDesigns.SourceSolve954.AWords
import SphericalDesigns.Null954.All
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Full Finset Real Complex Wide
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
def extbin(i:I250):Fin 251:=⟨124-i.val%125,by omega⟩
lemma extsign(i:I250):((extbin i).val:ℤ)-125= -(i.val%125:ℕ)-1:=by dsimp[extbin];omega
private theorem null_word_join:∀i:I250,Ain[i.val]! = 16*(Null954.aggregate (extbin i) (!(block i))).1:=by decide +kernel
theorem null_rhs:‖wrappedPulse-northExtend (rhs Ain)‖≤14/10^9:=by
 have near(i:I250):|(taggedPulse (block i) (-(i.val%125:ℕ)-1)).re-rhs Ain i|≤2/10^12:=by
  have z:=Null954.all_real (extbin i) (!(block i))
  rw[extsign] at z
  have realz:|(taggedPulse (block i) (-(i.val%125:ℕ)-1)).re-
    (number (Null954.aggregate (extbin i) (!(block i)))).re|≤2/10^12:=(Complex.abs_re_le_norm _).trans z
  rw[show rhs Ain i=(number (Null954.aggregate (extbin i) (!(block i)))).re by
    unfold rhs number;rw[null_word_join i];push_cast;ring];exact realz
 exact (pulse_exterior (by norm_num) near).trans (by norm_num)
#print axioms null_rhs
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
