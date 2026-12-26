import SphericalDesigns.Arc.Endpoints
import SphericalDesigns.Arc.Tariff

/-! Population ranges per polygon. The integer mass is divided by two
exactly, with a possible one-unit change at level forty. -/
namespace SphericalDesigns.Construction.Arc
open Real Low SphericalDesigns.Mask.Tail
set_option maxHeartbeats 1200000
set_option maxRecDepth 8192

def qLo (d : ℕ) := if d = 0 then 13 else
  if d = 40 then (limits d).lo/2 else ((limits d).lo+1)/2
def qHi (d : ℕ) := if d = 0 then 13 else
  if d = 40 then ((limits d).hi+1)/2 else (limits d).hi/2

def quantity (d q : ℕ) := if d = 0 then 2*q else 4*q
def ordinary (n : ℕ) (south : Bool) (d : ℕ) := levelN n (site n south d)

variable {L n d : ℕ} {i : Fin 26}

lemma ordinary_small (hn : 528 ≤ n) (hd : d < 214) (south : Bool) :
    ordinary n south d = d := by
  rw [ordinary,site_level (by omega),levelN,min_eq_left (by omega)]

lemma ordinary_ne (hn : 528 ≤ n) (hd : d < 304) (south : Bool) :
    (ordinary n south d = 0 ↔ d = 0) ∧ (ordinary n south d = 40 ↔ d = 40) := by
  rw [ordinary,site_level (by omega),levelN]
  omega

theorem populations (g : Counts.Grid L n i) (hi : i.val < 25) (big : 1000 ≤ L)
    (hd : d < 304) (south : Bool) :
    let j := site n south d
    let q := Counts.q L n i j
    let p := Counts.p L n i j
    (qLo d ≤ q ∧ q ≤ qHi d) ∧ (d = 40 → qLo d ≤ p ∧ p ≤ qHi d) ∧
      (d ≠ 0 → d ≠ 40 → p = q) := by
  have hn := size_n g big
  have dn : d < n := by omega
  obtain ⟨l,u,_⟩ := masses g hi big hd south
  have jn := site_lt dn south
  have eq := Counts.split_sum L n i (site n south d)
  obtain ⟨a,b⟩ := g.sizes jn
  have el := ordinary_ne hn hd south
  unfold ordinary at el
  dsimp only
  by_cases h : d = 0
  · obtain ⟨q,p⟩ := a (el.1.mpr h)
    rw [q];simp [qLo,qHi,h]
  have ne : levelN n (site n south d) ≠ 0 := mt el.1.mp h
  obtain ⟨_,f,v,_⟩ := b ne
  have reg : d ≠ 40 → Counts.p L n i (site n south d) = Counts.q L n i (site n south d) :=
    fun t => g.counts.paired _ jn ne (mt el.2.mp t)
  by_cases h40 : d = 40
  · rw [qLo,qHi,if_neg h,if_neg h,if_pos h40,if_pos h40]
    omega
  · rw [qLo,qHi,if_neg h,if_neg h,if_neg h40,if_neg h40]
    have := reg h40
    omega

lemma pair_mass (g : Counts.Grid L n i) (hi : i.val < 25) (big : 1000 ≤ L)
    (hd : d < 304) (l : 45 ≤ d) (south : Bool) :
    let j := site n south d
    4*(Counts.q L n i j:ℝ) = 2*(Counts.mass L n i j:ℝ) := by
  intro j
  have h : Counts.p L n i j = Counts.q L n i j :=
    (populations g hi big hd south).2.2 (by omega) (by omega)
  rw [←Counts.split_sum,h,Nat.cast_add]
  ring

end SphericalDesigns.Construction.Arc

