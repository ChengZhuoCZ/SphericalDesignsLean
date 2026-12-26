import SphericalDesigns.SeedGroups
namespace SphericalDesigns.Polar
open SphereCert.Geometry Real
noncomputable section

private def half (q:ℕ)(j:Fin q)(s:Bool):Fin (2*q):=
  ⟨2*j.val+(if s then 1 else 0),by cases s <;> simp <;> omega⟩
private lemma half_injective {q:ℕ}{j k:Fin q}{a b:Bool} (h:half q j a=half q k b):j=k ∧ a=b:=by
  have hh:=congrArg Fin.val h
  cases a <;> cases b <;> simp [half] at hh ⊢ <;> first | exact Fin.ext (by omega) | omega

private lemma same_poly (L:ℝ)(q:ℕ)(j k:Fin q)(ne:j≠k)(θ off:ℝ)(hL:0<L)(hs:(q:ℝ)<4*L*sin θ):
    2*((21:ℝ)/200/L)<dist (latlon θ (off+2*π*j/q)) (latlon θ (off+2*π*k/q)):=by
  have e (a:Fin q):off+π*(half q a false:ℝ)/q=off+2*π*a/q:=by
    simp [half];ring
  have p:=same_group_separated L q (half q j false) (half q k false)
    (fun h=>ne (half_injective h).1) off hL hs hs
  rw[e,e] at p
  exact lt_trans (by field_simp;norm_num :2*((21:ℝ)/200/L)<1/(2*L)) p

lemma seed_nopoles {t:ℕ}{gs:List Ring}(h:verifyGeometry t gs=true)(k:Fin gs.length)(v:RingIndex gs[k]):seedAngle gs[k] v∈Set.Icc 0 π:=by
  have s:=(verified_properties h).2.1 gs[k] (List.getElem_mem k.isLt)
  cases v with
  | inl x=>have b:=siteGood_sound (by omega) s.1; exact ⟨b.1.le,b.2.1.le⟩
  | inr x=>have b:=siteGood_sound (by omega) (s.2.resolve_left (by have:=x.isLt;omega));exact ⟨b.1.le,b.2.1.le⟩

lemma different_seed_groups {t:ℕ}{gs:List Ring}(h:verifyGeometry t gs=true)
    {i j:Fin gs.length}(w:i<j)(p:RingIndex gs[i])(q:RingIndex gs[j]):
    2*((21:ℝ)/200/((t+1:ℕ):ℝ))<dist (seedPoint gs ⟨i,p⟩) (seedPoint gs ⟨j,q⟩):=by
  let L:ℝ:=((t+1:ℕ):ℝ)
  have pos:0<L:=by dsimp[L];positivity
  have e:=before_group h w
  have b:=(bounds_between h i p).2
  have f:=(bounds_between h j q).1
  have a:1/(2*L) < |seedAngle gs[i] p-seedAngle gs[j] q|:=by
    have hp:0<1/(2*L):=by positivity
    have half:1/L=1/(2*L)+1/(2*L):=by field_simp;ring
    apply lt_of_lt_of_le _ (neg_le_abs _)
    change _+1/L<_ at e
    rw[half] at e
    linarith
  exact seed_latitude_margin L pos (seed_nopoles h i p) (seed_nopoles h j q) a

private lemma mixed_group {t:ℕ}{gs:List Ring}(h:verifyGeometry t gs=true)(i:Fin gs.length)
    (p:Fin gs[i].q)(q:Fin gs[i].r):
    2*((21:ℝ)/200/((t+1:ℕ):ℝ))<dist (seedPoint gs ⟨i,.inl p⟩) (seedPoint gs ⟨i,.inr q⟩):=by
  let g:=gs[i]
  let L:ℝ:=(t+1:ℕ)
  have pp:0<L:=by dsimp[L];positivity
  have nr:g.r≠0:=(Nat.zero_lt_of_lt q.isLt).ne'
  by_cases mid:i.val=gs.length/2
  · have pair:(g,gs.length/2)∈gs.zipIdx:=by rw[←mid];exact List.mk_mem_zipIdx_iff_getElem?.2 (by simp[g])
    have sep:=real_central_gap h g pair
    have g2:1/(2*L) < |seedAngle g (.inl p)-seedAngle g (.inr q)|:=by
      change _ < |((g.a:ℝ)/den)-((g.b:ℝ)/den)|
      apply lt_of_lt_of_le _ (neg_le_abs _)
      push_cast at sep;dsimp only[L];push_cast;linarith
    exact seed_latitude_margin L pp (seed_nopoles h i (.inl p)) (seed_nopoles h i (.inr q)) g2
  · have same:g.r=g.q:=((ring_sorted h i).resolve_left nr).2.resolve_left mid
    let q':Fin g.q:=⟨q.val,by rw[←same];exact q.isLt⟩
    have rr:=real_sites h g (List.getElem_mem i.isLt)
    have sr:(g.q:ℝ)<4*L*sin (g.b/den:ℝ):=by rw[←same];exact (rr.2.2 (Nat.pos_of_ne_zero nr)).2
    have cmp:=same_group_separated L g.q (half g.q p false) (half g.q q' true)
      (fun e=>by simpa using (half_injective e).2) (basePhase g i (gs.length/2)) pp rr.2.1 sr
    have ep:basePhase g i (gs.length/2)+π*(half g.q p false:ℝ)/g.q =
        seedPhase g i (gs.length/2) (.inl p):=by simp[half,seedPhase];ring
    have eq:basePhase g i (gs.length/2)+π*(half g.q q' true:ℝ)/g.q =
        seedPhase g i (gs.length/2) (.inr q):=by simp[half,seedPhase,mid,q',same];ring
    rw[ep,eq] at cmp
    exact lt_trans (by field_simp;norm_num:2*((21:ℝ)/200/L)<1/(2*L)) cmp

lemma same_seed_group {t:ℕ}{gs:List Ring}(h:verifyGeometry t gs=true)(i:Fin gs.length)
    (p q:RingIndex gs[i])(hne:p≠q):
    2*((21:ℝ)/200/((t+1:ℕ):ℝ))<dist (seedPoint gs ⟨i,p⟩) (seedPoint gs ⟨i,q⟩):=by
  let g:=gs[i]
  let L:ℝ:=(t+1:ℕ)
  have pp:0<L:=by dsimp[L];positivity
  have rr:=real_sites h g (List.getElem_mem i.isLt)
  cases p with
  | inl x=>cases q with
    | inl y=>exact same_poly L g.q x y (fun e=>hne (congrArg Sum.inl e)) _ _ pp rr.2.1
    | inr y=>exact mixed_group h i x y
  | inr x=>cases q with
    | inl y=>rw[dist_comm];exact mixed_group h i y x
    | inr y=>
      have ne:x≠y:=fun e=>hne (congrArg Sum.inr e)
      have gt:0<g.r:=Nat.zero_lt_of_lt x.isLt
      have sr:=(rr.2.2 gt).2
      by_cases m:i.val=gs.length/2
      · simpa only [seedPoint,seedAngle,seedPhase,if_pos m,zero_add] using (same_poly L g.r x y ne ((g.b:ℝ)/den) 0 pp sr)
      · simpa only [seedPoint,seedAngle,seedPhase,if_neg m] using (same_poly L g.r x y ne ((g.b:ℝ)/den) (basePhase g i (gs.length/2)+π/g.q) pp sr)

/-- An actual original cloud has enough Euclidean chord separation for every
pair of sites, including members of a staggered pair and the unequal equatorial
pair. This protects injectivity under the manuscript's full correction radius. -/
theorem verified_seed_margin {t:ℕ}{gs:List Ring}(h:verifyGeometry t gs=true)(a b:SeedIndex gs)(neq:a≠b):
    2*((21:ℝ)/200/((t+1:ℕ):ℝ))<dist (seedPoint gs a) (seedPoint gs b):=by
  obtain ⟨i,p⟩:=a;obtain ⟨j,q⟩:=b
  rcases lt_trichotomy i j with l|e|r
  · exact different_seed_groups h l p q
  · subst j;exact same_seed_group h i p q (fun w=>neq (congrArg (Sigma.mk i) w))
  · rw[dist_comm];exact different_seed_groups h r q p

end
end SphericalDesigns.Polar
