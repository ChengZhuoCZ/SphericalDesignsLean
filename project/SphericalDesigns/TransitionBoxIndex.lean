import SphericalDesigns.TransitionBoxes
namespace SphericalDesigns.Construction.Transition.Geom
def mass0 (k:Fin 26)(d:Fin 126):ℤ:=
  if d.val<21 then ((Mass.originalMassRows[k.val]!).getD d.val 0:ℕ) else integerLow d
def defaultRaw:Raw:=⟨0,0,0,0⟩
def atRing (data:Array Raw)(d:Fin 126):Raw:=data[d.val]?.getD defaultRaw
def imageFits (r b:Raw)(d:ℕ):Prop:=
   100*r.xl < b.xl ∧ b.xl≤b.xu ∧ b.xu < 100*r.xu ∧
   (if d=0 then b.yl=0 ∧ b.yu=0 ∧ r.yl=0 ∧ r.yu=0 else
     100*r.yl < b.yl ∧ b.yl≤b.yu ∧ b.yu < 100*r.yu)
instance (r b:Raw)(d:ℕ): Decidable (imageFits r b d) := by unfold imageFits; infer_instance
theorem image_in_box (r b:Raw){d:ℕ}(h:imageFits r b d){X Y:ℝ}
    (hx:(b.xl:ℝ)≤10^8*X ∧ 10^8*X≤(b.xu:ℝ))
    (hy:(b.yl:ℝ)≤10^8*Y ∧ 10^8*Y≤(b.yu:ℝ)) : r.represented X Y:=by
  rcases h with ⟨lx,_,ux,yy⟩
  have A:(100:ℝ)*r.xl<b.xl:=by exact_mod_cast lx
  have B:(b.xu:ℝ)<100*r.xu:=by exact_mod_cast ux
  have C : (100:ℤ)*r.yl≤b.yl ∧ b.yu≤100*r.yu:=by
    split at yy
    · omega
    · omega
  have F:(100:ℝ)*r.yl≤b.yl:=by exact_mod_cast C.1
  have G:(b.yu:ℝ)≤100*r.yu:=by exact_mod_cast C.2
  obtain ⟨f,g⟩:=hx;obtain ⟨j,k⟩:=hy
  constructor <;> [skip;constructor <;> [skip;constructor]] <;> linarith
end SphericalDesigns.Construction.Transition.Geom
