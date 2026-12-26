import SphericalDesigns.Interval.LastBlock313Logic
import SphericalDesigns.Interval.B313Check00
import SphericalDesigns.Interval.B313Check01
import SphericalDesigns.Interval.B313Check02
import SphericalDesigns.Interval.B313Check03
import SphericalDesigns.Interval.B313Check04
import SphericalDesigns.Interval.B313Check05
import SphericalDesigns.Interval.B313Check06
import SphericalDesigns.Interval.B313Check07
import SphericalDesigns.Interval.B313Check08
import SphericalDesigns.Interval.B313Check09
import SphericalDesigns.Interval.B313Check10
import SphericalDesigns.Interval.B313Check11
import SphericalDesigns.Interval.B313Check12
import SphericalDesigns.Interval.B313Check13
import SphericalDesigns.Interval.B313Check14
import SphericalDesigns.Interval.B313Check15
import SphericalDesigns.Interval.B313Check16
import SphericalDesigns.Interval.B313Check17
import SphericalDesigns.Interval.B313Check18
import SphericalDesigns.Interval.B313Check19
import SphericalDesigns.Interval.B313Check20
namespace SphereCert.Support.Seed313.Endpoint.LastBlock.F313
set_option maxHeartbeats 0
set_option maxRecDepth 80000
theorem allAngles (b:Fin 21) : AngleChunk b := by
  fin_cases b
  · exact ang0
  · exact ang1
  · exact ang2
  · exact ang3
  · exact ang4
  · exact ang5
  · exact ang6
  · exact ang7
  · exact ang8
  · exact ang9
  · exact ang10
  · exact ang11
  · exact ang12
  · exact ang13
  · exact ang14
  · exact ang15
  · exact ang16
  · exact ang17
  · exact ang18
  · exact ang19
  · exact ang20
theorem allCells (b:Fin 41) : CellChunk b := by
  fin_cases b
  · exact cell0
  · exact cell1
  · exact cell2
  · exact cell3
  · exact cell4
  · exact cell5
  · exact cell6
  · exact cell7
  · exact cell8
  · exact cell9
  · exact cell10
  · exact cell11
  · exact cell12
  · exact cell13
  · exact cell14
  · exact cell15
  · exact cell16
  · exact cell17
  · exact cell18
  · exact cell19
  · exact cell20
  · exact cell21
  · exact cell22
  · exact cell23
  · exact cell24
  · exact cell25
  · exact cell26
  · exact cell27
  · exact cell28
  · exact cell29
  · exact cell30
  · exact cell31
  · exact cell32
  · exact cell33
  · exact cell34
  · exact cell35
  · exact cell36
  · exact cell37
  · exact cell38
  · exact cell39
  · exact cell40

theorem all_angle_inputs (i:Fin 330) : (site i).ok lastRoot.box := by
  have h:=allAngles ⟨i.val/16,by omega⟩ ⟨i.val%16,by omega⟩
  change (site (((i.val/16)*16+i.val%16)%330)).ok lastRoot.box at h
  simpa only [show ((i.val/16)*16+i.val%16)%330=i.val by omega] using h

theorem site_nonpolar (k:Fin 330) : Real.sin (θ (site k).angle)≠0 := by
  have s:=all_angle_inputs k
  have v:=dyadic_angles s.1 (by decide : 0<D) s.2.1
  exact (Real.sin_pos_of_pos_of_lt_pi v.1 v.2.2).ne'

theorem source_nonpolar (r:Fin 652) :
    Real.sin (θ (rawRow r).angleLeft)≠0 ∧
    Real.sin (θ (if (rawRow r).r=0 then (rawRow r).angleLeft else (rawRow r).angleRight))≠0 := by
  have g:=(positive_denominators r).1
  have lr:=angles_match ⟨(tag r).group,g⟩
  have l:=site_nonpolar ⟨2*(tag r).group,by omega⟩
  have u:=site_nonpolar ⟨2*(tag r).group+1,by omega⟩
  change Real.sin (θ (site (2*(tag r).group)).angle)≠0 at l
  change Real.sin (θ (site (2*(tag r).group+1)).angle)≠0 at u
  have hL : (site (2*(tag r).group)).angle=(rawRow r).angleLeft := lr.1
  have hR : (site (2*(tag r).group+1)).angle=(if (rawRow r).r=0 then (rawRow r).angleLeft else (rawRow r).angleRight) := lr.2
  exact ⟨fun hz=>l ((congrArg (fun a=>Real.sin (θ a)) hL).trans hz),
    fun hz=>u ((congrArg (fun a=>Real.sin (θ a)) hR).trans hz)⟩

theorem all_numeric_cells (r:Fin 652) (i:Fin 21) : inside (center r i) (zrow r i) := by
  have h:=allCells ⟨r.val/16,by omega⟩ ⟨r.val%16,by omega⟩ i
  change inside (center (((r.val/16)*16+r.val%16)%652) i) (zrow (((r.val/16)*16+r.val%16)%652) i) at h
  simpa only [show ((r.val/16)*16+r.val%16)%652=r.val by omega] using h

/-- Complete analytic signed-factor matrix of the t=313, parity m=293..313,
endpoint 313 block. This is one specified finite endpoint, not every block or degree. -/
theorem verifiedAll (r:Fin 652) (i:Fin 21) :
    |actual r i-((center r i:ℤ):ℝ)/S|<1/(S:ℝ) :=
  verifyBlock all_angle_inputs all_numeric_cells r i
#print axioms verifiedAll
end SphereCert.Support.Seed313.Endpoint.LastBlock.F313
