import SpinShell.Bands
open scoped BigOperators
namespace SphereCert.SpinShell
noncomputable section
def p0 {N : ℕ} (k : Fin (N+1)) : Fin (N+3) := ⟨k.val,by omega⟩
def p1 {N : ℕ} (k : Fin (N+1)) : Fin (N+3) := ⟨k.val+1,by omega⟩
def p2 {N : ℕ} (k : Fin (N+1)) : Fin (N+3) := ⟨k.val+2,by omega⟩
def spread {N : ℕ} (k : Fin (N+1)) (b : Band) (i : Fin (N+3)) : ℝ :=
 (if i=p0 k then b.left else 0)+(if i=p1 k then b.mid else 0)+(if i=p2 k then b.right else 0)
theorem dot_spread {N:ℕ} (k:Fin (N+1))(b:Band)(y:Fin (N+3)→ℝ) :
 ∑ i,spread k b i*y i=b.left*y (p0 k)+b.mid*y (p1 k)+b.right*y (p2 k):=by
 classical
 simp[spread,add_mul,Finset.sum_add_distrib,ite_mul]
def dot {N:ℕ} (k j:Fin (N+1)) (a b:Band) := ∑i,spread k a i*spread j b i
theorem dot_same {N:ℕ} (k:Fin (N+1))(a b:Band):dot k k a b=bb0 a b:=by
 rw[dot,dot_spread]
 simp (disch:=omega) [spread,p0,p1,p2,Fin.ext_iff,bb0]
theorem dot_one {N:ℕ} (k j:Fin (N+1))(h:j.val=k.val+1)(a b:Band):dot k j a b=bb1 a b:=by
 rw[dot,dot_spread]
 simp (disch:=omega) [spread,p0,p1,p2,Fin.ext_iff,bb1,h]
 split_ifs <;> first | omega | simp_all
theorem dot_two {N:ℕ} (k j:Fin (N+1))(h:j.val=k.val+2)(a b:Band):dot k j a b=bb2 a b:=by
 rw[dot,dot_spread]
 simp (disch:=omega) [spread,p0,p1,p2,Fin.ext_iff,bb2,h]
 split_ifs <;> first | omega | simp_all
theorem dot_gt {N:ℕ} (k j:Fin (N+1))(h:k.val+2<j.val)(a b:Band):dot k j a b=0:=by
 rw[dot,dot_spread]
 simp (disch:=omega) [spread,p0,p1,p2,Fin.ext_iff]
 split_ifs <;> first | omega | simp_all
theorem dot_comm {N:ℕ} (k j:Fin (N+1))(a b:Band):dot k j a b=dot j k b a:=by
 unfold dot; congr 1; funext i; ring
def U {N:ℕ} (k:Fin (N+1)):ℝ := k.val+1
def V {N:ℕ} (k:Fin (N+1)):ℝ := (N:ℝ)-k.val+1
private theorem hu {N:ℕ}(k:Fin (N+1)):1≤U k:=by unfold U; linarith [Nat.cast_nonneg (α:=ℝ) k.val]
private theorem hv {N:ℕ}(k:Fin (N+1)):1≤V k:=by
 have h:k.val≤N:=by omega
 have h':(k.val:ℝ)≤(N:ℝ):=by exact_mod_cast h
 unfold V; linarith
def Tcol {N:ℕ} (c s:ℝ) (k:Fin (N+1)):Band:=TB c s (U k) (V k)
def Wcol {N:ℕ} (c s:ℝ) (k:Fin (N+1)):Band:=WB c s (U k) (V k)
def gram {N:ℕ} (c s:ℝ)(k j:Fin (N+1)):ℝ :=
 dot k j (Tcol c s k) (Tcol c s j)+dot k j (Wcol c s k) (Wcol c s j)
private theorem gram_asc {N:ℕ} (c s:ℝ)(circle:c^2+s^2=1)(k j:Fin (N+1))(hle:k.val≤j.val):
 gram c s k j=if k=j then ((N:ℝ)+2)^2 else 0:=by
 by_cases h:k=j
 · subst j
   simp only[gram,dot_same,ite_true,eq_self,Tcol,Wcol]
   rw[band0 _ _ _ _ (hu k) (hv k) circle]
   unfold U V;ring
 · rw[if_neg h]; unfold gram
   by_cases h1:j.val=k.val+1
   · simp only[dot_one k j h1,Tcol,Wcol]
     have h1':(j.val:ℝ)=(k.val:ℝ)+1:=by exact_mod_cast h1
     have fu:U j=U k+1:=by unfold U; rw[h1']
     have fv:V j=V k-1:=by unfold V; rw[h1'];ring
     rw[fu,fv]
     apply band1 _ _ _ _ (hu k)
     linarith [hv j]
   · by_cases h2:j.val=k.val+2
     · simp only[dot_two k j h2,Tcol,Wcol]
       have h2':(j.val:ℝ)=(k.val:ℝ)+2:=by exact_mod_cast h2
       have fu:U j=U k+2:=by unfold U; rw[h2'];ring
       have fv:V j=V k-2:=by unfold V; rw[h2'];ring
       rw[fu,fv,band2]
     · have hk:k.val≠j.val:=fun he=>h (Fin.ext he)
       have hgt:k.val+2<j.val:=by omega
       simp only[dot_gt k j hgt,add_zero]
theorem gram_complete {N:ℕ} (c s:ℝ)(circle:c^2+s^2=1)(k j:Fin (N+1)):
 gram c s k j=if k=j then ((N:ℝ)+2)^2 else 0:=by
 rcases le_total k.val j.val with h|h
 · exact gram_asc c s circle k j h
 · calc gram c s k j = gram c s j k := by unfold gram;rw [dot_comm k j,dot_comm k j]
        _ = _ := by simpa only[eq_comm] using gram_asc c s circle j k h
#print axioms gram_complete
end
end SphereCert.SpinShell
