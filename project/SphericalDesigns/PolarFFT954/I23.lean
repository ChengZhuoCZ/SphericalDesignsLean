import SphericalDesigns.PolarFFT954.I230
import SphericalDesigns.PolarFFT954.I231
import SphericalDesigns.PolarFFT954.I232
import SphericalDesigns.PolarFFT954.I233
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxRecDepth 131072
theorem input23:∀j:Fin 32,ok (736+j.val)=true:=by
 intro j
 by_cases h0:j.val<8
 · have e:=sI230 ⟨j.val-0,by omega⟩; change ok (736+(j.val-0))=true at e; rwa[show 736+(j.val-0)=736+j.val by omega] at e
 by_cases h8:j.val<16
 · have e:=sI231 ⟨j.val-8,by omega⟩; change ok (744+(j.val-8))=true at e; rwa[show 744+(j.val-8)=736+j.val by omega] at e
 by_cases h16:j.val<24
 · have e:=sI232 ⟨j.val-16,by omega⟩; change ok (752+(j.val-16))=true at e; rwa[show 752+(j.val-16)=736+j.val by omega] at e
 by_cases h24:j.val<32
 · have e:=sI233 ⟨j.val-24,by omega⟩; change ok (760+(j.val-24))=true at e; rwa[show 760+(j.val-24)=736+j.val by omega] at e
 omega
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
