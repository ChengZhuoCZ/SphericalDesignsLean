import SphericalDesigns.LatitudeDC.B00
import SphericalDesigns.LatitudeDC.B01
import SphericalDesigns.LatitudeDC.B02
import SphericalDesigns.LatitudeDC.B03
import SphericalDesigns.LatitudeDC.B04
import SphericalDesigns.LatitudeDC.B05
import SphericalDesigns.LatitudeDC.B06
import SphericalDesigns.LatitudeDC.B07
import SphericalDesigns.LatitudeDC.B08
import SphericalDesigns.LatitudeDC.B09
import SphericalDesigns.LatitudeDC.B10
import SphericalDesigns.LatitudeDC.B11
import SphericalDesigns.LatitudeDC.B12
import SphericalDesigns.LatitudeDC.B13
import SphericalDesigns.LatitudeDC.B14
import SphericalDesigns.LatitudeDC.B15
import SphericalDesigns.LatitudeDC.B16
import SphericalDesigns.LatitudeDC.B17
import SphericalDesigns.LatitudeDC.B18
import SphericalDesigns.LatitudeDC.B19
import SphericalDesigns.LatitudeDC.B20
import SphericalDesigns.LatitudeDC.B21
import SphericalDesigns.LatitudeDC.B22
import SphericalDesigns.LatitudeDC.B23
import SphericalDesigns.LatitudeDC.B24
import SphericalDesigns.LatitudeDC.B25
import SphericalDesigns.LatitudeDC.B26
import SphericalDesigns.LatitudeDC.B27
import SphericalDesigns.LatitudeDC.B28
import SphericalDesigns.LatitudeDC.B29
import SphericalDesigns.LatitudeDC.B30
import SphericalDesigns.LatitudeDC.B31
import SphericalDesigns.LatitudeDFTDot
import SphericalDesigns.LatitudeDC.Roots
namespace SphericalDesigns.Construction.BoxFFT.DC
open Complex Real SphereCert.Support Latitude.Kernel
set_option maxHeartbeats 3000000
private theorem allGroups (b:Fin 32):∀i:Fin 32,guard (32*b.val+i.val)=true:=by
  fin_cases b
  · exact leaf00
  · exact leaf01
  · exact leaf02
  · exact leaf03
  · exact leaf04
  · exact leaf05
  · exact leaf06
  · exact leaf07
  · exact leaf08
  · exact leaf09
  · exact leaf10
  · exact leaf11
  · exact leaf12
  · exact leaf13
  · exact leaf14
  · exact leaf15
  · exact leaf16
  · exact leaf17
  · exact leaf18
  · exact leaf19
  · exact leaf20
  · exact leaf21
  · exact leaf22
  · exact leaf23
  · exact leaf24
  · exact leaf25
  · exact leaf26
  · exact leaf27
  · exact leaf28
  · exact leaf29
  · exact leaf30
  · exact leaf31
theorem allData(j:ℕ)(hj:j<1024):covers (extInput true true 0 j) (leaf j):=by
 let b:Fin 32:=⟨j/32,by omega⟩
 let i:Fin 32:=⟨j%32,by omega⟩
 have v:=allGroups b i
 dsimp[b,i] at v;rw[show 32*(j/32)+j%32=j by omega] at v
 exact of_decide_eq_true v
def output(k:ℕ):Box:=sumDFT leaf rot k
theorem validated(k:ℕ):Holds B (output k)
 (Operator.sample (exteriorActual true true (Operator.realRatio 0)) (ext_cont _ _ (inh 0)) 1024 (k:ℤ)):=by
 apply directed_dft _ _ _ _ (fun j hj=>widen (allData j hj) (ext_input true true 0 hj)) rot_ok
end SphericalDesigns.Construction.BoxFFT.DC
