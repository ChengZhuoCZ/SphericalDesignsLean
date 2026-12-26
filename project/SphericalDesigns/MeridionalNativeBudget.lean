import SphericalDesigns.MeridionalRepresentation
namespace SphericalDesigns.Construction.MeridianFourier
open Set Real MeasureTheory Transition Polar
noncomputable section
/-- The corrected paper’s p.27 polar/central budget for either genuine
order-(m+1) tangential harmonic channel from m+1 through m+k+1.
No Fourier representation, Taylor jet, or upper derivative bound is assumed. -/
theorem actual_native_budget (east:Bool)(m k L:ℕ)(v:Fin (k+1)→ℝ)
    (hl:950≤L)(band:(m+1)+k<L)(i:Fin 4)(order:poleOrd i≤m):
    let U:=if east then nativeEast m k v L else nativeNorth m k v L
    let f:=fun y=>U y^2;let P:=π*L;let a:=polarLimit L i
    let w:=fun y=>PolarSampling.weight L y*f y
    (∫y in 0..P,f y)≤(poleCost i:ℝ)*((∫y in 0..a,w y)+(∫y in P-a..P,w y))+
       (centralCost i:ℝ)*(∫y in a..P-a,w y):=by
  let U:=if east then nativeEast m k v L else nativeNorth m k v L
  have lp:0<(L:ℝ):=by exact_mod_cast (show 0<L by omega)
  have rp:sin (π*L/L)=0:=by rw[mul_div_cancel_right₀ _ lp.ne',sin_pi]
  have z:∀j<poleOrd i,iteratedDeriv j U 0=0 ∧ iteratedDeriv j U (π*L)=0:=by
    intro j je
    have h:j<m:=lt_of_lt_of_le je order
    cases east
    · exact ⟨vanish_native_north m k j v lp (by simp) h,vanish_native_north m k j v lp rp h⟩
    · exact ⟨vanish_native_east m k j v L 0 (by simp) h,vanish_native_east m k j v L _ rp h⟩
  have rep:∃(b:Bool)(A:ℕ→ℝ),(b=true→A 0=0) ∧ U=profile b L L A:=by
    cases east
    · exact ⟨_,physical_representation (north_in_band m k v) band⟩
    · exact ⟨_,physical_representation (east_in_band m k v) (by omega :m+k<L)⟩
  obtain ⟨b,A,z0,e⟩:=rep
  have h:=fourier_budget b L hl A z0 i (by simpa only[←e] using z)
  simpa only[←e,U] using h
end
end SphericalDesigns.Construction.MeridianFourier
