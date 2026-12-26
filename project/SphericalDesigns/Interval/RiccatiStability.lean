import Mathlib.Tactic

namespace SphereCert.Support
noncomputable def phi (a b x h:ℝ) := b/(x-a*h)

/-- The hyperbolic (increasing) branch never divides by a possible zero:
0<b<=x/2 and 0<=a<=b imply every denominator is at least b. -/
theorem preDen {a b x h:ℝ} (ha:0≤a) (hab:a≤b) (h2:2*b≤x) (hh:h≤1) :
    b≤x-a*h := by
  have h := mul_le_mul_of_nonneg_left hh ha
  linarith

theorem phi_maps {a b x h:ℝ} (ha:0≤a) (hab:a≤b) (hb:0<b)
    (h2:2*b≤x) (hh:h≤1) : 0 < phi a b x h ∧ phi a b x h≤1 := by
  have d:=preDen ha hab h2 hh
  exact ⟨div_pos hb (hb.trans_le d), (div_le_one (hb.trans_le d)).2 d⟩

theorem phi_nonexpansive {a b x h k:ℝ} (ha:0≤a) (hab:a≤b) (hb:0<b)
    (h2:2*b≤x) (hh:h≤1) (hk:k≤1) :
    |phi a b x h - phi a b x k| ≤ |h-k| := by
  have d:=preDen ha hab h2 hh
  have e:=preDen ha hab h2 hk
  have dp:=hb.trans_le d
  have ep:=hb.trans_le e
  have cpos:0<(x-a*h)*(x-a*k):=mul_pos dp ep
  have α : a*b ≤(x-a*h)*(x-a*k) :=
    (mul_le_mul_of_nonneg_right hab hb.le).trans (mul_le_mul d e hb.le dp.le)
  have eq : phi a b x h - phi a b x k = (a*b*(h-k))/((x-a*h)*(x-a*k)) := by
    unfold phi;field_simp [dp.ne',ep.ne'];ring
  rw[eq,abs_div,abs_mul,abs_of_nonneg (mul_nonneg ha hb.le),abs_of_pos cpos]
  apply (div_le_iff₀ cpos).2
  simpa [mul_comm] using mul_le_mul_of_nonneg_right α (abs_nonneg (h-k))

/-- If the first two consecutive exact modes have the stated positive ratio, then so
does the next positive mode. Never use the formula after the turning threshold. -/
theorem forward_ratio {a b x u v:ℝ} (ha:0≤a) (hab:a≤b) (hb:0<b)
    (h2:2*b≤x) (hv:0<v) (hu:0≤u) (huv:u≤v):
    let w:=(x*v-a*u)/b
    v≤w ∧ v/w=phi a b x (u/v) := by
  have hh:u/v≤1 := (div_le_one hv).2 huv
  have d:=preDen ha hab h2 hh
  have dpos:=hb.trans_le d
  have eq : x*v-a*u=(x-a*(u/v))*v := by field_simp[hv.ne']
  have wpos : 0<x*v-a*u := by rw[eq];exact mul_pos dpos hv
  dsimp
  constructor
  · apply (le_div_iff₀ hb).2
    simpa [eq,mul_comm] using mul_le_mul_of_nonneg_right d hv.le
  · unfold phi
    field_simp [hv.ne',hb.ne',wpos.ne',dpos.ne']
    <;>ring

#print axioms phi_nonexpansive
#print axioms forward_ratio
end SphereCert.Support
