import SphericalDesigns.Interval.BlockClass313

namespace SphereCert.Support.Seed313.Endpoint.LastBlock
namespace AllBands

/-- L=t+1; lo,hi of the same parity are the frozen-order group; ep is one
of its endpoints, and center is the distinguished middle ring group. -/
structure Band where
  L : ℕ
  lo : ℕ
  hi : ℕ
  ep : ℕ
  center : ℕ
deriving Inhabited, DecidableEq
def finiteBand (b:Band) (q:ℕ) (paired east minus:Bool) : SignedFraction :=
  (List.range ((b.hi-b.lo)/2)).foldl
    (fun old i=>old.smaller (orderCoeff (b.lo+2+2*i) q paired east minus))
    (orderCoeff b.lo q paired east minus)

def select (b:Band) (g:GroupInfo) (w:RowTag):SignedFraction :=
  if w.group==b.center then ⟨1,1⟩ else finiteBand b g.q (g.r != 0) w.east (w.combo==.minus)

def rows (b:Band) (i:ℕ) (g:GroupInfo):List RowTag :=
  [false,true].flatMap fun east =>
  if i==b.center then
    (if b.L+b.hi≤g.q then [⟨i,east,.left⟩] else []) ++
    (if b.L+b.hi≤g.r then [⟨i,east,.right⟩] else [])
  else
    let ops:List Combo:=if g.r==0 then [.left] else [.plus,.minus]
    ops.filterMap fun op=>
      let s:RowTag:=⟨i,east,op⟩
      if (select b g s).n==0 then none else some s

def squaredWeight (b:Band) (g:GroupInfo) (w:RowTag):ℕ×ℕ :=
  let c:=select b g w
  let sc:=!w.east && b.ep != 0
  let ep:=if sc then b.ep else 1
  let lo:=if sc then b.lo else 1
  let (pop,factor):=match w.combo with
    | .left=>(g.q,1) | .right=>(g.r,1) | _=>(g.q,2)
  (c.n.natAbs*pop*lo^2,c.d*b.L^2*factor*ep^2)

def band313 : Band := ⟨314,293,313,313,82⟩

theorem specialized_band (q:ℕ) (p e k:Bool) : finiteBand band313 q p e k=bandCoeff q p e k := rfl
theorem specialized_rows (i:ℕ) (g:GroupInfo) : rows band313 i g=bandRows i g := rfl
theorem specialized_weight (g:GroupInfo) (w:RowTag):squaredWeight band313 g w=weightPayload g w := by
  cases w with | mk group east combo => cases east <;> rfl

theorem order_den_pos (m q:ℕ) (pair east minus:Bool) : 0<(orderCoeff m q pair east minus).d := by
  unfold orderCoeff
  dsimp only
  repeat' first | split | decide
  all_goals norm_num

theorem smaller_pos {a b:SignedFraction} (ha:0<a.d) (hb:0<b.d) : 0<(a.smaller b).d := by
  unfold SignedFraction.smaller;split <;> assumption
theorem minimumFold (f:ℕ→SignedFraction) (hf:∀i,0<(f i).d) (is:List ℕ)
    (a:SignedFraction) (ha:0<a.d) :
    let z:=is.foldl (fun old i=>old.smaller (f i)) a
    0<z.d ∧ z.value≤a.value ∧ ∀j∈is,z.value≤(f j).value := by
  induction is generalizing a with
  | nil=>simp [ha]
  | cons i is ih=>
    specialize ih (a.smaller (f i)) (smaller_pos ha (hf i))
    obtain ⟨p,h,rest⟩:=ih
    have e: (a.smaller (f i)).value=min a.value (f i).value := SignedFraction.smaller_value _ _ ha (hf i)
    rw[e] at h
    refine ⟨p,h.trans (min_le_left _ _),?_⟩
    intro j hj
    rcases List.mem_cons.mp hj with hj|hj
    · subst j;exact h.trans (min_le_right _ _)
    · exact rest j hj

/-- The frozen signed coefficient is genuinely a lower bound at every enumerated
order, even when the selected coefficient is negative. -/
theorem universal_row_minorant (b:Band) (q:ℕ) (pair east minus:Bool)
    (j:ℕ) (hj:j≤(b.hi-b.lo)/2) :
    (finiteBand b q pair east minus).value≤(orderCoeff (b.lo+2*j) q pair east minus).value := by
  have z:=minimumFold (fun i=>orderCoeff (b.lo+2+2*i) q pair east minus)
    (fun _=>order_den_pos _ _ _ _ _) (List.range ((b.hi-b.lo)/2))
    (orderCoeff b.lo q pair east minus) (order_den_pos _ _ _ _ _)
  cases j with
  | zero=>simpa [finiteBand] using z.2.1
  | succ j=>
    have := z.2.2 j (List.mem_range.mpr (by omega))
    simpa only [finiteBand,show b.lo+2*j.succ=b.lo+2+2*j by omega] using this
#print axioms universal_row_minorant
end AllBands
end SphereCert.Support.Seed313.Endpoint.LastBlock
