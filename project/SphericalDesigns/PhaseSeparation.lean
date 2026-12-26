import SphericalDesigns.FiniteSeparation
namespace SphericalDesigns.Polar
noncomputable section
open Real
/-- Jordan's inequality, applied to the shorter arc rather than treating
an angular separation as a Euclidean distance. Periodized only once here. -/
lemma semicircle_sine (q x:ℝ) (hq:0<q) (hx:1≤x) (hxq:x≤q):
    1/q≤|sin (π*x/(2*q))| := by
  have x0:0≤x:=by linarith
  have a : 0≤π*x/(2*q):=by positivity
  have b : π*x/(2*q)≤π/2:=by
    apply (div_le_iff₀ (by positivity : 0<2*q)).mpr
    calc π*x≤π*q:=mul_le_mul_of_nonneg_left hxq pi_pos.le
         _=π/2*(2*q):=by ring
  have h:=mul_abs_le_abs_sin (by simpa [abs_of_nonneg a] using b : |π*x/(2*q)|≤π/2)
  rw[abs_of_nonneg a] at h
  calc 1/q≤x/q:=(div_le_div_iff_of_pos_right hq).mpr hx
       _=2/π*(π*x/(2*q)):=by field_simp
       _≤_:=h

theorem phase_gap (q:ℕ) (i j:Fin (2*q)) (h:i≠j) (offset:ℝ) :
    1/(q:ℝ)≤ |sin (((offset+π*i/q)-(offset+π*j/q))/2)| := by
  have hn : 0<q:=by have:=i.isLt;omega
  have hq : (0:ℝ)<q:=by exact_mod_cast hn
  have hh (k:ℕ) (hk:0<k) (hkq:k<2*q):
    1/(q:ℝ)≤|sin (π*(k:ℝ)/(2*q))|:=by
    by_cases b:k≤q
    · exact semicircle_sine _ _ hq (by exact_mod_cast hk) (by exact_mod_cast b)
    · let u:=2*q-k
      have hu:0<u:=by dsimp[u];omega
      have huq:u≤q:=by dsimp[u];omega
      have e:(u:ℝ)=2*(q:ℝ)-k:=by dsimp[u];rw[Nat.cast_sub (by omega)];push_cast;rfl
      have d:π*(u:ℝ)/(2*q)=π-(π*k/(2*q)):=by rw[e];field_simp <;> ring
      have a:=semicircle_sine _ _ hq (by exact_mod_cast hu : 1≤(u:ℝ)) (by exact_mod_cast huq)
      simpa only[d,sin_pi_sub] using a
  have ei:=i.isLt;have ej:=j.isLt
  rcases lt_or_gt_of_ne (show i.val≠j.val from fun e=>h (Fin.ext e)) with lo|hi
  · have hh' := hh (j.val-i.val) (by omega) (by omega)
    rw[Nat.cast_sub lo.le] at hh'
    have neg : ((offset+π*i/q)-(offset+π*j/q))/2= -(π*((j:ℝ)-i)/(2*q)):=by ring
    rwa[neg,sin_neg,abs_neg]
  · have hh' := hh (i.val-j.val) (by omega) (by omega)
    rw[Nat.cast_sub hi.le] at hh'
    rwa[show ((offset+π*i/q)-(offset+π*j/q))/2=π*((i:ℝ)-j)/(2*q) by ring]

/-- Genuine original points of a single ordinary group (including its staggered
subrings). Both phases are represented by the even/odd positions on the
same 2q longitude grid. -/
theorem same_group_separated (L:ℝ) {θ η:ℝ} (q:ℕ) (i j:Fin (2*q)) (h:i≠j) (offset:ℝ)
    (hL:0<L) (ht:(q:ℝ)<4*L*sin θ) (he:(q:ℝ)<4*L*sin η) :
    1/(2*L) < dist (latlon θ (offset+π*i/q)) (latlon η (offset+π*j/q)) := by
  exact seed_longitude_margin L _ hL (by exact_mod_cast (show 0<q by have:=i.isLt;omega))
    ht he (phase_gap q i j h offset)
end
end SphericalDesigns.Polar
