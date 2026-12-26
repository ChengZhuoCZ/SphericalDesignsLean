import SphericalDesigns.ExactC313.CenterCol00
import SphericalDesigns.ExactC313.CenterCol01
import SphericalDesigns.ExactC313.CenterCol02
import SphericalDesigns.ExactC313.CenterCol03
import SphericalDesigns.ExactC313.CenterCol04
import SphericalDesigns.ExactC313.CenterCol05
import SphericalDesigns.ExactC313.CenterCol06
import SphericalDesigns.ExactC313.CenterCol07
import SphericalDesigns.ExactC313.CenterCol08
import SphericalDesigns.ExactC313.CenterCol09
import SphericalDesigns.ExactC313.CenterCol10
import SphericalDesigns.ExactC313.CenterCol11
import SphericalDesigns.ExactC313.CenterCol12
import SphericalDesigns.ExactC313.CenterCol13
import SphericalDesigns.ExactC313.CenterCol14
import SphericalDesigns.ExactC313.CenterCol15
import SphericalDesigns.ExactC313.CenterCol16
import SphericalDesigns.ExactC313.CenterCol17
import SphericalDesigns.ExactC313.CenterCol18
import SphericalDesigns.ExactC313.CenterCol19
import SphericalDesigns.ExactC313.CenterCol20
import SphericalDesigns.Interval.LastBlock313Entries
import SphericalDesigns.ExactC313.Coercivity
namespace SphericalDesigns.ExactC313
open SphereCert.Support.Seed313.Endpoint.LastBlock.F313
set_option maxHeartbeats 0
set_option maxRecDepth 100000
/-- All 13,692 exact dyadic centers, independently produced/transposed. -/
lemma allColumnsMatch (i:Fin 21) : (List.range 652).map (fun r=>center r i)=col i :=by
  fin_cases i
  · exact centerCol00
  · exact centerCol01
  · exact centerCol02
  · exact centerCol03
  · exact centerCol04
  · exact centerCol05
  · exact centerCol06
  · exact centerCol07
  · exact centerCol08
  · exact centerCol09
  · exact centerCol10
  · exact centerCol11
  · exact centerCol12
  · exact centerCol13
  · exact centerCol14
  · exact centerCol15
  · exact centerCol16
  · exact centerCol17
  · exact centerCol18
  · exact centerCol19
  · exact centerCol20
lemma centers_match (r:Fin 652) (i:Fin 21) : center r i = Ai r i :=by
  have hh:=congrArg (fun l:List ℤ=>l.getD r 0) (allColumnsMatch i)
  have hm : r.val < ((List.range 652).map (fun n=>center n i)).length := by simpa using r.isLt
  simpa [Ai,List.getD_eq_getElem _ _ hm] using hh
lemma allSignsMatch : sg.toList = signs := by decide
lemma signs_match (r:Fin 652) : sg.getD r 0 = Wi r :=by
  have hh:=congrArg (fun l:List ℤ=>l.getD r 0) allSignsMatch
  simpa [Wi,Array.getD_eq_getD_getElem?] using hh
end SphericalDesigns.ExactC313
