import SphericalDesigns.ExactC313.CenterMatch
import SphericalDesigns.ExactC313Left.CenterCol00
import SphericalDesigns.ExactC313Left.CenterCol01
import SphericalDesigns.ExactC313Left.CenterCol02
import SphericalDesigns.ExactC313Left.CenterCol03
import SphericalDesigns.ExactC313Left.CenterCol04
import SphericalDesigns.ExactC313Left.CenterCol05
import SphericalDesigns.ExactC313Left.CenterCol06
import SphericalDesigns.ExactC313Left.CenterCol07
import SphericalDesigns.ExactC313Left.CenterCol08
import SphericalDesigns.ExactC313Left.CenterCol09
import SphericalDesigns.ExactC313Left.CenterCol10
import SphericalDesigns.ExactC313Left.CenterCol11
import SphericalDesigns.ExactC313Left.CenterCol12
import SphericalDesigns.ExactC313Left.CenterCol13
import SphericalDesigns.ExactC313Left.CenterCol14
import SphericalDesigns.ExactC313Left.CenterCol15
import SphericalDesigns.ExactC313Left.CenterCol16
import SphericalDesigns.ExactC313Left.CenterCol17
import SphericalDesigns.ExactC313Left.CenterCol18
import SphericalDesigns.ExactC313Left.CenterCol19
import SphericalDesigns.ExactC313Left.CenterCol20
import SphericalDesigns.Interval.LeftCenterDefs
import SphericalDesigns.ExactC313Left.Coercivity
namespace SphericalDesigns.ExactC313Left
open SphereCert.Support.Seed313.Endpoint.LastBlock.F313
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private lemma zipSame (l:List Nat) (f g:Nat→Int):
    List.zipWith roundOne (l.map f) (l.map g)=l.map (fun n=>roundOne (f n) (g n)):=by
  induction l <;> simp_all
private lemma scales_match:(List.range 652).map (fun r=>nScale (tag r).east)=scales := by decide
lemma allColumnsMatch (i:Fin 21): (List.range 652).map (fun r=>leftCenter r i)=col i :=by
  change (List.range 652).map (fun r=>roundOne (nScale (tag r).east) (center r i))=col i
  rw[←zipSame,scales_match,ExactC313.allColumnsMatch]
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
lemma centers_match (r:Fin 652) (i:Fin 21) : leftCenter r i = Ai r i :=by
  have hh:=congrArg (fun l:List ℤ=>l.getD r 0) (allColumnsMatch i)
  have hm : r.val < ((List.range 652).map (fun n =>leftCenter n i)).length := by simpa using r.isLt
  simpa [Ai,List.getD_eq_getElem _ _ hm] using hh
lemma allSignsMatch : sg.toList = signs := by decide
lemma signs_match (r:Fin 652) : sg.getD r 0 = Wi r :=by
  have hh:=congrArg (fun l:List ℤ=>l.getD r 0) allSignsMatch
  simpa [Wi,Array.getD_eq_getD_getElem?] using hh
end SphericalDesigns.ExactC313Left
