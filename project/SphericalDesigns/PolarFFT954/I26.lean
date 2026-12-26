import SphericalDesigns.PolarFFT954.I260
import SphericalDesigns.PolarFFT954.I261
import SphericalDesigns.PolarFFT954.I262
import SphericalDesigns.PolarFFT954.I263
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxRecDepth 131072
theorem input26:∀j:Fin 32,ok (832+j.val)=true:=by
 intro j
 by_cases h0:j.val<8
 · have e:=sI260 ⟨j.val-0,by omega⟩; change ok (832+(j.val-0))=true at e; rwa[show 832+(j.val-0)=832+j.val by omega] at e
 by_cases h8:j.val<16
 · have e:=sI261 ⟨j.val-8,by omega⟩; change ok (840+(j.val-8))=true at e; rwa[show 840+(j.val-8)=832+j.val by omega] at e
 by_cases h16:j.val<24
 · have e:=sI262 ⟨j.val-16,by omega⟩; change ok (848+(j.val-16))=true at e; rwa[show 848+(j.val-16)=832+j.val by omega] at e
 by_cases h24:j.val<32
 · have e:=sI263 ⟨j.val-24,by omega⟩; change ok (856+(j.val-24))=true at e; rwa[show 856+(j.val-24)=832+j.val by omega] at e
 omega
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
