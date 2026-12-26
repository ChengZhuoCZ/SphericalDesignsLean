import SphericalDesigns.Mass954.B00
import SphericalDesigns.Mass954.B01
import SphericalDesigns.Mass954.B02
import SphericalDesigns.Mass954.B03
import SphericalDesigns.Mass954.B04
import SphericalDesigns.Mass954.B05
import SphericalDesigns.Mass954.B06
import SphericalDesigns.Mass954.B07
import SphericalDesigns.Mass954.B08
import SphericalDesigns.Mass954.B09
import SphericalDesigns.Mass954.B10
import SphericalDesigns.Mass954.B11
import SphericalDesigns.Mass954.B12
import SphericalDesigns.Mass954.B13
import SphericalDesigns.Mass954.B14
import SphericalDesigns.Mass954.B15
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
set_option maxHeartbeats 1000000
set_option maxRecDepth 65536
theorem all_valid(q:ℕ)(h:q<505):valid q:=by
 by_cases h0:q<32
 · have e:=batch00 ⟨q-0,by omega⟩; change valid (0+(q-0)) at e; rwa[show 0+(q-0)=q by omega] at e
 by_cases h1:q<64
 · have e:=batch01 ⟨q-32,by omega⟩; change valid (32+(q-32)) at e; rwa[show 32+(q-32)=q by omega] at e
 by_cases h2:q<96
 · have e:=batch02 ⟨q-64,by omega⟩; change valid (64+(q-64)) at e; rwa[show 64+(q-64)=q by omega] at e
 by_cases h3:q<128
 · have e:=batch03 ⟨q-96,by omega⟩; change valid (96+(q-96)) at e; rwa[show 96+(q-96)=q by omega] at e
 by_cases h4:q<160
 · have e:=batch04 ⟨q-128,by omega⟩; change valid (128+(q-128)) at e; rwa[show 128+(q-128)=q by omega] at e
 by_cases h5:q<192
 · have e:=batch05 ⟨q-160,by omega⟩; change valid (160+(q-160)) at e; rwa[show 160+(q-160)=q by omega] at e
 by_cases h6:q<224
 · have e:=batch06 ⟨q-192,by omega⟩; change valid (192+(q-192)) at e; rwa[show 192+(q-192)=q by omega] at e
 by_cases h7:q<256
 · have e:=batch07 ⟨q-224,by omega⟩; change valid (224+(q-224)) at e; rwa[show 224+(q-224)=q by omega] at e
 by_cases h8:q<288
 · have e:=batch08 ⟨q-256,by omega⟩; change valid (256+(q-256)) at e; rwa[show 256+(q-256)=q by omega] at e
 by_cases h9:q<320
 · have e:=batch09 ⟨q-288,by omega⟩; change valid (288+(q-288)) at e; rwa[show 288+(q-288)=q by omega] at e
 by_cases h10:q<352
 · have e:=batch10 ⟨q-320,by omega⟩; change valid (320+(q-320)) at e; rwa[show 320+(q-320)=q by omega] at e
 by_cases h11:q<384
 · have e:=batch11 ⟨q-352,by omega⟩; change valid (352+(q-352)) at e; rwa[show 352+(q-352)=q by omega] at e
 by_cases h12:q<416
 · have e:=batch12 ⟨q-384,by omega⟩; change valid (384+(q-384)) at e; rwa[show 384+(q-384)=q by omega] at e
 by_cases h13:q<448
 · have e:=batch13 ⟨q-416,by omega⟩; change valid (416+(q-416)) at e; rwa[show 416+(q-416)=q by omega] at e
 by_cases h14:q<480
 · have e:=batch14 ⟨q-448,by omega⟩; change valid (448+(q-448)) at e; rwa[show 448+(q-448)=q by omega] at e
 have e:=batch15 ⟨q-480,by omega⟩; change valid (480+(q-480)) at e; rwa[show 480+(q-480)=q by omega] at e
theorem actual_prefix(q:ℕ)(h:q≤504) : |cumulative q-(nom q:ℝ)/D| < 1/(D:ℝ) :=
 check_sound _ h _ (all_valid _ (by omega))
theorem actual_error(q:ℕ)(h:q≤504) :
 |discrepancy q-(gridWord q:ℝ)/D| < 1/(D:ℝ) :=by
 have e:=actual_prefix q h
 rw[show discrepancy q-(gridWord q:ℝ)/D= -(cumulative q-(nom q:ℝ)/D) by
   unfold discrepancy gridWord;push_cast;field_simp [show (D:ℝ)≠0 by norm_num[D]];ring,abs_neg]
 exact e
#print axioms actual_error
end SphericalDesigns.Construction.Latitude.PhysicalMass954
