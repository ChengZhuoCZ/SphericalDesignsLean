import SphericalDesigns.Interval.B313Structure00
import SphericalDesigns.Interval.B313Structure01
import SphericalDesigns.Interval.B313Structure02
import SphericalDesigns.Interval.B313Structure03
import SphericalDesigns.Interval.B313Structure04
import SphericalDesigns.Interval.B313Structure05
import SphericalDesigns.Interval.B313Structure06
import SphericalDesigns.Interval.B313Structure07
import SphericalDesigns.Interval.B313Structure08
import SphericalDesigns.Interval.B313Structure09
import SphericalDesigns.Interval.B313Structure10
namespace SphereCert.Support.Seed313.Endpoint.LastBlock.F313
set_option maxRecDepth 80000
set_option maxHeartbeats 0
theorem allG (b:Fin 11) : gc b := by
  fin_cases b
  · exact groupchecked0
  · exact groupchecked1
  · exact groupchecked2
  · exact groupchecked3
  · exact groupchecked4
  · exact groupchecked5
  · exact groupchecked6
  · exact groupchecked7
  · exact groupchecked8
  · exact groupchecked9
  · exact groupchecked10
theorem allR (b:Fin 11) : rc b := by
  fin_cases b
  · exact rowchecked0
  · exact rowchecked1
  · exact rowchecked2
  · exact rowchecked3
  · exact rowchecked4
  · exact rowchecked5
  · exact rowchecked6
  · exact rowchecked7
  · exact rowchecked8
  · exact rowchecked9
  · exact rowchecked10

theorem groups_checked (i:Fin 165):groupOK i := by
  have h:=allG ⟨i.val/16,by omega⟩ ⟨i.val%16,by omega⟩
  change groupOK (((i.val/16)*16+i.val%16)%165) at h
  simpa only [show ((i.val/16)*16+i.val%16)%165=i.val by omega] using h
theorem rows_checked (r:Fin 652):rowOK r := by
  have h:=allR ⟨r.val/64,by omega⟩ ⟨r.val%64,by omega⟩
  change rowOK (((r.val/64)*64+r.val%64)%652) at h
  simpa only [show ((r.val/64)*64+r.val%64)%652=r.val by omega] using h

def sourcePrefix : ℕ→List RowTag
  | 0=>[]
  | n+1=>sourcePrefix n++bandRows n (raw.getD n default)
theorem prefixExact (n:ℕ) (h:n≤165):sourcePrefix n=(List.range (off n)).map tag := by
  induction n with
  | zero=>rw[show off 0=0 by decide];rfl
  | succ n ih=>
    have z:=groups_checked ⟨n,by omega⟩
    have a:off n≤off (n+1):=z.1
    rw[sourcePrefix,ih (by omega),z.2.1]
    have eq : off (n+1)=off n+(off (n+1)-off n):=by omega
    calc
      _ = (List.range (off n+(off (n+1)-off n))).map tag := by
        rw[List.range_add,List.map_append,List.map_map];rfl
      _ = _ := by rw[←eq]
theorem labels_exact : sourcePrefix 165=(List.range 652).map tag := by
  simpa only [show off 165=652 by decide] using prefixExact 165 (by decide)
theorem calibration : tag 328=⟨83,true,.plus⟩ ∧ (rawRow 328).q=468 ∧ (rawRow 328).r=468 ∧
  (rawRow 328).angleLeft=a₁ ∧ (rawRow 328).angleRight=a₂ := by decide
theorem shapes : raw.size=165 ∧ orderTags.size=652 ∧ sg.size=652 := by decide
theorem angles_match (i:Fin 165) :
    (site (2*i.val)).angle=(raw.getD i.val default).angleLeft ∧
    (site (2*i.val+1)).angle=(if (raw.getD i.val default).r=0 then
      (raw.getD i.val default).angleLeft else (raw.getD i.val default).angleRight) := (groups_checked i).2.2
theorem positive_denominators (r:Fin 652) : (tag r).group<165 ∧
    0<(selectedCoeff (rawRow r) (tag r)).d ∧
    (selectedCoeff (rawRow r) (tag r)).n≠0 ∧
    sg.getD r 0=(if 0<(selectedCoeff (rawRow r) (tag r)).n then 1 else -1) := by
  have q:=rows_checked r
  exact ⟨q.1,q.2.1,q.2.2.1,q.2.2.2.1⟩
theorem verified_weights (r:Fin 652) : (weight r).valid B := (rows_checked r).2.2.2.2
theorem verified_roots : ∀j:Fin 21,(kn j).valid B ∧ (rr j).valid B := by decide
theorem verified_diagonal : lastRoot.valid B := by decide

def zi (r:ℕ):=2*(tag r).group
def zrow (r i:ℕ):ZBox:=
  let t:=tag r
  mulOut B (weight r).box (comboBox t.combo
    (waveBox (site (zi r)) i (kn i) (rr i) t.east)
    (waveBox (site (zi r+1)) i (kn i) (rr i) t.east))
/-- Exact real-valued formula keyed by the derived sign/branch/root and the
actual left/right angles in the author's source, not by candidate interval inputs. -/
noncomputable def actual (r i:ℕ):ℝ:=
  let g:=rawRow r
  let t:=tag r
  (weight r).value*comboReal t.combo
    (trueWave g.angleLeft i (kn i) (rr i) t.east)
    (trueWave (if g.r=0 then g.angleLeft else g.angleRight) i (kn i) (rr i) t.east)

theorem zrow_sound (allSites:∀j:Fin 330,(site j).ok lastRoot.box) (r:Fin 652) (i:Fin 21) :
    (zrow r i).Holds B (actual r i) := by
  let g:=rawRow r
  let t:=tag r
  have gr:t.group<165:=(positive_denominators r).1
  have aL:=waveBox_sound verified_diagonal
    (allSites ⟨zi r,by change 2*t.group<330;omega⟩)
    (i:=i) (verified_roots i).1 (verified_roots i).2 t.east
  have aR:=waveBox_sound verified_diagonal
    (allSites ⟨zi r+1,by change 2*t.group+1<330;omega⟩)
    (i:=i) (verified_roots i).1 (verified_roots i).2 t.east
  have hlo : (site (zi r)).angle=g.angleLeft := (angles_match ⟨t.group,gr⟩).1
  have hhi : (site (zi r+1)).angle=(if g.r=0 then g.angleLeft else g.angleRight) :=
    (angles_match ⟨t.group,gr⟩).2
  change (waveBox (site (zi r)) i (kn i) (rr i) t.east).Holds B
    (trueWave (site (zi r)).angle i (kn i) (rr i) t.east) at aL
  change (waveBox (site (zi r+1)) i (kn i) (rr i) t.east).Holds B
    (trueWave (site (zi r+1)).angle i (kn i) (rr i) t.east) at aR
  rw[hlo] at aL;rw[hhi] at aR
  exact mulOut_sound (by decide) (SqrtSlot.sound (verified_weights r)) (comboSound t.combo aL aR)

theorem verifyBlock (angles:∀j:Fin 330,(site j).ok lastRoot.box)
    (cells:∀r:Fin 652,∀i:Fin 21,inside (center r i) (zrow r i)) (r:Fin 652) (i:Fin 21) :
    |actual r i-((center r i:ℤ):ℝ)/S|<1/(S:ℝ) :=
  center_exact (by decide) (by decide) (zrow_sound angles r i) (cells r i).1 (cells r i).2
#print axioms labels_exact
#print axioms verifyBlock
end SphereCert.Support.Seed313.Endpoint.LastBlock.F313
