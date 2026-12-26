import SphericalDesigns.PolarFFT954.I190
import SphericalDesigns.PolarFFT954.I191
import SphericalDesigns.PolarFFT954.I192
import SphericalDesigns.PolarFFT954.I193
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxRecDepth 131072
theorem input19:∀j:Fin 32,ok (608+j.val)=true:=by
 intro j
 by_cases h0:j.val<8
 · have e:=sI190 ⟨j.val-0,by omega⟩; change ok (608+(j.val-0))=true at e; rwa[show 608+(j.val-0)=608+j.val by omega] at e
 by_cases h8:j.val<16
 · have e:=sI191 ⟨j.val-8,by omega⟩; change ok (616+(j.val-8))=true at e; rwa[show 616+(j.val-8)=608+j.val by omega] at e
 by_cases h16:j.val<24
 · have e:=sI192 ⟨j.val-16,by omega⟩; change ok (624+(j.val-16))=true at e; rwa[show 624+(j.val-16)=608+j.val by omega] at e
 by_cases h24:j.val<32
 · have e:=sI193 ⟨j.val-24,by omega⟩; change ok (632+(j.val-24))=true at e; rwa[show 632+(j.val-24)=608+j.val by omega] at e
 omega
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
