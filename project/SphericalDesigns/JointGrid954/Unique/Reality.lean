import SphericalDesigns.JointGrid954.Unique.Dict00
import SphericalDesigns.JointGrid954.Unique.Dict01
import SphericalDesigns.JointGrid954.Unique.Dict02
import SphericalDesigns.JointGrid954.Unique.Dict03
import SphericalDesigns.JointGrid954.Unique.Dict04
import SphericalDesigns.JointGrid954.Unique.Dict05
import SphericalDesigns.JointGrid954.Unique.Dict06
import SphericalDesigns.JointGrid954.Unique.Dict07
import SphericalDesigns.JointGrid954.Unique.Complete
import SphericalDesigns.JointGrid954.Semantics
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxRecDepth 65536
set_option maxHeartbeats 2500000
theorem all_original(j:Fin 504):agree j:=by
 by_cases w0:j.val<8
 · exact (show (⟨0+(j.val-0),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_0 ⟨j.val-0,by omega⟩
 by_cases w8:j.val<16
 · exact (show (⟨8+(j.val-8),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_8 ⟨j.val-8,by omega⟩
 by_cases w16:j.val<24
 · exact (show (⟨16+(j.val-16),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_16 ⟨j.val-16,by omega⟩
 by_cases w24:j.val<32
 · exact (show (⟨24+(j.val-24),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_24 ⟨j.val-24,by omega⟩
 by_cases w32:j.val<40
 · exact (show (⟨32+(j.val-32),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_32 ⟨j.val-32,by omega⟩
 by_cases w40:j.val<48
 · exact (show (⟨40+(j.val-40),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_40 ⟨j.val-40,by omega⟩
 by_cases w48:j.val<56
 · exact (show (⟨48+(j.val-48),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_48 ⟨j.val-48,by omega⟩
 by_cases w56:j.val<64
 · exact (show (⟨56+(j.val-56),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_56 ⟨j.val-56,by omega⟩
 by_cases w64:j.val<72
 · exact (show (⟨64+(j.val-64),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_64 ⟨j.val-64,by omega⟩
 by_cases w72:j.val<80
 · exact (show (⟨72+(j.val-72),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_72 ⟨j.val-72,by omega⟩
 by_cases w80:j.val<88
 · exact (show (⟨80+(j.val-80),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_80 ⟨j.val-80,by omega⟩
 by_cases w88:j.val<96
 · exact (show (⟨88+(j.val-88),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_88 ⟨j.val-88,by omega⟩
 by_cases w96:j.val<104
 · exact (show (⟨96+(j.val-96),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_96 ⟨j.val-96,by omega⟩
 by_cases w104:j.val<112
 · exact (show (⟨104+(j.val-104),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_104 ⟨j.val-104,by omega⟩
 by_cases w112:j.val<120
 · exact (show (⟨112+(j.val-112),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_112 ⟨j.val-112,by omega⟩
 by_cases w120:j.val<128
 · exact (show (⟨120+(j.val-120),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_120 ⟨j.val-120,by omega⟩
 by_cases w128:j.val<136
 · exact (show (⟨128+(j.val-128),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_128 ⟨j.val-128,by omega⟩
 by_cases w136:j.val<144
 · exact (show (⟨136+(j.val-136),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_136 ⟨j.val-136,by omega⟩
 by_cases w144:j.val<152
 · exact (show (⟨144+(j.val-144),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_144 ⟨j.val-144,by omega⟩
 by_cases w152:j.val<160
 · exact (show (⟨152+(j.val-152),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_152 ⟨j.val-152,by omega⟩
 by_cases w160:j.val<168
 · exact (show (⟨160+(j.val-160),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_160 ⟨j.val-160,by omega⟩
 by_cases w168:j.val<176
 · exact (show (⟨168+(j.val-168),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_168 ⟨j.val-168,by omega⟩
 by_cases w176:j.val<184
 · exact (show (⟨176+(j.val-176),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_176 ⟨j.val-176,by omega⟩
 by_cases w184:j.val<192
 · exact (show (⟨184+(j.val-184),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_184 ⟨j.val-184,by omega⟩
 by_cases w192:j.val<200
 · exact (show (⟨192+(j.val-192),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_192 ⟨j.val-192,by omega⟩
 by_cases w200:j.val<208
 · exact (show (⟨200+(j.val-200),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_200 ⟨j.val-200,by omega⟩
 by_cases w208:j.val<216
 · exact (show (⟨208+(j.val-208),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_208 ⟨j.val-208,by omega⟩
 by_cases w216:j.val<224
 · exact (show (⟨216+(j.val-216),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_216 ⟨j.val-216,by omega⟩
 by_cases w224:j.val<232
 · exact (show (⟨224+(j.val-224),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_224 ⟨j.val-224,by omega⟩
 by_cases w232:j.val<240
 · exact (show (⟨232+(j.val-232),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_232 ⟨j.val-232,by omega⟩
 by_cases w240:j.val<248
 · exact (show (⟨240+(j.val-240),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_240 ⟨j.val-240,by omega⟩
 by_cases w248:j.val<256
 · exact (show (⟨248+(j.val-248),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_248 ⟨j.val-248,by omega⟩
 by_cases w256:j.val<264
 · exact (show (⟨256+(j.val-256),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_256 ⟨j.val-256,by omega⟩
 by_cases w264:j.val<272
 · exact (show (⟨264+(j.val-264),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_264 ⟨j.val-264,by omega⟩
 by_cases w272:j.val<280
 · exact (show (⟨272+(j.val-272),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_272 ⟨j.val-272,by omega⟩
 by_cases w280:j.val<288
 · exact (show (⟨280+(j.val-280),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_280 ⟨j.val-280,by omega⟩
 by_cases w288:j.val<296
 · exact (show (⟨288+(j.val-288),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_288 ⟨j.val-288,by omega⟩
 by_cases w296:j.val<304
 · exact (show (⟨296+(j.val-296),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_296 ⟨j.val-296,by omega⟩
 by_cases w304:j.val<312
 · exact (show (⟨304+(j.val-304),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_304 ⟨j.val-304,by omega⟩
 by_cases w312:j.val<320
 · exact (show (⟨312+(j.val-312),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_312 ⟨j.val-312,by omega⟩
 by_cases w320:j.val<328
 · exact (show (⟨320+(j.val-320),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_320 ⟨j.val-320,by omega⟩
 by_cases w328:j.val<336
 · exact (show (⟨328+(j.val-328),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_328 ⟨j.val-328,by omega⟩
 by_cases w336:j.val<344
 · exact (show (⟨336+(j.val-336),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_336 ⟨j.val-336,by omega⟩
 by_cases w344:j.val<352
 · exact (show (⟨344+(j.val-344),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_344 ⟨j.val-344,by omega⟩
 by_cases w352:j.val<360
 · exact (show (⟨352+(j.val-352),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_352 ⟨j.val-352,by omega⟩
 by_cases w360:j.val<368
 · exact (show (⟨360+(j.val-360),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_360 ⟨j.val-360,by omega⟩
 by_cases w368:j.val<376
 · exact (show (⟨368+(j.val-368),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_368 ⟨j.val-368,by omega⟩
 by_cases w376:j.val<384
 · exact (show (⟨376+(j.val-376),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_376 ⟨j.val-376,by omega⟩
 by_cases w384:j.val<392
 · exact (show (⟨384+(j.val-384),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_384 ⟨j.val-384,by omega⟩
 by_cases w392:j.val<400
 · exact (show (⟨392+(j.val-392),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_392 ⟨j.val-392,by omega⟩
 by_cases w400:j.val<408
 · exact (show (⟨400+(j.val-400),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_400 ⟨j.val-400,by omega⟩
 by_cases w408:j.val<416
 · exact (show (⟨408+(j.val-408),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_408 ⟨j.val-408,by omega⟩
 by_cases w416:j.val<424
 · exact (show (⟨416+(j.val-416),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_416 ⟨j.val-416,by omega⟩
 by_cases w424:j.val<432
 · exact (show (⟨424+(j.val-424),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_424 ⟨j.val-424,by omega⟩
 by_cases w432:j.val<440
 · exact (show (⟨432+(j.val-432),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_432 ⟨j.val-432,by omega⟩
 by_cases w440:j.val<448
 · exact (show (⟨440+(j.val-440),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_440 ⟨j.val-440,by omega⟩
 by_cases w448:j.val<456
 · exact (show (⟨448+(j.val-448),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_448 ⟨j.val-448,by omega⟩
 by_cases w456:j.val<464
 · exact (show (⟨456+(j.val-456),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_456 ⟨j.val-456,by omega⟩
 by_cases w464:j.val<472
 · exact (show (⟨464+(j.val-464),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_464 ⟨j.val-464,by omega⟩
 by_cases w472:j.val<480
 · exact (show (⟨472+(j.val-472),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_472 ⟨j.val-472,by omega⟩
 by_cases w480:j.val<488
 · exact (show (⟨480+(j.val-480),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_480 ⟨j.val-480,by omega⟩
 by_cases w488:j.val<496
 · exact (show (⟨488+(j.val-488),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_488 ⟨j.val-488,by omega⟩
 exact (show (⟨496+(j.val-496),by omega⟩:Fin 504)=j by ext;simp <;> omega) ▸ rawRow_496 ⟨j.val-496,by omega⟩

theorem true_source_range(j:Fin 504)(k:Fin 15){X Y s:ℝ}
 (inside:(Transition.Geom.atRing (Transition.Geom.Tables.grid sourceIndex) (distIx j)).represented X Y)
 (shape:s^2=1/4+2*(if (distIx j).val=0 then ((X/(mass j.val:ℝ))^2-1/4)/2 else Y/(mass j.val:ℝ))-(X/(mass j.val:ℝ))^2):
 (segment BoxCert.cells[j.val]! k).Holds e ((mass j.val:ℝ)*
  (rawMoment (k.val+1) (X/mass j.val) s-originLinear (k.val+1) (X/mass j.val)
   (if (distIx j).val=0 then ((X/(mass j.val:ℝ))^2-1/4)/2 else Y/(mass j.val:ℝ)))):=by
 have ⟨A,B,C⟩:=all_original j
 have hh:=every_site j k
 have cert:certified (original j) BoxCert.cells[j.val]! k=true:=by
   unfold certified at hh ⊢; rw[A,B,C] at hh; exact hh
 have pos:0<mass j.val:=by
   have v:0<(Transition.Geom.mass0 sourceIndex (distIx j):ℝ):=by
     exact_mod_cast (Transition.Geom.Tables.all_grid sourceIndex (distIx j)).1
   exact_mod_cast v.trans_le (original_lower j)
 exact actual_all (original j) BoxCert.cells[j.val]! k pos cert inside shape
#print axioms true_source_range
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
