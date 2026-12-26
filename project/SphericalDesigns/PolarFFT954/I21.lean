import SphericalDesigns.PolarFFT954.I210
import SphericalDesigns.PolarFFT954.I211
import SphericalDesigns.PolarFFT954.I212
import SphericalDesigns.PolarFFT954.I213
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxRecDepth 131072
theorem input21:∀j:Fin 32,ok (672+j.val)=true:=by
 intro j
 by_cases h0:j.val<8
 · have e:=sI210 ⟨j.val-0,by omega⟩; change ok (672+(j.val-0))=true at e; rwa[show 672+(j.val-0)=672+j.val by omega] at e
 by_cases h8:j.val<16
 · have e:=sI211 ⟨j.val-8,by omega⟩; change ok (680+(j.val-8))=true at e; rwa[show 680+(j.val-8)=672+j.val by omega] at e
 by_cases h16:j.val<24
 · have e:=sI212 ⟨j.val-16,by omega⟩; change ok (688+(j.val-16))=true at e; rwa[show 688+(j.val-16)=672+j.val by omega] at e
 by_cases h24:j.val<32
 · have e:=sI213 ⟨j.val-24,by omega⟩; change ok (696+(j.val-24))=true at e; rwa[show 696+(j.val-24)=672+j.val by omega] at e
 omega
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
