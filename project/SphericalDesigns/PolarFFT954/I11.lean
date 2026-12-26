import SphericalDesigns.PolarFFT954.I110
import SphericalDesigns.PolarFFT954.I111
import SphericalDesigns.PolarFFT954.I112
import SphericalDesigns.PolarFFT954.I113
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxRecDepth 131072
theorem input11:∀j:Fin 32,ok (352+j.val)=true:=by
 intro j
 by_cases h0:j.val<8
 · have e:=sI110 ⟨j.val-0,by omega⟩; change ok (352+(j.val-0))=true at e; rwa[show 352+(j.val-0)=352+j.val by omega] at e
 by_cases h8:j.val<16
 · have e:=sI111 ⟨j.val-8,by omega⟩; change ok (360+(j.val-8))=true at e; rwa[show 360+(j.val-8)=352+j.val by omega] at e
 by_cases h16:j.val<24
 · have e:=sI112 ⟨j.val-16,by omega⟩; change ok (368+(j.val-16))=true at e; rwa[show 368+(j.val-16)=352+j.val by omega] at e
 by_cases h24:j.val<32
 · have e:=sI113 ⟨j.val-24,by omega⟩; change ok (376+(j.val-24))=true at e; rwa[show 376+(j.val-24)=352+j.val by omega] at e
 omega
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
