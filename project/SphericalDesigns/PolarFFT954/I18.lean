import SphericalDesigns.PolarFFT954.I180
import SphericalDesigns.PolarFFT954.I181
import SphericalDesigns.PolarFFT954.I182
import SphericalDesigns.PolarFFT954.I183
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxRecDepth 131072
theorem input18:∀j:Fin 32,ok (576+j.val)=true:=by
 intro j
 by_cases h0:j.val<8
 · have e:=sI180 ⟨j.val-0,by omega⟩; change ok (576+(j.val-0))=true at e; rwa[show 576+(j.val-0)=576+j.val by omega] at e
 by_cases h8:j.val<16
 · have e:=sI181 ⟨j.val-8,by omega⟩; change ok (584+(j.val-8))=true at e; rwa[show 584+(j.val-8)=576+j.val by omega] at e
 by_cases h16:j.val<24
 · have e:=sI182 ⟨j.val-16,by omega⟩; change ok (592+(j.val-16))=true at e; rwa[show 592+(j.val-16)=576+j.val by omega] at e
 by_cases h24:j.val<32
 · have e:=sI183 ⟨j.val-24,by omega⟩; change ok (600+(j.val-24))=true at e; rwa[show 600+(j.val-24)=576+j.val by omega] at e
 omega
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
