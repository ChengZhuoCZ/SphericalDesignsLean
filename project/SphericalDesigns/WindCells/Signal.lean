import SphericalDesigns.WindCells.Energy
namespace SphericalDesigns.Mask.Sample
open Finset GramCertificate
noncomputable section
abbrev Signal:=Fin 4→ℂ
def cRow (A:Vec)(v:Signal):ℂ:=∑i,(A i:ℂ)*v i
theorem parts (A:Vec)(v:Signal):
 (cRow A v).re=row A (fun i=>(v i).re) ∧ (cRow A v).im=row A (fun i=>(v i).im):=by
 simp [cRow,row,Complex.mul_re,Complex.mul_im]
def pairSignal(x:ℝ)(A:Bool→Vec)(ch:Bool)(u:Signal):ℝ:=
 x*((betaN ch:ℝ)/1000*Complex.normSq (cRow (A false) u)+(etaN ch:ℝ)/1000*Complex.normSq (cRow (A true) u))
def scalarSignal(f g:Nat→ℝ)(v:Signal):ℝ:=(f 2)^2/50*(Complex.normSq (v 0+v 2)+Complex.normSq (v 1+v 3))+
 (g 2)^2/50*(Complex.normSq (v 0-v 2)+Complex.normSq (v 1-v 3))
theorem pair_parts (x:ℝ)(A:Bool→Vec)(ch:Bool)(u:Signal):pairSignal x A ch u=
 PE x A ch (fun i=>(u i).re)+PE x A ch (fun i=>(u i).im):=by
 simp only[pairSignal,PE,Complex.normSq_apply,(parts _ _).1,(parts _ _).2];ring
theorem scalar_parts (f g:Nat→ℝ)(v:Signal):scalarSignal f g v=
 SE f g (fun i=>(v i).re)+SE f g (fun i=>(v i).im):=by
 simp only[scalarSignal,SE,Complex.normSq_apply,Complex.add_re,Complex.sub_re,Complex.add_im,Complex.sub_im];ring
/-- The local comparison holds for a genuinely complex Fourier mode, with one
common vector of two averages and two signed half-differences. -/
theorem complex_window {l r:ℤ}{c:Bool}(h:bounded l r c){x y z a b p q:ℝ}
 (xp:0≤x)(lo:(l:ℝ)/net≤x)(hi:x≤(r:ℝ)/net)
 (dy:|y-x|≤61/100*x^2/310)(dz:|z-x|≤61/100*x^2/310)
 (al:9976/10000≤a)(ar:a≤10024/10000)(bl:9976/10000≤b)(br:b≤10024/10000)
 (pp:|p|≤1)(qp:|q|≤1)(v:Signal):
 fourReal (fun j k=>pairSignal x (LR (fields y) (fields z) x a b p q j k) k v)+
 scalarSignal (fields y) (fields z) v ≤ ∑i,boundR c i*Complex.normSq (v i):=by
 have g:=h xp lo hi dy dz al ar bl br pp qp
 have R:=g (fun i=>(v i).re)
 have I:=g (fun i=>(v i).im)
 rw[true_sample_energy,available_energy] at R I
 simp only[pair_parts,scalar_parts,fourReal,Complex.normSq_apply,mul_add,sum_add_distrib]
 unfold fourReal at R I
 simp only [←sq] at *
 linarith only [R,I]
#print axioms complex_window
end
end SphericalDesigns.Mask.Sample
