import SphericalDesigns.Source954.I00
import SphericalDesigns.Source954.I01
import SphericalDesigns.Source954.I02
import SphericalDesigns.Source954.I03
import SphericalDesigns.Source954.I04
import SphericalDesigns.Source954.I05
import SphericalDesigns.Source954.I06
import SphericalDesigns.Source954.I07
import SphericalDesigns.Source954.I08
import SphericalDesigns.Source954.I09
import SphericalDesigns.Source954.I10
import SphericalDesigns.Source954.I11
import SphericalDesigns.Source954.I12
import SphericalDesigns.Source954.I13
import SphericalDesigns.Source954.I14
import SphericalDesigns.Source954.I15
import SphericalDesigns.Source954.I16
import SphericalDesigns.Source954.I17
import SphericalDesigns.Source954.I18
import SphericalDesigns.Source954.I19
import SphericalDesigns.Source954.I20
import SphericalDesigns.Source954.I21
import SphericalDesigns.Source954.I22
import SphericalDesigns.Source954.I23
import SphericalDesigns.Source954.I24
import SphericalDesigns.Source954.I25
import SphericalDesigns.Source954.I26
import SphericalDesigns.Source954.I27
import SphericalDesigns.Source954.I28
import SphericalDesigns.Source954.I29
import SphericalDesigns.Source954.I30
import SphericalDesigns.Source954.I31
namespace SphericalDesigns.Construction.BoxFFT.Mass954
private theorem groups(b:Fin 32):∀i:Fin 32,ok (32*b.val+i.val)=true:=by
 fin_cases b
 · exact inputs00
 · exact inputs01
 · exact inputs02
 · exact inputs03
 · exact inputs04
 · exact inputs05
 · exact inputs06
 · exact inputs07
 · exact inputs08
 · exact inputs09
 · exact inputs10
 · exact inputs11
 · exact inputs12
 · exact inputs13
 · exact inputs14
 · exact inputs15
 · exact inputs16
 · exact inputs17
 · exact inputs18
 · exact inputs19
 · exact inputs20
 · exact inputs21
 · exact inputs22
 · exact inputs23
 · exact inputs24
 · exact inputs25
 · exact inputs26
 · exact inputs27
 · exact inputs28
 · exact inputs29
 · exact inputs30
 · exact inputs31
theorem base_ok(s:Bool)(j:ℕ)(hj:j<1024):Holds B (leaf s j)
 (Latitude.Kernel.Operator.period (massActual s 4) (massCont s 4) ((j/1024:ℝ):AddCircle (1:ℝ))):=by
 let b:Fin 32:=⟨j/32,by omega⟩
 let i:Fin 32:=⟨j%32,by omega⟩
 have h:=groups b i
 dsimp[b,i] at h;rw[show 32*(j/32)+j%32=j by omega] at h
 have c:=of_decide_eq_true h
 exact widen (by cases s;exact c.1;exact c.2) (mass_input _ 4 hj)
end SphericalDesigns.Construction.BoxFFT.Mass954
