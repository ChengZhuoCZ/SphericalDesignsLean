import SphericalDesigns.WindowFiber.Cert
import SphericalDesigns.WindowFiber.Cost
namespace SphericalDesigns.Wind
open Real
noncomputable section
set_option maxRecDepth 32768
set_option maxHeartbeats 600000
lemma a_box {a:ℝ}(lo:1057/1000≤a)(hi:a≤1060/1000):∃i:Fin 2,(pairBox i).Holds Q a:=by
 obtain ⟨i,il,ih⟩:=cell_index a (l:=1057000000) (h:=1060000000) (d:=1500000) (n:=2) (by decide) (by decide) (by decide)
   (by norm_num[Q] at *;linarith) (by norm_num[Q] at *;linarith)
 exact ⟨i,il,ih⟩
lemma u_box{u:ℝ}(lo:57/1000≤u)(hi:u≤531/1000):∃j:Fin 32,(slotBox j).Holds Q u:=by
 obtain ⟨j,l,h⟩:=cell_index u (l:=57000000) (h:=531000000) (d:=14812500) (n:=32) (by decide) (by decide) (by decide)
   (by norm_num[Q] at *;linarith) (by norm_num[Q] at *;linarith)
 exact ⟨j,l,h⟩
lemma d_box{u:ℝ}(lo:0≤u)(hi:u≤1):∃j:Fin 32,(diagBox j).Holds Q u:=by
 obtain ⟨j,l,h⟩:=cell_index u (l:=0) (h:=1000000000) (d:=31250000) (n:=32) (by decide) (by decide) (by decide)
   (by norm_num[Q] at *;linarith) (by norm_num[Q] at *;linarith)
 refine ⟨j,?_⟩;simpa only[diagBox,zero_add] using And.intro l h
theorem all_good_of (pass:∀(i:Fin 2)(j:Fin 32),seedPair i j=true)
 {a u:ℝ}(al:1057/1000≤a)(ah:a≤1060/1000)(ul:a-1≤u)(uh:u≤a/2)(r:Bool):
 Good u (u-a) (valRadius r):=by
 obtain ⟨i,hi⟩:=a_box al ah
 obtain ⟨j,hj⟩:=u_box (u:=u) (by linarith) (by linarith)
 have s (U:SphereCert.Support.ZBox) (x:ℝ)(hx:U.Holds Q x)(hp:checkPair (pairBox i) U=true):
    a-1≤x→x≤a/2→Good x (x-a) (valRadius r):=by
   intro b c;exact ok_pair hi hx (by linarith) (by linarith) (by linarith) (by linarith) hp r
 exact adapt_sound s hj (pass i j) ul uh
theorem all_diag_of(pass:∀(j:Fin 32),passDiag (diagBox j)=true){u:ℝ}(l:0≤u)(h:u≤1)(r:Bool):
 0<diagR u (valRadius r):=by
 obtain ⟨j,hj⟩:=d_box l h
 exact ok_diag hj l (by linarith) (pass j) r
theorem pair_coercive{u v r:ℝ}(g:Good u v r)(x y:ℂ):
 (21/10000+rem)*((u^2+r^2)*‖x‖^2+(v^2+r^2)*‖y‖^2) ≤
 entry u u r*‖x‖^2+2*entry u v r*(x.re*y.re+x.im*y.im)+entry v v r*‖y‖^2:=by
 have a:=hermitian2 g.1 g.2.2 x y
 have en:0≤((u^2+r^2)*‖x‖^2+(v^2+r^2)*‖y‖^2):=by positivity
 have b:=mul_le_mul_of_nonneg_right remainder_strict.le en
 dsimp only[diagR] at a;linarith only[a,b]
#print axioms all_good_of
#print axioms pair_coercive
end
end SphericalDesigns.Wind
