import SphericalDesigns.Mass954.TopShape.S000
import SphericalDesigns.Mass954.TopShape.S016
import SphericalDesigns.Mass954.TopShape.S032
import SphericalDesigns.Mass954.TopShape.S048
import SphericalDesigns.Mass954.TopShape.S064
import SphericalDesigns.Mass954.TopShape.S080
import SphericalDesigns.Mass954.TopShape.S096
import SphericalDesigns.Mass954.TopShape.S112
import SphericalDesigns.Mass954.TopShape.S128
import SphericalDesigns.Mass954.TopShape.S144
import SphericalDesigns.Mass954.TopShape.S160
import SphericalDesigns.Mass954.TopShape.S176
import SphericalDesigns.Mass954.TopShape.S192
import SphericalDesigns.Mass954.TopShape.S208
import SphericalDesigns.Mass954.TopShape.S224
import SphericalDesigns.Mass954.TopShape.S240
import SphericalDesigns.Mass954.TopShape.S256
import SphericalDesigns.Mass954.TopShape.S272
import SphericalDesigns.Mass954.TopShape.S288
import SphericalDesigns.Mass954.TopShape.S304
import SphericalDesigns.Mass954.TopShape.S320
import SphericalDesigns.Mass954.TopShape.S336
import SphericalDesigns.Mass954.TopShape.S352
import SphericalDesigns.Mass954.TopShape.S368
import SphericalDesigns.Mass954.TopShape.S384
import SphericalDesigns.Mass954.TopShape.S400
import SphericalDesigns.Mass954.TopShape.S416
import SphericalDesigns.Mass954.TopShape.S432
import SphericalDesigns.Mass954.TopShape.S448
import SphericalDesigns.Mass954.TopShape.S464
import SphericalDesigns.Mass954.TopShape.S480
import SphericalDesigns.Mass954.TopShape.S496
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
theorem all_peak_profiles(j:Fin 504):peakProfile j.val:=by
 by_cases h0:j.val<16
 · exact (show 0+(j.val-0)=j.val by omega) ▸ shape0 ⟨j.val-0,by omega⟩
 by_cases h16:j.val<32
 · exact (show 16+(j.val-16)=j.val by omega) ▸ shape16 ⟨j.val-16,by omega⟩
 by_cases h32:j.val<48
 · exact (show 32+(j.val-32)=j.val by omega) ▸ shape32 ⟨j.val-32,by omega⟩
 by_cases h48:j.val<64
 · exact (show 48+(j.val-48)=j.val by omega) ▸ shape48 ⟨j.val-48,by omega⟩
 by_cases h64:j.val<80
 · exact (show 64+(j.val-64)=j.val by omega) ▸ shape64 ⟨j.val-64,by omega⟩
 by_cases h80:j.val<96
 · exact (show 80+(j.val-80)=j.val by omega) ▸ shape80 ⟨j.val-80,by omega⟩
 by_cases h96:j.val<112
 · exact (show 96+(j.val-96)=j.val by omega) ▸ shape96 ⟨j.val-96,by omega⟩
 by_cases h112:j.val<128
 · exact (show 112+(j.val-112)=j.val by omega) ▸ shape112 ⟨j.val-112,by omega⟩
 by_cases h128:j.val<144
 · exact (show 128+(j.val-128)=j.val by omega) ▸ shape128 ⟨j.val-128,by omega⟩
 by_cases h144:j.val<160
 · exact (show 144+(j.val-144)=j.val by omega) ▸ shape144 ⟨j.val-144,by omega⟩
 by_cases h160:j.val<176
 · exact (show 160+(j.val-160)=j.val by omega) ▸ shape160 ⟨j.val-160,by omega⟩
 by_cases h176:j.val<192
 · exact (show 176+(j.val-176)=j.val by omega) ▸ shape176 ⟨j.val-176,by omega⟩
 by_cases h192:j.val<208
 · exact (show 192+(j.val-192)=j.val by omega) ▸ shape192 ⟨j.val-192,by omega⟩
 by_cases h208:j.val<224
 · exact (show 208+(j.val-208)=j.val by omega) ▸ shape208 ⟨j.val-208,by omega⟩
 by_cases h224:j.val<240
 · exact (show 224+(j.val-224)=j.val by omega) ▸ shape224 ⟨j.val-224,by omega⟩
 by_cases h240:j.val<256
 · exact (show 240+(j.val-240)=j.val by omega) ▸ shape240 ⟨j.val-240,by omega⟩
 by_cases h256:j.val<272
 · exact (show 256+(j.val-256)=j.val by omega) ▸ shape256 ⟨j.val-256,by omega⟩
 by_cases h272:j.val<288
 · exact (show 272+(j.val-272)=j.val by omega) ▸ shape272 ⟨j.val-272,by omega⟩
 by_cases h288:j.val<304
 · exact (show 288+(j.val-288)=j.val by omega) ▸ shape288 ⟨j.val-288,by omega⟩
 by_cases h304:j.val<320
 · exact (show 304+(j.val-304)=j.val by omega) ▸ shape304 ⟨j.val-304,by omega⟩
 by_cases h320:j.val<336
 · exact (show 320+(j.val-320)=j.val by omega) ▸ shape320 ⟨j.val-320,by omega⟩
 by_cases h336:j.val<352
 · exact (show 336+(j.val-336)=j.val by omega) ▸ shape336 ⟨j.val-336,by omega⟩
 by_cases h352:j.val<368
 · exact (show 352+(j.val-352)=j.val by omega) ▸ shape352 ⟨j.val-352,by omega⟩
 by_cases h368:j.val<384
 · exact (show 368+(j.val-368)=j.val by omega) ▸ shape368 ⟨j.val-368,by omega⟩
 by_cases h384:j.val<400
 · exact (show 384+(j.val-384)=j.val by omega) ▸ shape384 ⟨j.val-384,by omega⟩
 by_cases h400:j.val<416
 · exact (show 400+(j.val-400)=j.val by omega) ▸ shape400 ⟨j.val-400,by omega⟩
 by_cases h416:j.val<432
 · exact (show 416+(j.val-416)=j.val by omega) ▸ shape416 ⟨j.val-416,by omega⟩
 by_cases h432:j.val<448
 · exact (show 432+(j.val-432)=j.val by omega) ▸ shape432 ⟨j.val-432,by omega⟩
 by_cases h448:j.val<464
 · exact (show 448+(j.val-448)=j.val by omega) ▸ shape448 ⟨j.val-448,by omega⟩
 by_cases h464:j.val<480
 · exact (show 464+(j.val-464)=j.val by omega) ▸ shape464 ⟨j.val-464,by omega⟩
 by_cases h480:j.val<496
 · exact (show 480+(j.val-480)=j.val by omega) ▸ shape480 ⟨j.val-480,by omega⟩
 exact (show 496+(j.val-496)=j.val by omega) ▸ shape496 ⟨j.val-496,by omega⟩
#print axioms all_peak_profiles
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
