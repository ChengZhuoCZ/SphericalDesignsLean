import SphericalDesigns.PolarFFT954.I130
import SphericalDesigns.PolarFFT954.I131
import SphericalDesigns.PolarFFT954.I132
import SphericalDesigns.PolarFFT954.I133
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxRecDepth 131072
theorem input13:∀j:Fin 32,ok (416+j.val)=true:=by
 intro j
 by_cases h0:j.val<8
 · have e:=sI130 ⟨j.val-0,by omega⟩; change ok (416+(j.val-0))=true at e; rwa[show 416+(j.val-0)=416+j.val by omega] at e
 by_cases h8:j.val<16
 · have e:=sI131 ⟨j.val-8,by omega⟩; change ok (424+(j.val-8))=true at e; rwa[show 424+(j.val-8)=416+j.val by omega] at e
 by_cases h16:j.val<24
 · have e:=sI132 ⟨j.val-16,by omega⟩; change ok (432+(j.val-16))=true at e; rwa[show 432+(j.val-16)=416+j.val by omega] at e
 by_cases h24:j.val<32
 · have e:=sI133 ⟨j.val-24,by omega⟩; change ok (440+(j.val-24))=true at e; rwa[show 440+(j.val-24)=416+j.val by omega] at e
 omega
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
