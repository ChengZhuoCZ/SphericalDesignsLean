import SphericalDesigns.Box954.CloudSeparation
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 700000
private lemma check40 :
 let r:=Transition.Geom.atRing (Transition.Geom.Tables.grid sourceIndex) (40:Fin 126)
 let m:=Transition.Geom.mass0 sourceIndex (40:Fin 126)
 (4/25:ℚ)<1/4+2*r.vl m-(r.zm m)^2:=by decide +kernel
/-- If the two longitudes of the exceptional group are chosen independently,
their raw angular spread suffices, even for coincident phases. This uses the
actual transition box at L=954, not an unproved continuation of the old one. -/
theorem exceptional_gap(j:Fin 504)(j40:(distIx j).val=40){X Y s:ℝ}
 (inside:(Transition.Geom.atRing (Transition.Geom.Tables.grid sourceIndex) (distIx j)).represented X Y)
 (shape:s^2=1/4+2*(Y/(mass j.val:ℝ))-(X/(mass j.val:ℝ))^2):
 4/5<954*|localPhi j (X/(mass j.val:ℝ)+s)-localPhi j (X/(mass j.val:ℝ)-s)|:=by
 let r:=Transition.Geom.atRing (Transition.Geom.Tables.grid sourceIndex) (distIx j)
 let m:=Transition.Geom.mass0 sourceIndex (distIx j)
 have ok:=Transition.Geom.Tables.all_grid sourceIndex (distIx j)
 have ⟨z,lo,_⟩:=Transition.Geom.Raw.normalize r ok inside (original_lower j) (original_top j)
 have hh:(4/25:ℝ)<1/4+2*(r.vl m:ℝ)-(r.zm m:ℝ)^2:=by
   have eq:distIx j=(40:Fin 126):=Fin.ext j40
   have a:=(Rat.cast_lt (K:=ℝ)).2 check40
   dsimp only[r,m];rw[eq];push_cast at a;exact a
 have sq:(X/(mass j.val:ℝ))^2≤(r.zm m:ℝ)^2:=by
   simpa only[sq_abs] using (sq_le_sq₀ (abs_nonneg _) ((abs_nonneg _).trans z)).2 z
 have big : (2/5:ℝ) < |s| := by
   by_contra! b;have:=sq_le_sq₀ (abs_nonneg s) (by norm_num : (0:ℝ)≤2/5) |>.2 b
   rw[sq_abs] at this;nlinarith only[shape,lo,sq,hh,this]
 have e:localPhi j (X/(mass j.val:ℝ)+s)-localPhi j (X/(mass j.val:ℝ)-s)=2*s/954:=by unfold localPhi phi;ring
 rw[e,abs_div,abs_mul,abs_of_pos (by norm_num:(0:ℝ)<2),abs_of_pos (by norm_num:(0:ℝ)<954)];linarith
theorem exceptional_separated(j:Fin 504)(j40:(distIx j).val=40){X Y s:ℝ}
 (inside:(Transition.Geom.atRing (Transition.Geom.Tables.grid sourceIndex) (distIx j)).represented X Y)
 (shape:s^2=1/4+2*(Y/(mass j.val:ℝ))-(X/(mass j.val:ℝ))^2)
 (x y:ℝ):
 2*((85:ℝ)/1000/954)<dist (latlon (localPhi j (X/(mass j.val:ℝ)+s)) x)
   (latlon (localPhi j (X/(mass j.val:ℝ)-s)) y):=by
 have wide:=exceptional_gap j j40 inside shape
 have actual:s^2=1/4+2*(if (distIx j).val=0 then ((X/(mass j.val:ℝ))^2-1/4)/2 else Y/(mass j.val:ℝ))-(X/(mass j.val:ℝ))^2:=by simpa only[if_neg (by omega:(distIx j).val≠0)] using shape
 have band:=(offsets_in_band j inside actual).le
 have l:=local_clear j ((abs_add_le (X/(mass j.val:ℝ)) s).trans band)
 have r:=local_clear j ((abs_sub (X/(mass j.val:ℝ)) s).trans band)
 apply lt_trans (by norm_num : 2*((85:ℝ)/1000/954)<2*((21:ℝ)/200/954))
 apply seed_latitude_margin 954 (by norm_num)
 · exact ⟨by linarith only[l.1],by linarith only[l.2]⟩
 · exact ⟨by linarith only[r.1],by linarith only[r.2]⟩
 · linarith only[wide]
#print axioms exceptional_gap
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
