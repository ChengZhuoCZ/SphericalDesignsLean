import SphericalDesigns.PolarFFT954.I170
import SphericalDesigns.PolarFFT954.I171
import SphericalDesigns.PolarFFT954.I172
import SphericalDesigns.PolarFFT954.I173
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxRecDepth 131072
theorem input17:∀j:Fin 32,ok (544+j.val)=true:=by
 intro j
 by_cases h0:j.val<8
 · have e:=sI170 ⟨j.val-0,by omega⟩; change ok (544+(j.val-0))=true at e; rwa[show 544+(j.val-0)=544+j.val by omega] at e
 by_cases h8:j.val<16
 · have e:=sI171 ⟨j.val-8,by omega⟩; change ok (552+(j.val-8))=true at e; rwa[show 552+(j.val-8)=544+j.val by omega] at e
 by_cases h16:j.val<24
 · have e:=sI172 ⟨j.val-16,by omega⟩; change ok (560+(j.val-16))=true at e; rwa[show 560+(j.val-16)=544+j.val by omega] at e
 by_cases h24:j.val<32
 · have e:=sI173 ⟨j.val-24,by omega⟩; change ok (568+(j.val-24))=true at e; rwa[show 568+(j.val-24)=544+j.val by omega] at e
 omega
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
