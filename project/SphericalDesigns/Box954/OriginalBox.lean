import SphericalDesigns.Box954.PhysicalAssembly
import SphericalDesigns.Box954.CanonicalTrial
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset Set Transition.Geom Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 1300000
theorem inside_chart_of_original(q:Params)
 (h:∀j:Fin 504,(atRing (Tables.grid sourceIndex) (distIx j)).represented (q true j) (q false j)):
 q∈chartCell:=by
 have limits(r:Raw)(x y:ℝ)(v:r.represented x y):
    ((r.xl:ℝ)/10^6≤x ∧ x≤(r.xu:ℝ)/10^6) ∧ ((r.yl:ℝ)/10^6≤y ∧ y≤(r.yu:ℝ)/10^6):=by
   rcases v with ⟨u₁,u₂,u₃,u₄⟩
   have z:(0:ℝ)<10^6:=by norm_num
   exact ⟨⟨(div_le_iff₀ z).2 (by rwa[mul_comm]),(le_div_iff₀ z).2 (by rwa[mul_comm])⟩,
    ⟨(div_le_iff₀ z).2 (by rwa[mul_comm]),(le_div_iff₀ z).2 (by rwa[mul_comm])⟩⟩
 have bound(c:Bool)(j:Fin 504):lowParams c j≤q c j ∧ q c j≤highParams c j:=by
  have v:=limits _ _ _ (h j)
  cases c
  · change ((rangeB 1 (distIx j).val).1:ℝ)≤_ ∧ _≤((rangeB 1 (distIx j).val).2:ℝ)
    simp only[rangeB,physical_raw_bounds,show ((1:Nat)==0)=false by decide,Bool.false_eq_true,↓reduceIte,
      Rat.cast_div,Rat.cast_intCast,Rat.cast_pow,Rat.cast_ofNat]
    exact v.2
  · change ((rangeB 0 (distIx j).val).1:ℝ)≤_ ∧ _≤((rangeB 0 (distIx j).val).2:ℝ)
    simp only[rangeB,physical_raw_bounds,beq_self_eq_true,↓reduceIte,
      Rat.cast_div,Rat.cast_intCast,Rat.cast_pow,Rat.cast_ofNat]
    exact v.1
 exact ⟨fun c j=>(bound c j).1,fun c j=>(bound c j).2⟩
theorem chart_fixed_of_map(F:chartCell→Params)(h:∀c j,Continuous (fun q=>F q c j))
 (inside:∀q (j:Fin 504),(atRing (Tables.grid sourceIndex) (distIx j)).represented (F q true j) (F q false j)):
 ∃q:chartCell,∀c j,F q c j=q.val c j:=by
 have cin:Continuous F:=continuous_pi (fun c=>continuous_pi (fun j=>h c j))
 let g:C(chartCell,chartCell):=⟨fun q=>⟨F q,inside_chart_of_original _ (inside q)⟩,cin.subtype_mk _⟩
 obtain ⟨q,fixed⟩:=brouwer_fixed_point chartCell chart_convex chart_compact chart_nonempty g
 have eq:F q=q.val:=congrArg Subtype.val fixed
 exact ⟨q,fun c j=>congrFun (congrFun eq c) j⟩
#print axioms chart_fixed_of_map
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
