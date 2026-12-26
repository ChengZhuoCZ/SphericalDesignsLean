import SphericalDesigns.LatitudeDC.Rot0
import SphericalDesigns.LatitudeDC.Rot1
import SphericalDesigns.LatitudeDC.Rot2
import SphericalDesigns.LatitudeDC.Rot3
import SphericalDesigns.LatitudeDC.Rot4
import SphericalDesigns.LatitudeDC.Rot5
import SphericalDesigns.LatitudeDC.Rot6
import SphericalDesigns.LatitudeDC.Rot7
namespace SphericalDesigns.Construction.BoxFFT.DC
private theorem rootGroups (b:Fin 32):∀i:Fin 32,testR (32*b.val+i.val)=true:=by
  fin_cases b
  · exact rot00
  · exact rot01
  · exact rot02
  · exact rot03
  · exact rot04
  · exact rot05
  · exact rot06
  · exact rot07
  · exact rot08
  · exact rot09
  · exact rot10
  · exact rot11
  · exact rot12
  · exact rot13
  · exact rot14
  · exact rot15
  · exact rot16
  · exact rot17
  · exact rot18
  · exact rot19
  · exact rot20
  · exact rot21
  · exact rot22
  · exact rot23
  · exact rot24
  · exact rot25
  · exact rot26
  · exact rot27
  · exact rot28
  · exact rot29
  · exact rot30
  · exact rot31
theorem rot_ok(j:ℕ)(hj:j<1024):Holds B (rot j) (w 10^j):=by
 let b:Fin 32:=⟨j/32,by omega⟩
 let i:Fin 32:=⟨j%32,by omega⟩
 have v:=rootGroups b i
 dsimp[b,i] at v;rw[show 32*(j/32)+j%32=j by omega] at v
 exact widen (of_decide_eq_true v) (rotCell_sound j hj)
end SphericalDesigns.Construction.BoxFFT.DC
