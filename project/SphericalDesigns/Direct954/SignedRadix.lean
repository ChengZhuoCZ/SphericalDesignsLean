import Mathlib.Tactic
namespace SphereCert.Radix
set_option maxHeartbeats 650000
def pack (B:ℤ) : List ℤ→ℤ
 | []=>0
 | a::t=>a+B*pack B t
def digit (H z:ℤ):ℤ:=(z+H)%(2*H)-H
def tail (H z:ℤ):ℤ:=(z+H)/(2*H)
def digits (H:ℤ) (n:Nat) (z:ℤ):List ℤ:=
 match n with | 0=>[] | n+1=>digit H z::digits H n (tail H z)
def rowL1 (H:ℤ) (n:Nat) (z:ℤ):Nat:=
 match n with | 0=>0 | n+1=>(digit H z).natAbs+rowL1 H n (tail H z)
theorem recursiveL1 (H z:ℤ) (n:Nat):rowL1 H n z=((digits H n z).map Int.natAbs).sum:=by
  induction n generalizing z with
  | zero=>rfl
  | succ n ih=>simp [digits,rowL1,ih]
theorem head_tail (H a t:ℤ) (hp:0<H) (ha:-H≤a) (hb:a<H):
    digit H (a+2*H*t)=a ∧ tail H (a+2*H*t)=t:=by
  have h1:0≤a+H:=by omega
  have h2:a+H<2*H:=by omega
  have hn:2*H≠0:=by omega
  have hz:a+2*H*t+H=(a+H)+(2*H)*t:=by ring
  constructor
  · simp [digit,hz,Int.add_mul_emod_self_left,Int.emod_eq_of_lt h1 h2]
  · simp [tail,hz,Int.add_mul_ediv_left _ _ hn,Int.ediv_eq_zero_of_lt h1 h2]
theorem digits_pack (H:ℤ) (hp:0<H) (ds:List ℤ) (hd:∀v∈ds,-H≤v ∧ v<H):
    digits H ds.length (pack (2*H) ds)=ds:=by
  induction ds with
  | nil=>rfl
  | cons a t ih=>
    have h:=head_tail H a (pack (2*H) t) hp (hd _ (by simp)).1 (hd _ (by simp)).2
    simp only [List.length_cons,pack,digits,h.1,h.2,List.cons.injEq,true_and]
    exact ih (fun v hv=>hd v (by simp [hv]))
theorem map_zero {α:Type} (B:ℤ) (js:List α):pack B (js.map (fun _=>0))=0:=by
  induction js with | nil=>rfl | cons j js ih=>simp only [List.map_cons,pack,ih,mul_zero,zero_add]
theorem map_add {α:Type} (B:ℤ) (js:List α) (f g:α→ℤ):
  pack B (js.map (fun j=>f j+g j))=pack B (js.map f)+pack B (js.map g):=by
  induction js with | nil=>simp [pack] | cons j js ih=>simp only [List.map_cons,pack,ih];ring
theorem map_mul {α:Type} (B z:ℤ) (js:List α) (f:α→ℤ):
  pack B (js.map (fun j=>z*f j))=z*pack B (js.map f):=by
  induction js with | nil=>simp[pack] | cons j js ih=>simp only [List.map_cons,pack,ih];ring
/-- Pack an arbitrary signed linear combination. Use w[r] = ε_r a[r,j] for the
Gram rows, -K[j,r] for the Cholesky correction, and a single diagonal shift. -/
theorem pack_linear {α β:Type} (B:ℤ) (js:List α) (rs:List β) (w:β→ℤ) (a:β→α→ℤ):
  pack B (js.map (fun j=>(rs.map (fun r=>w r*a r j)).sum))=
    (rs.map (fun r=>w r*pack B (js.map (a r)))).sum:=by
  induction rs with
  | nil=>simpa only [List.map_nil,List.sum_nil] using map_zero B js
  | cons r rs ih=>simp only [List.map_cons,List.sum_cons,map_add,map_mul,ih]
/-- The deterministic checker can compute the L¹ row norm without allocating
d independent dot products. Its claim is about the actual signed integer residual. -/
theorem packed_l1_eq {α β:Type} (H:ℤ) (hp:0<H) (js:List α) (rs:List β)
    (w:β→ℤ) (a:β→α→ℤ)
    (hb:∀j∈js, let x:=(rs.map (fun r=>w r*a r j)).sum;-H≤x ∧ x<H):
  rowL1 H js.length ((rs.map (fun r=>w r*pack (2*H) (js.map (a r)))).sum)=
    (js.map (fun j=>((rs.map (fun r=>w r*a r j)).sum).natAbs)).sum:=by
  rw [←pack_linear,recursiveL1]
  let d:=js.map (fun j=>(rs.map (fun r=>w r*a r j)).sum)
  have dl:d.length=js.length:=by simp[d]
  have dh:∀v∈d,-H≤v ∧ v<H:=by
    intro v hv;obtain ⟨j,hj,rfl⟩:=List.mem_map.mp hv
    exact hb j hj
  change ((digits H js.length (pack (2*H) d)).map Int.natAbs).sum=_
  rw[←dl,digits_pack H hp d dh]
  simp [d,List.map_map,Function.comp_def]
#print axioms digits_pack
#print axioms pack_linear
#print axioms packed_l1_eq
end SphereCert.Radix
