import SphericalDesigns.PolarFFT954.I200
import SphericalDesigns.PolarFFT954.I201
import SphericalDesigns.PolarFFT954.I202
import SphericalDesigns.PolarFFT954.I203
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxRecDepth 131072
theorem input20:∀j:Fin 32,ok (640+j.val)=true:=by
 intro j
 by_cases h0:j.val<8
 · have e:=sI200 ⟨j.val-0,by omega⟩; change ok (640+(j.val-0))=true at e; rwa[show 640+(j.val-0)=640+j.val by omega] at e
 by_cases h8:j.val<16
 · have e:=sI201 ⟨j.val-8,by omega⟩; change ok (648+(j.val-8))=true at e; rwa[show 648+(j.val-8)=640+j.val by omega] at e
 by_cases h16:j.val<24
 · have e:=sI202 ⟨j.val-16,by omega⟩; change ok (656+(j.val-16))=true at e; rwa[show 656+(j.val-16)=640+j.val by omega] at e
 by_cases h24:j.val<32
 · have e:=sI203 ⟨j.val-24,by omega⟩; change ok (664+(j.val-24))=true at e; rwa[show 664+(j.val-24)=640+j.val by omega] at e
 omega
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
