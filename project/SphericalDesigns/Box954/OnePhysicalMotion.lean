import SphericalDesigns.Box954.GeodesicConnection
import SphericalDesigns.Box954.Populations
import SphericalDesigns.Box954.Clearance
open scoped RealInnerProductSpace
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1200000
/-- A genuine single polygon carries a single tangent vector per vertex,
not independent motion terms for separate moments. Its signed meridional
component has zero mean on THIS polygon. -/
structure Ring (N:ℕ)(θ:ℝ) where
 p:Fin N→Sphere2
 w:Fin N→Ambient
 orth:∀i,⟪(p i).val,w i⟫=0
 height:∀i,(p i).val 2=cos θ
 u:Fin N→ℝ
 vertical:∀i,w i 2= -(u i/954)*sin θ
 component:∀i,|u i| ≤ 954*‖w i‖
 mean:∑i,u i=0
def Ring.R{N θ}(G:Ring N θ)(i:Fin N):ℝ:=954*‖G.w i‖
def Ring.power{N θ}(G:Ring N θ):ℝ:=∑i,(G.R i)^2
def Ring.δ{N θ}(G:Ring N θ)(i:Fin N):ℝ:=
 954*(arccos ((exponential (G.p i) (G.w i) (G.orth i)).val 2)-θ)
lemma Ring.power_nonneg{N θ}(G:Ring N θ):0 ≤ G.power:=Finset.sum_nonneg (fun _ _=>sq_nonneg _)
lemma Ring.small{N θ}(G:Ring N θ)(e:G.power ≤ (85/1000:ℝ)^2)(i:Fin N):
 G.R i ≤ 85/1000:=by
 have t:(G.R i)^2 ≤ G.power:=single_le_sum (f:=fun i=>(G.R i)^2) (fun _ _=>sq_nonneg _) (mem_univ i)
 nlinarith only[t,e,sq_nonneg (G.R i-85/1000)]
theorem Ring.drift{N θ}(G:Ring N θ)(l:43/10 ≤ 954*θ)(h:43/10 ≤ 954*(π-θ))
 (e:G.power ≤ (85/1000:ℝ)^2):
 (∀i,|G.δ i| ≤ G.R i)  ∧  (∑i,(G.δ i)^2) ≤ G.power  ∧  |∑i,G.δ i| ≤ 13/100*G.power:=by
 have pp(i:Fin N):|G.δ i-G.u i| ≤ 13/100*(G.R i)^2  ∧  |G.δ i| ≤ G.R i:=
   physical_exponential_drift (G.p i) (G.w i) (G.orth i) (by norm_num:950 ≤ (954:ℝ))
      (by unfold Ring.R;positivity) (G.small e i) l h (G.height i) (by unfold Ring.R;ring) (G.vertical i) (G.component i)
 refine ⟨fun i=>(pp i).2,sum_le_sum (fun i _=>?_),polygon_drift G.δ G.u G.R G.mean (fun i=>(pp i).1)⟩
 simpa only[sq_abs] using pow_le_pow_left₀ (abs_nonneg _) (pp i).2 2
def phi(j:Fin 504)(x:ℝ):ℝ:=(((j.val:ℝ)+3/4)*(2*π*954/1009)+x)/954

theorem actual_threshold(j:Fin 504):(Transition.Geom.Raw.threshold (distIx j).val:ℚ) ≤
 (if j.val=0 ∨ j.val=503 then 8/100 else 9/10:ℚ):=by
  by_cases a:j.val=0 ∨ j.val=503
  · have z:(distIx j).val=0:=by change min 125 (min j.val (503-j.val))=0;omega
    simp only[if_pos a,z,Transition.Geom.Raw.threshold,if_true];exact le_rfl
  · rw[if_neg a];unfold Transition.Geom.Raw.threshold;split_ifs <;> norm_num
theorem true_clear(j:Fin 504){x:ℝ}(o:|x|≤(Transition.Geom.Raw.threshold (distIx j).val:ℝ)):
 43/10≤954*phi j x ∧ 43/10≤954*(π-phi j x):=by
 have cap:(Transition.Geom.Raw.threshold (distIx j).val:ℝ) ≤
   (if j.val=0 ∨ j.val=503 then 8/100 else 9/10:ℝ):=by
   have q:=(Rat.cast_le (K:=ℝ)).2 (actual_threshold j)
   split_ifs at q ⊢ <;> simpa only[Rat.cast_div,Rat.cast_ofNat] using q
 have h:=source_clearance (L:=954) (h:=2*π*954/1009) j
   (by linarith only[Real.pi_gt_d2]) (by ring) (o.trans cap)
 unfold phi; constructor <;> linarith only[h.1,h.2]
/-- Input boxes are in the outward chart for each pole. A southern source
does NOT substitute the unsigned outward shift into the global north chart. -/
def geoSlot(j:Fin 504):Fin 504:=⟨min j.val (503-j.val),by omega⟩
lemma slot_dist(j:Fin 504):distIx (geoSlot j)=distIx j:=by
 apply Fin.ext;unfold distIx Fast.lev geoSlot;dsimp;omega
def localPhi(j:Fin 504):ℝ→ℝ:=phi (geoSlot j)
theorem local_clear (j:Fin 504){x:ℝ}(a:|x|≤(Transition.Geom.Raw.threshold (distIx j).val:ℝ)):
 43/10≤954*localPhi j x ∧ 43/10≤954*(π-localPhi j x):=by
 apply true_clear (geoSlot j);rw[slot_dist];exact a
theorem south_global_angle(j:Fin 504)(south:252≤j.val)(x:ℝ):
 π-localPhi j x=phi j (-x):=by
 have h:(geoSlot j).val=503-j.val:=by unfold geoSlot;dsimp;omega
 unfold localPhi phi;rw[h,Nat.cast_sub (by omega)];push_cast;ring
/-- The *same* physical pair of polygons provides all high-order source
coordinates, including the 13-point non-split pole handled by a null second ring. -/
theorem one_motion_all_high (j:Fin 504){X Y s:ℝ}
 (inside:(Transition.Geom.atRing (Transition.Geom.Tables.grid sourceIndex) (distIx j)).represented X Y)
 (shape:s^2=1/4+2*(if (distIx j).val=0 then ((X/(mass j.val:ℝ))^2-1/4)/2 else Y/(mass j.val:ℝ))-(X/(mass j.val:ℝ))^2)
 (A:Ring (firstSize j) (localPhi j (X/(mass j.val:ℝ)+s)))
 (B:Ring (secondSize j) (localPhi j (X/(mass j.val:ℝ)-s)))
 (budget:A.power+B.power ≤ (85/1000:ℝ)^2):
 ∀b:ℕ,16 ≤ b→‖((signedRemainder b (X/mass j.val)
  (if (distIx j).val=0 then ((X/(mass j.val:ℝ))^2-1/4)/2 else Y/(mass j.val:ℝ))
  s (mass j.val) A.δ B.δ:ℝ):ℂ)‖ ≤ (Beta.Bhat b:ℝ)/b.factorial:=by
 have a:A.power ≤ (85/1000:ℝ)^2:=by linarith only[budget,B.power_nonneg]
 have z:B.power ≤ (85/1000:ℝ)^2:=by linarith only[budget,A.power_nonneg]
 have offsets:=(offsets_in_band j inside shape).le
 have cl:=local_clear j ((abs_add_le (X/(mass j.val:ℝ)) s).trans offsets)
 have cr:=local_clear j ((abs_sub (X/(mass j.val:ℝ)) s).trans offsets)
 rcases A.drift cl.1 cl.2 a with ⟨az,ae,af⟩;rcases B.drift cr.1 cr.2 z with ⟨bz,be,bf⟩
 have init:=actual_movement_bounds j inside shape (v:=0) (by norm_num)
 simp only[add_zero] at init
 intro b hb
 apply full_power_bound j b hb inside shape A.δ B.δ init.1.le init.2.le ?_ ?_ ae be af bf (by linarith only[budget])
 · intro i;exact (actual_movement_bounds j inside shape ((az i).trans (A.small a i))).1.le
 · intro i;exact (actual_movement_bounds j inside shape ((bz i).trans (B.small z i))).2.le
#print axioms one_motion_all_high
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
