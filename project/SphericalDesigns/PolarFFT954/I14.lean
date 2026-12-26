import SphericalDesigns.PolarFFT954.I140
import SphericalDesigns.PolarFFT954.I141
import SphericalDesigns.PolarFFT954.I142
import SphericalDesigns.PolarFFT954.I143
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxRecDepth 131072
theorem input14:∀j:Fin 32,ok (448+j.val)=true:=by
 intro j
 by_cases h0:j.val<8
 · have e:=sI140 ⟨j.val-0,by omega⟩; change ok (448+(j.val-0))=true at e; rwa[show 448+(j.val-0)=448+j.val by omega] at e
 by_cases h8:j.val<16
 · have e:=sI141 ⟨j.val-8,by omega⟩; change ok (456+(j.val-8))=true at e; rwa[show 456+(j.val-8)=448+j.val by omega] at e
 by_cases h16:j.val<24
 · have e:=sI142 ⟨j.val-16,by omega⟩; change ok (464+(j.val-16))=true at e; rwa[show 464+(j.val-16)=448+j.val by omega] at e
 by_cases h24:j.val<32
 · have e:=sI143 ⟨j.val-24,by omega⟩; change ok (472+(j.val-24))=true at e; rwa[show 472+(j.val-24)=448+j.val by omega] at e
 omega
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
