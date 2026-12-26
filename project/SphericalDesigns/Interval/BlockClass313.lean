import SphericalDesigns.Interval.AllSites313Base

namespace SphereCert.Support.Seed313.Endpoint.LastBlock

structure GroupInfo where
  q : ℕ
  r : ℕ
  angleLeft : ℕ
  angleRight : ℕ
deriving Inhabited, DecidableEq, Repr
inductive Combo
  | left | right | plus | minus
deriving Inhabited, DecidableEq, Repr
structure RowTag where
  group : ℕ
  east : Bool
  combo : Combo
deriving Inhabited, DecidableEq, Repr
structure SignedFraction where
  n : ℤ
  d : ℕ
deriving Inhabited, DecidableEq, Repr
def SignedFraction.smaller (a b:SignedFraction) : SignedFraction :=
  if a.n*(b.d:ℤ)≤b.n*(a.d:ℤ) then a else b
noncomputable def SignedFraction.value (a:SignedFraction):ℝ:=a.n/(a.d:ℝ)
theorem SignedFraction.smaller_value (a b:SignedFraction) (ha:0<a.d) (hb:0<b.d) :
    (a.smaller b).value=min a.value b.value := by
  have ap:(0:ℝ)<a.d:=by exact_mod_cast ha
  have bp:(0:ℝ)<b.d:=by exact_mod_cast hb
  by_cases h:a.n*(b.d:ℤ)≤b.n*(a.d:ℤ)
  · have hh:(a.n:ℝ)*b.d≤(b.n:ℝ)*a.d:=by exact_mod_cast h
    simp [smaller,h,min_eq_left ((div_le_div_iff₀ ap bp).2 hh),value]
  · have hh:(b.n:ℝ)*a.d≤(a.n:ℝ)*b.d:=by exact_mod_cast (le_of_lt (lt_of_not_ge h))
    simp [smaller,h,min_eq_right ((div_le_div_iff₀ bp ap).2 hh),value]

/-- Paper's exact signed lower coefficients before integer center rounding. r=0
on the east component discards the row. These are the manuscript's decimal
constants expressed as fractions, not converted from a floating-point buffer. -/
def orderCoeff (m q:ℕ) (paired east minus:Bool) : SignedFraction :=
  let r:=min (m%q) ((q-m%q)%q)
  let near:= (2*m+q)/(2*q)
  let cost:ℕ :=120*(max 1 (near-1))^2
  if east && r==0 then ⟨0,1⟩
  else if !paired || 100*r≤(if q==15 then 19 else 22)*q then
    if m==r then ⟨3,5⟩
    else if m==q-r || m==q+r then ⟨-15,4⟩ else ⟨-(3*(cost:ℤ)),2⟩
  else
    let den:=if east then 200 else 100
    if m==r || m==q-r then
      if minus then ⟨-(27*26), (den-27)*25⟩ else ⟨27,den⟩
    else ⟨-(27*(cost:ℤ)),den-27⟩

def bandCoeff (q:ℕ) (paired east minus:Bool) : SignedFraction :=
  (List.range 10).foldl
    (fun old i=> old.smaller (orderCoeff (295+2*i) q paired east minus))
    (orderCoeff 293 q paired east minus)

def selectedCoeff (g:GroupInfo) (w:RowTag):SignedFraction :=
  if w.group==82 then ⟨1,1⟩ else bandCoeff g.q (g.r != 0) w.east (w.combo==.minus)

def bandRows (i:ℕ) (g:GroupInfo):List RowTag :=
  [false,true].flatMap fun east =>
  if i==82 then
    (if 627≤g.q then [⟨i,east,.left⟩] else []) ++
    (if 627≤g.r then [⟨i,east,.right⟩] else [])
  else
    let ops:List Combo:=if g.r==0 then [.left] else [.plus,.minus]
    ops.filterMap fun op=>
      let s:RowTag:=⟨i,east,op⟩
      if (selectedCoeff g s).n==0 then none else some s
def allBandRows (groups:List GroupInfo): List RowTag :=
  groups.zipIdx.flatMap fun (g,i)=>bandRows i g

def weightPayload (g:GroupInfo) (w:RowTag) : ℕ×ℕ :=
  let c:=selectedCoeff g w
  let ep:=if w.east then 1 else 313
  let lo:=if w.east then 1 else 293
  let (pop,factor):=match w.combo with
    | .left=>(g.q,1) | .right=>(g.r,1) | _=>(g.q,2)
  (c.n.natAbs*pop*lo^2, c.d*314^2*factor*ep^2)
def weightSlot (g:GroupInfo) (w:RowTag) (lh:ℕ×ℕ) : SqrtSlot :=
  let z:=weightPayload g w
  ⟨z.1,z.2,lh.1,lh.2⟩

def comboBox (t:Combo) (l r:ZBox):ZBox:=match t with
  | .left=>l | .right=>r | .plus=>plusB l r | .minus=>plusB l (negB r)
def comboReal (t:Combo) (l r:ℝ):ℝ:=match t with
  | .left=>l | .right=>r | .plus=>l+r | .minus=>l-r

theorem comboSound {s:ℤ} (t:Combo) {l r:ZBox} {x y:ℝ} (hx:l.Holds s x) (hy:r.Holds s y) :
    (comboBox t l r).Holds s (comboReal t x y) := by
  cases t with
  | left=>exact hx
  | right=>exact hy
  | plus=>exact plusB_sound hx hy
  | minus=>simpa [comboBox,comboReal,sub_eq_add_neg] using plusB_sound hx (negB_sound hy)
#print axioms SignedFraction.smaller_value
end SphereCert.Support.Seed313.Endpoint.LastBlock
