import SphericalDesigns.PolarFFT954.I280
import SphericalDesigns.PolarFFT954.I281
import SphericalDesigns.PolarFFT954.I282
import SphericalDesigns.PolarFFT954.I283
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxRecDepth 131072
theorem input28:∀j:Fin 32,ok (896+j.val)=true:=by
 intro j
 by_cases h0:j.val<8
 · have e:=sI280 ⟨j.val-0,by omega⟩; change ok (896+(j.val-0))=true at e; rwa[show 896+(j.val-0)=896+j.val by omega] at e
 by_cases h8:j.val<16
 · have e:=sI281 ⟨j.val-8,by omega⟩; change ok (904+(j.val-8))=true at e; rwa[show 904+(j.val-8)=896+j.val by omega] at e
 by_cases h16:j.val<24
 · have e:=sI282 ⟨j.val-16,by omega⟩; change ok (912+(j.val-16))=true at e; rwa[show 912+(j.val-16)=896+j.val by omega] at e
 by_cases h24:j.val<32
 · have e:=sI283 ⟨j.val-24,by omega⟩; change ok (920+(j.val-24))=true at e; rwa[show 920+(j.val-24)=896+j.val by omega] at e
 omega
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
