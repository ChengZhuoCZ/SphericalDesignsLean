import SphericalDesigns.LatitudeMassRows
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
open Real Complex Finset SphereCert.Support BoxFFT
noncomputable section
set_option maxHeartbeats 1000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1024
/-- One finite row stores the 64 true scalar and interval jets. Candidate input
tables need not be trusted; equivalence is by iteration, not a floating oracle. -/
local instance : Inhabited ZBox := ⟨⟨0,0⟩⟩
local instance : Inhabited Box := ⟨zeroBox⟩
structure RowArrays where
 a:Array ZBox
 t:Array Box
def initA(q:ℕ)(si b d:ZBox):ZBox×ZBox×ZBox:=(b,d,first q si b d)
def advanceA(q:ℕ)(si:ZBox)(j:ℕ)(a:ZBox×ZBox×ZBox):ZBox×ZBox×ZBox:=(a.2.1,a.2.2,step q j si a.1 a.2.1 a.2.2)
def advanceT(q:ℕ)(si:ZBox)(j:ℕ)(v:Box×Box):Box×Box:=(Numeric.divided (Numeric.rot v.1) (j+2),Numeric.scale q si (Numeric.minus v.1 v.2))
def rows(k:ℤ)(v:ℚ):ℕ→RowArrays×(ZBox×ZBox×ZBox)×(Box×Box)
 | 0=>let e:=seed300 k v;let w:=reciprocal Q300 (argBox k v);(⟨#[],#[]⟩,initA Q300 w e.1 e.2,Numeric.run Q300 w (phase300 v) 0)
 | j+1=>let last:=rows k v j;let w:=reciprocal Q300 (argBox k v)
        (⟨last.1.a.push last.2.1.1,last.1.t.push last.2.2.2⟩,advanceA Q300 w j last.2.1,advanceT Q300 w j last.2.2)
theorem rows_eq(k:ℤ)(v:ℚ)(j:ℕ):
 let w:=reciprocal Q300 (argBox k v);let b:=seed300 k v
 (rows k v j).2.1=run Q300 w b.1 b.2 j ∧ (rows k v j).2.2=Numeric.run Q300 w (phase300 v) j:=by
 induction j with
 |zero=>exact ⟨rfl,rfl⟩
 |succ j ih=>simp only[rows,run,Numeric.run,advanceA,advanceT,ih.1,ih.2] <;>trivial
lemma asize(k:ℤ)(v:ℚ)(j:ℕ):(rows k v j).1.a.size=j ∧ (rows k v j).1.t.size=j:=by
 induction j with
 |zero=>exact ⟨rfl,rfl⟩
 |succ j ih=>simp[rows,ih.1,ih.2]
lemma last_push {α:Type}[Inhabited α](a:Array α)(x:α): (a.push x)[a.size]! =x:=by
 rw[getElem!_pos _ _ (by simp),Array.getElem_push_eq]
lemma prev_push {α:Type}[Inhabited α](a:Array α)(x:α){i:ℕ}(h:i<a.size):(a.push x)[i]! = a[i]!:=by
 rw[getElem!_pos (a.push x) i (by simp;omega),getElem!_pos a i h,Array.getElem_push_lt h]
theorem stored(k:ℤ)(v:ℚ){i j:ℕ}(h:i<j):
 (rows k v j).1.a[i]! =seedB k v i ∧ (rows k v j).1.t[i]! =seedT k v i:=by
 induction j with
 |zero=>omega
 |succ j ih=>
  have sa:=(asize k v j).1;have st:=(asize k v j).2
  dsimp only[rows]
  by_cases eq:i=j
  · subst i;have z:=rows_eq k v j
    have b1:=last_push (rows k v j).1.a (rows k v j).2.1.1
    have b2:=last_push (rows k v j).1.t (rows k v j).2.2.2
    rw[sa] at b1;rw[st] at b2;rw[b1,b2]
    exact ⟨congrArg Prod.fst z.1,congrArg Prod.snd z.2⟩
  · have lt:i<j:=by omega
    rw[prev_push _ _ (by omega:i<(rows k v j).1.a.size),prev_push _ _ (by omega:i<(rows k v j).1.t.size)]
    exact ih lt
#print axioms stored
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
