import SphericalDesigns.BoxCenter954.Dict.Prefix0
import SphericalDesigns.BoxCenter954.Dict.Prefix1
import SphericalDesigns.BoxCenter954.Dict.Prefix2
import SphericalDesigns.BoxCenter954.Dict.Prefix3
import SphericalDesigns.BoxCenter954.Dict.Prefix4
import SphericalDesigns.BoxCenter954.Dict.Prefix5
import SphericalDesigns.BoxCenter954.Dict.Prefix6
import SphericalDesigns.BoxCenter954.Dict.Prefix7
import SphericalDesigns.BoxCenter954.Dict.Mass0
import SphericalDesigns.BoxCenter954.Dict.Mass1
import SphericalDesigns.BoxCenter954.Dict.Mass2
import SphericalDesigns.BoxCenter954.Dict.Mass3
import SphericalDesigns.BoxCenter954.Dict.Mass4
import SphericalDesigns.BoxCenter954.Dict.Mass5
import SphericalDesigns.BoxCenter954.Dict.Mass6
import SphericalDesigns.BoxCenter954.Dict.Mass7
import SphericalDesigns.BoxCenter954.Dict.Mass8
import SphericalDesigns.BoxCenter954.Dict.Mass9
import SphericalDesigns.BoxCenter954.Dict.Mass10
import SphericalDesigns.BoxCenter954.Dict.Mass11
import SphericalDesigns.BoxCenter954.Dict.Mass12
import SphericalDesigns.BoxCenter954.Dict.Mass13
import SphericalDesigns.BoxCenter954.Dict.Mass14
import SphericalDesigns.BoxCenter954.Dict.Mass15
import SphericalDesigns.BoxCenter954.Dict.Sour0
import SphericalDesigns.BoxCenter954.Dict.Sour1
import SphericalDesigns.BoxCenter954.Dict.Sour2
import SphericalDesigns.BoxCenter954.Dict.Sour3
import SphericalDesigns.BoxCenter954.Dict.Angular0
import SphericalDesigns.BoxCenter954.Dict.Angular1
import SphericalDesigns.BoxCenter954.Dict.Angular2
import SphericalDesigns.BoxCenter954.Dict.Angular3
import SphericalDesigns.BoxCenter954.Dict.Angular4
import SphericalDesigns.BoxCenter954.Dict.Angular5
import SphericalDesigns.BoxCenter954.Dict.Angular6
import SphericalDesigns.BoxCenter954.Dict.Angular7
import SphericalDesigns.BoxCenter954.Dict.Pulse0
import SphericalDesigns.BoxCenter954.Dict.Pulse1
import SphericalDesigns.BoxCenter954.Dict.Pulse2
import SphericalDesigns.BoxCenter954.Dict.Pulse3
import SphericalDesigns.BoxCenter954.Dict.Pulse4
import SphericalDesigns.BoxCenter954.Dict.Pulse5
import SphericalDesigns.BoxCenter954.Dict.Pulse6
import SphericalDesigns.BoxCenter954.Dict.Pulse7
import SphericalDesigns.BoxCenter954.Dict.Linear0
import SphericalDesigns.BoxCenter954.Dict.Linear1
import SphericalDesigns.BoxCenter954.Dict.Linear2
import SphericalDesigns.BoxCenter954.Dict.Linear3
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords
set_option maxHeartbeats 3500000
theorem prefix_dict(j:Fin 505):condition .prefix j.val:=by
 by_cases b0:j.val<8
 · let w:Fin 8:=⟨j.val-0,by omega⟩;have eq:j.val=0+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_0 w
 by_cases b8:j.val<16
 · let w:Fin 8:=⟨j.val-8,by omega⟩;have eq:j.val=8+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_8 w
 by_cases b16:j.val<24
 · let w:Fin 8:=⟨j.val-16,by omega⟩;have eq:j.val=16+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_16 w
 by_cases b24:j.val<32
 · let w:Fin 8:=⟨j.val-24,by omega⟩;have eq:j.val=24+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_24 w
 by_cases b32:j.val<40
 · let w:Fin 8:=⟨j.val-32,by omega⟩;have eq:j.val=32+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_32 w
 by_cases b40:j.val<48
 · let w:Fin 8:=⟨j.val-40,by omega⟩;have eq:j.val=40+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_40 w
 by_cases b48:j.val<56
 · let w:Fin 8:=⟨j.val-48,by omega⟩;have eq:j.val=48+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_48 w
 by_cases b56:j.val<64
 · let w:Fin 8:=⟨j.val-56,by omega⟩;have eq:j.val=56+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_56 w
 by_cases b64:j.val<72
 · let w:Fin 8:=⟨j.val-64,by omega⟩;have eq:j.val=64+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_64 w
 by_cases b72:j.val<80
 · let w:Fin 8:=⟨j.val-72,by omega⟩;have eq:j.val=72+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_72 w
 by_cases b80:j.val<88
 · let w:Fin 8:=⟨j.val-80,by omega⟩;have eq:j.val=80+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_80 w
 by_cases b88:j.val<96
 · let w:Fin 8:=⟨j.val-88,by omega⟩;have eq:j.val=88+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_88 w
 by_cases b96:j.val<104
 · let w:Fin 8:=⟨j.val-96,by omega⟩;have eq:j.val=96+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_96 w
 by_cases b104:j.val<112
 · let w:Fin 8:=⟨j.val-104,by omega⟩;have eq:j.val=104+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_104 w
 by_cases b112:j.val<120
 · let w:Fin 8:=⟨j.val-112,by omega⟩;have eq:j.val=112+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_112 w
 by_cases b120:j.val<128
 · let w:Fin 8:=⟨j.val-120,by omega⟩;have eq:j.val=120+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_120 w
 by_cases b128:j.val<136
 · let w:Fin 8:=⟨j.val-128,by omega⟩;have eq:j.val=128+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_128 w
 by_cases b136:j.val<144
 · let w:Fin 8:=⟨j.val-136,by omega⟩;have eq:j.val=136+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_136 w
 by_cases b144:j.val<152
 · let w:Fin 8:=⟨j.val-144,by omega⟩;have eq:j.val=144+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_144 w
 by_cases b152:j.val<160
 · let w:Fin 8:=⟨j.val-152,by omega⟩;have eq:j.val=152+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_152 w
 by_cases b160:j.val<168
 · let w:Fin 8:=⟨j.val-160,by omega⟩;have eq:j.val=160+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_160 w
 by_cases b168:j.val<176
 · let w:Fin 8:=⟨j.val-168,by omega⟩;have eq:j.val=168+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_168 w
 by_cases b176:j.val<184
 · let w:Fin 8:=⟨j.val-176,by omega⟩;have eq:j.val=176+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_176 w
 by_cases b184:j.val<192
 · let w:Fin 8:=⟨j.val-184,by omega⟩;have eq:j.val=184+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_184 w
 by_cases b192:j.val<200
 · let w:Fin 8:=⟨j.val-192,by omega⟩;have eq:j.val=192+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_192 w
 by_cases b200:j.val<208
 · let w:Fin 8:=⟨j.val-200,by omega⟩;have eq:j.val=200+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_200 w
 by_cases b208:j.val<216
 · let w:Fin 8:=⟨j.val-208,by omega⟩;have eq:j.val=208+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_208 w
 by_cases b216:j.val<224
 · let w:Fin 8:=⟨j.val-216,by omega⟩;have eq:j.val=216+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_216 w
 by_cases b224:j.val<232
 · let w:Fin 8:=⟨j.val-224,by omega⟩;have eq:j.val=224+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_224 w
 by_cases b232:j.val<240
 · let w:Fin 8:=⟨j.val-232,by omega⟩;have eq:j.val=232+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_232 w
 by_cases b240:j.val<248
 · let w:Fin 8:=⟨j.val-240,by omega⟩;have eq:j.val=240+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_240 w
 by_cases b248:j.val<256
 · let w:Fin 8:=⟨j.val-248,by omega⟩;have eq:j.val=248+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_248 w
 by_cases b256:j.val<264
 · let w:Fin 8:=⟨j.val-256,by omega⟩;have eq:j.val=256+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_256 w
 by_cases b264:j.val<272
 · let w:Fin 8:=⟨j.val-264,by omega⟩;have eq:j.val=264+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_264 w
 by_cases b272:j.val<280
 · let w:Fin 8:=⟨j.val-272,by omega⟩;have eq:j.val=272+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_272 w
 by_cases b280:j.val<288
 · let w:Fin 8:=⟨j.val-280,by omega⟩;have eq:j.val=280+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_280 w
 by_cases b288:j.val<296
 · let w:Fin 8:=⟨j.val-288,by omega⟩;have eq:j.val=288+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_288 w
 by_cases b296:j.val<304
 · let w:Fin 8:=⟨j.val-296,by omega⟩;have eq:j.val=296+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_296 w
 by_cases b304:j.val<312
 · let w:Fin 8:=⟨j.val-304,by omega⟩;have eq:j.val=304+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_304 w
 by_cases b312:j.val<320
 · let w:Fin 8:=⟨j.val-312,by omega⟩;have eq:j.val=312+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_312 w
 by_cases b320:j.val<328
 · let w:Fin 8:=⟨j.val-320,by omega⟩;have eq:j.val=320+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_320 w
 by_cases b328:j.val<336
 · let w:Fin 8:=⟨j.val-328,by omega⟩;have eq:j.val=328+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_328 w
 by_cases b336:j.val<344
 · let w:Fin 8:=⟨j.val-336,by omega⟩;have eq:j.val=336+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_336 w
 by_cases b344:j.val<352
 · let w:Fin 8:=⟨j.val-344,by omega⟩;have eq:j.val=344+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_344 w
 by_cases b352:j.val<360
 · let w:Fin 8:=⟨j.val-352,by omega⟩;have eq:j.val=352+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_352 w
 by_cases b360:j.val<368
 · let w:Fin 8:=⟨j.val-360,by omega⟩;have eq:j.val=360+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_360 w
 by_cases b368:j.val<376
 · let w:Fin 8:=⟨j.val-368,by omega⟩;have eq:j.val=368+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_368 w
 by_cases b376:j.val<384
 · let w:Fin 8:=⟨j.val-376,by omega⟩;have eq:j.val=376+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_376 w
 by_cases b384:j.val<392
 · let w:Fin 8:=⟨j.val-384,by omega⟩;have eq:j.val=384+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_384 w
 by_cases b392:j.val<400
 · let w:Fin 8:=⟨j.val-392,by omega⟩;have eq:j.val=392+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_392 w
 by_cases b400:j.val<408
 · let w:Fin 8:=⟨j.val-400,by omega⟩;have eq:j.val=400+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_400 w
 by_cases b408:j.val<416
 · let w:Fin 8:=⟨j.val-408,by omega⟩;have eq:j.val=408+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_408 w
 by_cases b416:j.val<424
 · let w:Fin 8:=⟨j.val-416,by omega⟩;have eq:j.val=416+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_416 w
 by_cases b424:j.val<432
 · let w:Fin 8:=⟨j.val-424,by omega⟩;have eq:j.val=424+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_424 w
 by_cases b432:j.val<440
 · let w:Fin 8:=⟨j.val-432,by omega⟩;have eq:j.val=432+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_432 w
 by_cases b440:j.val<448
 · let w:Fin 8:=⟨j.val-440,by omega⟩;have eq:j.val=440+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_440 w
 by_cases b448:j.val<456
 · let w:Fin 8:=⟨j.val-448,by omega⟩;have eq:j.val=448+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_448 w
 by_cases b456:j.val<464
 · let w:Fin 8:=⟨j.val-456,by omega⟩;have eq:j.val=456+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_456 w
 by_cases b464:j.val<472
 · let w:Fin 8:=⟨j.val-464,by omega⟩;have eq:j.val=464+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_464 w
 by_cases b472:j.val<480
 · let w:Fin 8:=⟨j.val-472,by omega⟩;have eq:j.val=472+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_472 w
 by_cases b480:j.val<488
 · let w:Fin 8:=⟨j.val-480,by omega⟩;have eq:j.val=480+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_480 w
 by_cases b488:j.val<496
 · let w:Fin 8:=⟨j.val-488,by omega⟩;have eq:j.val=488+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_488 w
 by_cases b496:j.val<504
 · let w:Fin 8:=⟨j.val-496,by omega⟩;have eq:j.val=496+w.val:=by dsimp[w];omega
   rw[eq];exact prefix_check_496 w
 let w:Fin 1:=⟨j.val-504,by omega⟩;have eq:j.val=504+w.val:=by dsimp[w];omega
 rw[eq];exact prefix_check_504 w
theorem mass_dict(j:Fin 1009):condition .mass j.val:=by
 by_cases b0:j.val<8
 · let w:Fin 8:=⟨j.val-0,by omega⟩;have eq:j.val=0+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_0 w
 by_cases b8:j.val<16
 · let w:Fin 8:=⟨j.val-8,by omega⟩;have eq:j.val=8+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_8 w
 by_cases b16:j.val<24
 · let w:Fin 8:=⟨j.val-16,by omega⟩;have eq:j.val=16+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_16 w
 by_cases b24:j.val<32
 · let w:Fin 8:=⟨j.val-24,by omega⟩;have eq:j.val=24+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_24 w
 by_cases b32:j.val<40
 · let w:Fin 8:=⟨j.val-32,by omega⟩;have eq:j.val=32+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_32 w
 by_cases b40:j.val<48
 · let w:Fin 8:=⟨j.val-40,by omega⟩;have eq:j.val=40+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_40 w
 by_cases b48:j.val<56
 · let w:Fin 8:=⟨j.val-48,by omega⟩;have eq:j.val=48+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_48 w
 by_cases b56:j.val<64
 · let w:Fin 8:=⟨j.val-56,by omega⟩;have eq:j.val=56+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_56 w
 by_cases b64:j.val<72
 · let w:Fin 8:=⟨j.val-64,by omega⟩;have eq:j.val=64+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_64 w
 by_cases b72:j.val<80
 · let w:Fin 8:=⟨j.val-72,by omega⟩;have eq:j.val=72+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_72 w
 by_cases b80:j.val<88
 · let w:Fin 8:=⟨j.val-80,by omega⟩;have eq:j.val=80+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_80 w
 by_cases b88:j.val<96
 · let w:Fin 8:=⟨j.val-88,by omega⟩;have eq:j.val=88+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_88 w
 by_cases b96:j.val<104
 · let w:Fin 8:=⟨j.val-96,by omega⟩;have eq:j.val=96+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_96 w
 by_cases b104:j.val<112
 · let w:Fin 8:=⟨j.val-104,by omega⟩;have eq:j.val=104+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_104 w
 by_cases b112:j.val<120
 · let w:Fin 8:=⟨j.val-112,by omega⟩;have eq:j.val=112+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_112 w
 by_cases b120:j.val<128
 · let w:Fin 8:=⟨j.val-120,by omega⟩;have eq:j.val=120+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_120 w
 by_cases b128:j.val<136
 · let w:Fin 8:=⟨j.val-128,by omega⟩;have eq:j.val=128+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_128 w
 by_cases b136:j.val<144
 · let w:Fin 8:=⟨j.val-136,by omega⟩;have eq:j.val=136+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_136 w
 by_cases b144:j.val<152
 · let w:Fin 8:=⟨j.val-144,by omega⟩;have eq:j.val=144+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_144 w
 by_cases b152:j.val<160
 · let w:Fin 8:=⟨j.val-152,by omega⟩;have eq:j.val=152+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_152 w
 by_cases b160:j.val<168
 · let w:Fin 8:=⟨j.val-160,by omega⟩;have eq:j.val=160+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_160 w
 by_cases b168:j.val<176
 · let w:Fin 8:=⟨j.val-168,by omega⟩;have eq:j.val=168+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_168 w
 by_cases b176:j.val<184
 · let w:Fin 8:=⟨j.val-176,by omega⟩;have eq:j.val=176+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_176 w
 by_cases b184:j.val<192
 · let w:Fin 8:=⟨j.val-184,by omega⟩;have eq:j.val=184+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_184 w
 by_cases b192:j.val<200
 · let w:Fin 8:=⟨j.val-192,by omega⟩;have eq:j.val=192+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_192 w
 by_cases b200:j.val<208
 · let w:Fin 8:=⟨j.val-200,by omega⟩;have eq:j.val=200+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_200 w
 by_cases b208:j.val<216
 · let w:Fin 8:=⟨j.val-208,by omega⟩;have eq:j.val=208+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_208 w
 by_cases b216:j.val<224
 · let w:Fin 8:=⟨j.val-216,by omega⟩;have eq:j.val=216+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_216 w
 by_cases b224:j.val<232
 · let w:Fin 8:=⟨j.val-224,by omega⟩;have eq:j.val=224+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_224 w
 by_cases b232:j.val<240
 · let w:Fin 8:=⟨j.val-232,by omega⟩;have eq:j.val=232+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_232 w
 by_cases b240:j.val<248
 · let w:Fin 8:=⟨j.val-240,by omega⟩;have eq:j.val=240+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_240 w
 by_cases b248:j.val<256
 · let w:Fin 8:=⟨j.val-248,by omega⟩;have eq:j.val=248+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_248 w
 by_cases b256:j.val<264
 · let w:Fin 8:=⟨j.val-256,by omega⟩;have eq:j.val=256+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_256 w
 by_cases b264:j.val<272
 · let w:Fin 8:=⟨j.val-264,by omega⟩;have eq:j.val=264+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_264 w
 by_cases b272:j.val<280
 · let w:Fin 8:=⟨j.val-272,by omega⟩;have eq:j.val=272+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_272 w
 by_cases b280:j.val<288
 · let w:Fin 8:=⟨j.val-280,by omega⟩;have eq:j.val=280+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_280 w
 by_cases b288:j.val<296
 · let w:Fin 8:=⟨j.val-288,by omega⟩;have eq:j.val=288+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_288 w
 by_cases b296:j.val<304
 · let w:Fin 8:=⟨j.val-296,by omega⟩;have eq:j.val=296+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_296 w
 by_cases b304:j.val<312
 · let w:Fin 8:=⟨j.val-304,by omega⟩;have eq:j.val=304+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_304 w
 by_cases b312:j.val<320
 · let w:Fin 8:=⟨j.val-312,by omega⟩;have eq:j.val=312+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_312 w
 by_cases b320:j.val<328
 · let w:Fin 8:=⟨j.val-320,by omega⟩;have eq:j.val=320+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_320 w
 by_cases b328:j.val<336
 · let w:Fin 8:=⟨j.val-328,by omega⟩;have eq:j.val=328+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_328 w
 by_cases b336:j.val<344
 · let w:Fin 8:=⟨j.val-336,by omega⟩;have eq:j.val=336+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_336 w
 by_cases b344:j.val<352
 · let w:Fin 8:=⟨j.val-344,by omega⟩;have eq:j.val=344+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_344 w
 by_cases b352:j.val<360
 · let w:Fin 8:=⟨j.val-352,by omega⟩;have eq:j.val=352+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_352 w
 by_cases b360:j.val<368
 · let w:Fin 8:=⟨j.val-360,by omega⟩;have eq:j.val=360+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_360 w
 by_cases b368:j.val<376
 · let w:Fin 8:=⟨j.val-368,by omega⟩;have eq:j.val=368+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_368 w
 by_cases b376:j.val<384
 · let w:Fin 8:=⟨j.val-376,by omega⟩;have eq:j.val=376+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_376 w
 by_cases b384:j.val<392
 · let w:Fin 8:=⟨j.val-384,by omega⟩;have eq:j.val=384+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_384 w
 by_cases b392:j.val<400
 · let w:Fin 8:=⟨j.val-392,by omega⟩;have eq:j.val=392+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_392 w
 by_cases b400:j.val<408
 · let w:Fin 8:=⟨j.val-400,by omega⟩;have eq:j.val=400+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_400 w
 by_cases b408:j.val<416
 · let w:Fin 8:=⟨j.val-408,by omega⟩;have eq:j.val=408+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_408 w
 by_cases b416:j.val<424
 · let w:Fin 8:=⟨j.val-416,by omega⟩;have eq:j.val=416+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_416 w
 by_cases b424:j.val<432
 · let w:Fin 8:=⟨j.val-424,by omega⟩;have eq:j.val=424+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_424 w
 by_cases b432:j.val<440
 · let w:Fin 8:=⟨j.val-432,by omega⟩;have eq:j.val=432+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_432 w
 by_cases b440:j.val<448
 · let w:Fin 8:=⟨j.val-440,by omega⟩;have eq:j.val=440+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_440 w
 by_cases b448:j.val<456
 · let w:Fin 8:=⟨j.val-448,by omega⟩;have eq:j.val=448+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_448 w
 by_cases b456:j.val<464
 · let w:Fin 8:=⟨j.val-456,by omega⟩;have eq:j.val=456+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_456 w
 by_cases b464:j.val<472
 · let w:Fin 8:=⟨j.val-464,by omega⟩;have eq:j.val=464+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_464 w
 by_cases b472:j.val<480
 · let w:Fin 8:=⟨j.val-472,by omega⟩;have eq:j.val=472+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_472 w
 by_cases b480:j.val<488
 · let w:Fin 8:=⟨j.val-480,by omega⟩;have eq:j.val=480+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_480 w
 by_cases b488:j.val<496
 · let w:Fin 8:=⟨j.val-488,by omega⟩;have eq:j.val=488+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_488 w
 by_cases b496:j.val<504
 · let w:Fin 8:=⟨j.val-496,by omega⟩;have eq:j.val=496+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_496 w
 by_cases b504:j.val<512
 · let w:Fin 8:=⟨j.val-504,by omega⟩;have eq:j.val=504+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_504 w
 by_cases b512:j.val<520
 · let w:Fin 8:=⟨j.val-512,by omega⟩;have eq:j.val=512+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_512 w
 by_cases b520:j.val<528
 · let w:Fin 8:=⟨j.val-520,by omega⟩;have eq:j.val=520+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_520 w
 by_cases b528:j.val<536
 · let w:Fin 8:=⟨j.val-528,by omega⟩;have eq:j.val=528+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_528 w
 by_cases b536:j.val<544
 · let w:Fin 8:=⟨j.val-536,by omega⟩;have eq:j.val=536+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_536 w
 by_cases b544:j.val<552
 · let w:Fin 8:=⟨j.val-544,by omega⟩;have eq:j.val=544+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_544 w
 by_cases b552:j.val<560
 · let w:Fin 8:=⟨j.val-552,by omega⟩;have eq:j.val=552+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_552 w
 by_cases b560:j.val<568
 · let w:Fin 8:=⟨j.val-560,by omega⟩;have eq:j.val=560+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_560 w
 by_cases b568:j.val<576
 · let w:Fin 8:=⟨j.val-568,by omega⟩;have eq:j.val=568+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_568 w
 by_cases b576:j.val<584
 · let w:Fin 8:=⟨j.val-576,by omega⟩;have eq:j.val=576+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_576 w
 by_cases b584:j.val<592
 · let w:Fin 8:=⟨j.val-584,by omega⟩;have eq:j.val=584+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_584 w
 by_cases b592:j.val<600
 · let w:Fin 8:=⟨j.val-592,by omega⟩;have eq:j.val=592+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_592 w
 by_cases b600:j.val<608
 · let w:Fin 8:=⟨j.val-600,by omega⟩;have eq:j.val=600+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_600 w
 by_cases b608:j.val<616
 · let w:Fin 8:=⟨j.val-608,by omega⟩;have eq:j.val=608+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_608 w
 by_cases b616:j.val<624
 · let w:Fin 8:=⟨j.val-616,by omega⟩;have eq:j.val=616+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_616 w
 by_cases b624:j.val<632
 · let w:Fin 8:=⟨j.val-624,by omega⟩;have eq:j.val=624+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_624 w
 by_cases b632:j.val<640
 · let w:Fin 8:=⟨j.val-632,by omega⟩;have eq:j.val=632+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_632 w
 by_cases b640:j.val<648
 · let w:Fin 8:=⟨j.val-640,by omega⟩;have eq:j.val=640+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_640 w
 by_cases b648:j.val<656
 · let w:Fin 8:=⟨j.val-648,by omega⟩;have eq:j.val=648+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_648 w
 by_cases b656:j.val<664
 · let w:Fin 8:=⟨j.val-656,by omega⟩;have eq:j.val=656+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_656 w
 by_cases b664:j.val<672
 · let w:Fin 8:=⟨j.val-664,by omega⟩;have eq:j.val=664+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_664 w
 by_cases b672:j.val<680
 · let w:Fin 8:=⟨j.val-672,by omega⟩;have eq:j.val=672+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_672 w
 by_cases b680:j.val<688
 · let w:Fin 8:=⟨j.val-680,by omega⟩;have eq:j.val=680+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_680 w
 by_cases b688:j.val<696
 · let w:Fin 8:=⟨j.val-688,by omega⟩;have eq:j.val=688+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_688 w
 by_cases b696:j.val<704
 · let w:Fin 8:=⟨j.val-696,by omega⟩;have eq:j.val=696+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_696 w
 by_cases b704:j.val<712
 · let w:Fin 8:=⟨j.val-704,by omega⟩;have eq:j.val=704+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_704 w
 by_cases b712:j.val<720
 · let w:Fin 8:=⟨j.val-712,by omega⟩;have eq:j.val=712+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_712 w
 by_cases b720:j.val<728
 · let w:Fin 8:=⟨j.val-720,by omega⟩;have eq:j.val=720+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_720 w
 by_cases b728:j.val<736
 · let w:Fin 8:=⟨j.val-728,by omega⟩;have eq:j.val=728+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_728 w
 by_cases b736:j.val<744
 · let w:Fin 8:=⟨j.val-736,by omega⟩;have eq:j.val=736+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_736 w
 by_cases b744:j.val<752
 · let w:Fin 8:=⟨j.val-744,by omega⟩;have eq:j.val=744+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_744 w
 by_cases b752:j.val<760
 · let w:Fin 8:=⟨j.val-752,by omega⟩;have eq:j.val=752+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_752 w
 by_cases b760:j.val<768
 · let w:Fin 8:=⟨j.val-760,by omega⟩;have eq:j.val=760+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_760 w
 by_cases b768:j.val<776
 · let w:Fin 8:=⟨j.val-768,by omega⟩;have eq:j.val=768+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_768 w
 by_cases b776:j.val<784
 · let w:Fin 8:=⟨j.val-776,by omega⟩;have eq:j.val=776+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_776 w
 by_cases b784:j.val<792
 · let w:Fin 8:=⟨j.val-784,by omega⟩;have eq:j.val=784+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_784 w
 by_cases b792:j.val<800
 · let w:Fin 8:=⟨j.val-792,by omega⟩;have eq:j.val=792+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_792 w
 by_cases b800:j.val<808
 · let w:Fin 8:=⟨j.val-800,by omega⟩;have eq:j.val=800+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_800 w
 by_cases b808:j.val<816
 · let w:Fin 8:=⟨j.val-808,by omega⟩;have eq:j.val=808+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_808 w
 by_cases b816:j.val<824
 · let w:Fin 8:=⟨j.val-816,by omega⟩;have eq:j.val=816+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_816 w
 by_cases b824:j.val<832
 · let w:Fin 8:=⟨j.val-824,by omega⟩;have eq:j.val=824+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_824 w
 by_cases b832:j.val<840
 · let w:Fin 8:=⟨j.val-832,by omega⟩;have eq:j.val=832+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_832 w
 by_cases b840:j.val<848
 · let w:Fin 8:=⟨j.val-840,by omega⟩;have eq:j.val=840+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_840 w
 by_cases b848:j.val<856
 · let w:Fin 8:=⟨j.val-848,by omega⟩;have eq:j.val=848+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_848 w
 by_cases b856:j.val<864
 · let w:Fin 8:=⟨j.val-856,by omega⟩;have eq:j.val=856+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_856 w
 by_cases b864:j.val<872
 · let w:Fin 8:=⟨j.val-864,by omega⟩;have eq:j.val=864+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_864 w
 by_cases b872:j.val<880
 · let w:Fin 8:=⟨j.val-872,by omega⟩;have eq:j.val=872+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_872 w
 by_cases b880:j.val<888
 · let w:Fin 8:=⟨j.val-880,by omega⟩;have eq:j.val=880+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_880 w
 by_cases b888:j.val<896
 · let w:Fin 8:=⟨j.val-888,by omega⟩;have eq:j.val=888+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_888 w
 by_cases b896:j.val<904
 · let w:Fin 8:=⟨j.val-896,by omega⟩;have eq:j.val=896+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_896 w
 by_cases b904:j.val<912
 · let w:Fin 8:=⟨j.val-904,by omega⟩;have eq:j.val=904+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_904 w
 by_cases b912:j.val<920
 · let w:Fin 8:=⟨j.val-912,by omega⟩;have eq:j.val=912+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_912 w
 by_cases b920:j.val<928
 · let w:Fin 8:=⟨j.val-920,by omega⟩;have eq:j.val=920+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_920 w
 by_cases b928:j.val<936
 · let w:Fin 8:=⟨j.val-928,by omega⟩;have eq:j.val=928+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_928 w
 by_cases b936:j.val<944
 · let w:Fin 8:=⟨j.val-936,by omega⟩;have eq:j.val=936+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_936 w
 by_cases b944:j.val<952
 · let w:Fin 8:=⟨j.val-944,by omega⟩;have eq:j.val=944+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_944 w
 by_cases b952:j.val<960
 · let w:Fin 8:=⟨j.val-952,by omega⟩;have eq:j.val=952+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_952 w
 by_cases b960:j.val<968
 · let w:Fin 8:=⟨j.val-960,by omega⟩;have eq:j.val=960+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_960 w
 by_cases b968:j.val<976
 · let w:Fin 8:=⟨j.val-968,by omega⟩;have eq:j.val=968+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_968 w
 by_cases b976:j.val<984
 · let w:Fin 8:=⟨j.val-976,by omega⟩;have eq:j.val=976+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_976 w
 by_cases b984:j.val<992
 · let w:Fin 8:=⟨j.val-984,by omega⟩;have eq:j.val=984+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_984 w
 by_cases b992:j.val<1000
 · let w:Fin 8:=⟨j.val-992,by omega⟩;have eq:j.val=992+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_992 w
 by_cases b1000:j.val<1008
 · let w:Fin 8:=⟨j.val-1000,by omega⟩;have eq:j.val=1000+w.val:=by dsimp[w];omega
   rw[eq];exact mass_check_1000 w
 let w:Fin 1:=⟨j.val-1008,by omega⟩;have eq:j.val=1008+w.val:=by dsimp[w];omega
 rw[eq];exact mass_check_1008 w
theorem sour_dict(j:Fin 250):condition .sour j.val:=by
 by_cases b0:j.val<8
 · let w:Fin 8:=⟨j.val-0,by omega⟩;have eq:j.val=0+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_0 w
 by_cases b8:j.val<16
 · let w:Fin 8:=⟨j.val-8,by omega⟩;have eq:j.val=8+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_8 w
 by_cases b16:j.val<24
 · let w:Fin 8:=⟨j.val-16,by omega⟩;have eq:j.val=16+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_16 w
 by_cases b24:j.val<32
 · let w:Fin 8:=⟨j.val-24,by omega⟩;have eq:j.val=24+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_24 w
 by_cases b32:j.val<40
 · let w:Fin 8:=⟨j.val-32,by omega⟩;have eq:j.val=32+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_32 w
 by_cases b40:j.val<48
 · let w:Fin 8:=⟨j.val-40,by omega⟩;have eq:j.val=40+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_40 w
 by_cases b48:j.val<56
 · let w:Fin 8:=⟨j.val-48,by omega⟩;have eq:j.val=48+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_48 w
 by_cases b56:j.val<64
 · let w:Fin 8:=⟨j.val-56,by omega⟩;have eq:j.val=56+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_56 w
 by_cases b64:j.val<72
 · let w:Fin 8:=⟨j.val-64,by omega⟩;have eq:j.val=64+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_64 w
 by_cases b72:j.val<80
 · let w:Fin 8:=⟨j.val-72,by omega⟩;have eq:j.val=72+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_72 w
 by_cases b80:j.val<88
 · let w:Fin 8:=⟨j.val-80,by omega⟩;have eq:j.val=80+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_80 w
 by_cases b88:j.val<96
 · let w:Fin 8:=⟨j.val-88,by omega⟩;have eq:j.val=88+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_88 w
 by_cases b96:j.val<104
 · let w:Fin 8:=⟨j.val-96,by omega⟩;have eq:j.val=96+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_96 w
 by_cases b104:j.val<112
 · let w:Fin 8:=⟨j.val-104,by omega⟩;have eq:j.val=104+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_104 w
 by_cases b112:j.val<120
 · let w:Fin 8:=⟨j.val-112,by omega⟩;have eq:j.val=112+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_112 w
 by_cases b120:j.val<128
 · let w:Fin 8:=⟨j.val-120,by omega⟩;have eq:j.val=120+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_120 w
 by_cases b128:j.val<136
 · let w:Fin 8:=⟨j.val-128,by omega⟩;have eq:j.val=128+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_128 w
 by_cases b136:j.val<144
 · let w:Fin 8:=⟨j.val-136,by omega⟩;have eq:j.val=136+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_136 w
 by_cases b144:j.val<152
 · let w:Fin 8:=⟨j.val-144,by omega⟩;have eq:j.val=144+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_144 w
 by_cases b152:j.val<160
 · let w:Fin 8:=⟨j.val-152,by omega⟩;have eq:j.val=152+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_152 w
 by_cases b160:j.val<168
 · let w:Fin 8:=⟨j.val-160,by omega⟩;have eq:j.val=160+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_160 w
 by_cases b168:j.val<176
 · let w:Fin 8:=⟨j.val-168,by omega⟩;have eq:j.val=168+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_168 w
 by_cases b176:j.val<184
 · let w:Fin 8:=⟨j.val-176,by omega⟩;have eq:j.val=176+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_176 w
 by_cases b184:j.val<192
 · let w:Fin 8:=⟨j.val-184,by omega⟩;have eq:j.val=184+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_184 w
 by_cases b192:j.val<200
 · let w:Fin 8:=⟨j.val-192,by omega⟩;have eq:j.val=192+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_192 w
 by_cases b200:j.val<208
 · let w:Fin 8:=⟨j.val-200,by omega⟩;have eq:j.val=200+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_200 w
 by_cases b208:j.val<216
 · let w:Fin 8:=⟨j.val-208,by omega⟩;have eq:j.val=208+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_208 w
 by_cases b216:j.val<224
 · let w:Fin 8:=⟨j.val-216,by omega⟩;have eq:j.val=216+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_216 w
 by_cases b224:j.val<232
 · let w:Fin 8:=⟨j.val-224,by omega⟩;have eq:j.val=224+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_224 w
 by_cases b232:j.val<240
 · let w:Fin 8:=⟨j.val-232,by omega⟩;have eq:j.val=232+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_232 w
 by_cases b240:j.val<248
 · let w:Fin 8:=⟨j.val-240,by omega⟩;have eq:j.val=240+w.val:=by dsimp[w];omega
   rw[eq];exact sour_check_240 w
 let w:Fin 2:=⟨j.val-248,by omega⟩;have eq:j.val=248+w.val:=by dsimp[w];omega
 rw[eq];exact sour_check_248 w
theorem angular_dict(j:Fin 504):condition .angular j.val:=by
 by_cases b0:j.val<8
 · let w:Fin 8:=⟨j.val-0,by omega⟩;have eq:j.val=0+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_0 w
 by_cases b8:j.val<16
 · let w:Fin 8:=⟨j.val-8,by omega⟩;have eq:j.val=8+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_8 w
 by_cases b16:j.val<24
 · let w:Fin 8:=⟨j.val-16,by omega⟩;have eq:j.val=16+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_16 w
 by_cases b24:j.val<32
 · let w:Fin 8:=⟨j.val-24,by omega⟩;have eq:j.val=24+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_24 w
 by_cases b32:j.val<40
 · let w:Fin 8:=⟨j.val-32,by omega⟩;have eq:j.val=32+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_32 w
 by_cases b40:j.val<48
 · let w:Fin 8:=⟨j.val-40,by omega⟩;have eq:j.val=40+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_40 w
 by_cases b48:j.val<56
 · let w:Fin 8:=⟨j.val-48,by omega⟩;have eq:j.val=48+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_48 w
 by_cases b56:j.val<64
 · let w:Fin 8:=⟨j.val-56,by omega⟩;have eq:j.val=56+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_56 w
 by_cases b64:j.val<72
 · let w:Fin 8:=⟨j.val-64,by omega⟩;have eq:j.val=64+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_64 w
 by_cases b72:j.val<80
 · let w:Fin 8:=⟨j.val-72,by omega⟩;have eq:j.val=72+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_72 w
 by_cases b80:j.val<88
 · let w:Fin 8:=⟨j.val-80,by omega⟩;have eq:j.val=80+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_80 w
 by_cases b88:j.val<96
 · let w:Fin 8:=⟨j.val-88,by omega⟩;have eq:j.val=88+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_88 w
 by_cases b96:j.val<104
 · let w:Fin 8:=⟨j.val-96,by omega⟩;have eq:j.val=96+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_96 w
 by_cases b104:j.val<112
 · let w:Fin 8:=⟨j.val-104,by omega⟩;have eq:j.val=104+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_104 w
 by_cases b112:j.val<120
 · let w:Fin 8:=⟨j.val-112,by omega⟩;have eq:j.val=112+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_112 w
 by_cases b120:j.val<128
 · let w:Fin 8:=⟨j.val-120,by omega⟩;have eq:j.val=120+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_120 w
 by_cases b128:j.val<136
 · let w:Fin 8:=⟨j.val-128,by omega⟩;have eq:j.val=128+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_128 w
 by_cases b136:j.val<144
 · let w:Fin 8:=⟨j.val-136,by omega⟩;have eq:j.val=136+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_136 w
 by_cases b144:j.val<152
 · let w:Fin 8:=⟨j.val-144,by omega⟩;have eq:j.val=144+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_144 w
 by_cases b152:j.val<160
 · let w:Fin 8:=⟨j.val-152,by omega⟩;have eq:j.val=152+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_152 w
 by_cases b160:j.val<168
 · let w:Fin 8:=⟨j.val-160,by omega⟩;have eq:j.val=160+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_160 w
 by_cases b168:j.val<176
 · let w:Fin 8:=⟨j.val-168,by omega⟩;have eq:j.val=168+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_168 w
 by_cases b176:j.val<184
 · let w:Fin 8:=⟨j.val-176,by omega⟩;have eq:j.val=176+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_176 w
 by_cases b184:j.val<192
 · let w:Fin 8:=⟨j.val-184,by omega⟩;have eq:j.val=184+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_184 w
 by_cases b192:j.val<200
 · let w:Fin 8:=⟨j.val-192,by omega⟩;have eq:j.val=192+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_192 w
 by_cases b200:j.val<208
 · let w:Fin 8:=⟨j.val-200,by omega⟩;have eq:j.val=200+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_200 w
 by_cases b208:j.val<216
 · let w:Fin 8:=⟨j.val-208,by omega⟩;have eq:j.val=208+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_208 w
 by_cases b216:j.val<224
 · let w:Fin 8:=⟨j.val-216,by omega⟩;have eq:j.val=216+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_216 w
 by_cases b224:j.val<232
 · let w:Fin 8:=⟨j.val-224,by omega⟩;have eq:j.val=224+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_224 w
 by_cases b232:j.val<240
 · let w:Fin 8:=⟨j.val-232,by omega⟩;have eq:j.val=232+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_232 w
 by_cases b240:j.val<248
 · let w:Fin 8:=⟨j.val-240,by omega⟩;have eq:j.val=240+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_240 w
 by_cases b248:j.val<256
 · let w:Fin 8:=⟨j.val-248,by omega⟩;have eq:j.val=248+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_248 w
 by_cases b256:j.val<264
 · let w:Fin 8:=⟨j.val-256,by omega⟩;have eq:j.val=256+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_256 w
 by_cases b264:j.val<272
 · let w:Fin 8:=⟨j.val-264,by omega⟩;have eq:j.val=264+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_264 w
 by_cases b272:j.val<280
 · let w:Fin 8:=⟨j.val-272,by omega⟩;have eq:j.val=272+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_272 w
 by_cases b280:j.val<288
 · let w:Fin 8:=⟨j.val-280,by omega⟩;have eq:j.val=280+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_280 w
 by_cases b288:j.val<296
 · let w:Fin 8:=⟨j.val-288,by omega⟩;have eq:j.val=288+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_288 w
 by_cases b296:j.val<304
 · let w:Fin 8:=⟨j.val-296,by omega⟩;have eq:j.val=296+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_296 w
 by_cases b304:j.val<312
 · let w:Fin 8:=⟨j.val-304,by omega⟩;have eq:j.val=304+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_304 w
 by_cases b312:j.val<320
 · let w:Fin 8:=⟨j.val-312,by omega⟩;have eq:j.val=312+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_312 w
 by_cases b320:j.val<328
 · let w:Fin 8:=⟨j.val-320,by omega⟩;have eq:j.val=320+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_320 w
 by_cases b328:j.val<336
 · let w:Fin 8:=⟨j.val-328,by omega⟩;have eq:j.val=328+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_328 w
 by_cases b336:j.val<344
 · let w:Fin 8:=⟨j.val-336,by omega⟩;have eq:j.val=336+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_336 w
 by_cases b344:j.val<352
 · let w:Fin 8:=⟨j.val-344,by omega⟩;have eq:j.val=344+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_344 w
 by_cases b352:j.val<360
 · let w:Fin 8:=⟨j.val-352,by omega⟩;have eq:j.val=352+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_352 w
 by_cases b360:j.val<368
 · let w:Fin 8:=⟨j.val-360,by omega⟩;have eq:j.val=360+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_360 w
 by_cases b368:j.val<376
 · let w:Fin 8:=⟨j.val-368,by omega⟩;have eq:j.val=368+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_368 w
 by_cases b376:j.val<384
 · let w:Fin 8:=⟨j.val-376,by omega⟩;have eq:j.val=376+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_376 w
 by_cases b384:j.val<392
 · let w:Fin 8:=⟨j.val-384,by omega⟩;have eq:j.val=384+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_384 w
 by_cases b392:j.val<400
 · let w:Fin 8:=⟨j.val-392,by omega⟩;have eq:j.val=392+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_392 w
 by_cases b400:j.val<408
 · let w:Fin 8:=⟨j.val-400,by omega⟩;have eq:j.val=400+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_400 w
 by_cases b408:j.val<416
 · let w:Fin 8:=⟨j.val-408,by omega⟩;have eq:j.val=408+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_408 w
 by_cases b416:j.val<424
 · let w:Fin 8:=⟨j.val-416,by omega⟩;have eq:j.val=416+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_416 w
 by_cases b424:j.val<432
 · let w:Fin 8:=⟨j.val-424,by omega⟩;have eq:j.val=424+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_424 w
 by_cases b432:j.val<440
 · let w:Fin 8:=⟨j.val-432,by omega⟩;have eq:j.val=432+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_432 w
 by_cases b440:j.val<448
 · let w:Fin 8:=⟨j.val-440,by omega⟩;have eq:j.val=440+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_440 w
 by_cases b448:j.val<456
 · let w:Fin 8:=⟨j.val-448,by omega⟩;have eq:j.val=448+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_448 w
 by_cases b456:j.val<464
 · let w:Fin 8:=⟨j.val-456,by omega⟩;have eq:j.val=456+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_456 w
 by_cases b464:j.val<472
 · let w:Fin 8:=⟨j.val-464,by omega⟩;have eq:j.val=464+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_464 w
 by_cases b472:j.val<480
 · let w:Fin 8:=⟨j.val-472,by omega⟩;have eq:j.val=472+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_472 w
 by_cases b480:j.val<488
 · let w:Fin 8:=⟨j.val-480,by omega⟩;have eq:j.val=480+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_480 w
 by_cases b488:j.val<496
 · let w:Fin 8:=⟨j.val-488,by omega⟩;have eq:j.val=488+w.val:=by dsimp[w];omega
   rw[eq];exact angular_check_488 w
 let w:Fin 8:=⟨j.val-496,by omega⟩;have eq:j.val=496+w.val:=by dsimp[w];omega
 rw[eq];exact angular_check_496 w
theorem pulse_dict(j:Fin 504):condition .pulse j.val:=by
 by_cases b0:j.val<8
 · let w:Fin 8:=⟨j.val-0,by omega⟩;have eq:j.val=0+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_0 w
 by_cases b8:j.val<16
 · let w:Fin 8:=⟨j.val-8,by omega⟩;have eq:j.val=8+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_8 w
 by_cases b16:j.val<24
 · let w:Fin 8:=⟨j.val-16,by omega⟩;have eq:j.val=16+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_16 w
 by_cases b24:j.val<32
 · let w:Fin 8:=⟨j.val-24,by omega⟩;have eq:j.val=24+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_24 w
 by_cases b32:j.val<40
 · let w:Fin 8:=⟨j.val-32,by omega⟩;have eq:j.val=32+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_32 w
 by_cases b40:j.val<48
 · let w:Fin 8:=⟨j.val-40,by omega⟩;have eq:j.val=40+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_40 w
 by_cases b48:j.val<56
 · let w:Fin 8:=⟨j.val-48,by omega⟩;have eq:j.val=48+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_48 w
 by_cases b56:j.val<64
 · let w:Fin 8:=⟨j.val-56,by omega⟩;have eq:j.val=56+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_56 w
 by_cases b64:j.val<72
 · let w:Fin 8:=⟨j.val-64,by omega⟩;have eq:j.val=64+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_64 w
 by_cases b72:j.val<80
 · let w:Fin 8:=⟨j.val-72,by omega⟩;have eq:j.val=72+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_72 w
 by_cases b80:j.val<88
 · let w:Fin 8:=⟨j.val-80,by omega⟩;have eq:j.val=80+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_80 w
 by_cases b88:j.val<96
 · let w:Fin 8:=⟨j.val-88,by omega⟩;have eq:j.val=88+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_88 w
 by_cases b96:j.val<104
 · let w:Fin 8:=⟨j.val-96,by omega⟩;have eq:j.val=96+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_96 w
 by_cases b104:j.val<112
 · let w:Fin 8:=⟨j.val-104,by omega⟩;have eq:j.val=104+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_104 w
 by_cases b112:j.val<120
 · let w:Fin 8:=⟨j.val-112,by omega⟩;have eq:j.val=112+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_112 w
 by_cases b120:j.val<128
 · let w:Fin 8:=⟨j.val-120,by omega⟩;have eq:j.val=120+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_120 w
 by_cases b128:j.val<136
 · let w:Fin 8:=⟨j.val-128,by omega⟩;have eq:j.val=128+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_128 w
 by_cases b136:j.val<144
 · let w:Fin 8:=⟨j.val-136,by omega⟩;have eq:j.val=136+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_136 w
 by_cases b144:j.val<152
 · let w:Fin 8:=⟨j.val-144,by omega⟩;have eq:j.val=144+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_144 w
 by_cases b152:j.val<160
 · let w:Fin 8:=⟨j.val-152,by omega⟩;have eq:j.val=152+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_152 w
 by_cases b160:j.val<168
 · let w:Fin 8:=⟨j.val-160,by omega⟩;have eq:j.val=160+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_160 w
 by_cases b168:j.val<176
 · let w:Fin 8:=⟨j.val-168,by omega⟩;have eq:j.val=168+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_168 w
 by_cases b176:j.val<184
 · let w:Fin 8:=⟨j.val-176,by omega⟩;have eq:j.val=176+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_176 w
 by_cases b184:j.val<192
 · let w:Fin 8:=⟨j.val-184,by omega⟩;have eq:j.val=184+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_184 w
 by_cases b192:j.val<200
 · let w:Fin 8:=⟨j.val-192,by omega⟩;have eq:j.val=192+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_192 w
 by_cases b200:j.val<208
 · let w:Fin 8:=⟨j.val-200,by omega⟩;have eq:j.val=200+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_200 w
 by_cases b208:j.val<216
 · let w:Fin 8:=⟨j.val-208,by omega⟩;have eq:j.val=208+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_208 w
 by_cases b216:j.val<224
 · let w:Fin 8:=⟨j.val-216,by omega⟩;have eq:j.val=216+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_216 w
 by_cases b224:j.val<232
 · let w:Fin 8:=⟨j.val-224,by omega⟩;have eq:j.val=224+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_224 w
 by_cases b232:j.val<240
 · let w:Fin 8:=⟨j.val-232,by omega⟩;have eq:j.val=232+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_232 w
 by_cases b240:j.val<248
 · let w:Fin 8:=⟨j.val-240,by omega⟩;have eq:j.val=240+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_240 w
 by_cases b248:j.val<256
 · let w:Fin 8:=⟨j.val-248,by omega⟩;have eq:j.val=248+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_248 w
 by_cases b256:j.val<264
 · let w:Fin 8:=⟨j.val-256,by omega⟩;have eq:j.val=256+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_256 w
 by_cases b264:j.val<272
 · let w:Fin 8:=⟨j.val-264,by omega⟩;have eq:j.val=264+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_264 w
 by_cases b272:j.val<280
 · let w:Fin 8:=⟨j.val-272,by omega⟩;have eq:j.val=272+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_272 w
 by_cases b280:j.val<288
 · let w:Fin 8:=⟨j.val-280,by omega⟩;have eq:j.val=280+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_280 w
 by_cases b288:j.val<296
 · let w:Fin 8:=⟨j.val-288,by omega⟩;have eq:j.val=288+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_288 w
 by_cases b296:j.val<304
 · let w:Fin 8:=⟨j.val-296,by omega⟩;have eq:j.val=296+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_296 w
 by_cases b304:j.val<312
 · let w:Fin 8:=⟨j.val-304,by omega⟩;have eq:j.val=304+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_304 w
 by_cases b312:j.val<320
 · let w:Fin 8:=⟨j.val-312,by omega⟩;have eq:j.val=312+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_312 w
 by_cases b320:j.val<328
 · let w:Fin 8:=⟨j.val-320,by omega⟩;have eq:j.val=320+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_320 w
 by_cases b328:j.val<336
 · let w:Fin 8:=⟨j.val-328,by omega⟩;have eq:j.val=328+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_328 w
 by_cases b336:j.val<344
 · let w:Fin 8:=⟨j.val-336,by omega⟩;have eq:j.val=336+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_336 w
 by_cases b344:j.val<352
 · let w:Fin 8:=⟨j.val-344,by omega⟩;have eq:j.val=344+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_344 w
 by_cases b352:j.val<360
 · let w:Fin 8:=⟨j.val-352,by omega⟩;have eq:j.val=352+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_352 w
 by_cases b360:j.val<368
 · let w:Fin 8:=⟨j.val-360,by omega⟩;have eq:j.val=360+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_360 w
 by_cases b368:j.val<376
 · let w:Fin 8:=⟨j.val-368,by omega⟩;have eq:j.val=368+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_368 w
 by_cases b376:j.val<384
 · let w:Fin 8:=⟨j.val-376,by omega⟩;have eq:j.val=376+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_376 w
 by_cases b384:j.val<392
 · let w:Fin 8:=⟨j.val-384,by omega⟩;have eq:j.val=384+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_384 w
 by_cases b392:j.val<400
 · let w:Fin 8:=⟨j.val-392,by omega⟩;have eq:j.val=392+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_392 w
 by_cases b400:j.val<408
 · let w:Fin 8:=⟨j.val-400,by omega⟩;have eq:j.val=400+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_400 w
 by_cases b408:j.val<416
 · let w:Fin 8:=⟨j.val-408,by omega⟩;have eq:j.val=408+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_408 w
 by_cases b416:j.val<424
 · let w:Fin 8:=⟨j.val-416,by omega⟩;have eq:j.val=416+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_416 w
 by_cases b424:j.val<432
 · let w:Fin 8:=⟨j.val-424,by omega⟩;have eq:j.val=424+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_424 w
 by_cases b432:j.val<440
 · let w:Fin 8:=⟨j.val-432,by omega⟩;have eq:j.val=432+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_432 w
 by_cases b440:j.val<448
 · let w:Fin 8:=⟨j.val-440,by omega⟩;have eq:j.val=440+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_440 w
 by_cases b448:j.val<456
 · let w:Fin 8:=⟨j.val-448,by omega⟩;have eq:j.val=448+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_448 w
 by_cases b456:j.val<464
 · let w:Fin 8:=⟨j.val-456,by omega⟩;have eq:j.val=456+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_456 w
 by_cases b464:j.val<472
 · let w:Fin 8:=⟨j.val-464,by omega⟩;have eq:j.val=464+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_464 w
 by_cases b472:j.val<480
 · let w:Fin 8:=⟨j.val-472,by omega⟩;have eq:j.val=472+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_472 w
 by_cases b480:j.val<488
 · let w:Fin 8:=⟨j.val-480,by omega⟩;have eq:j.val=480+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_480 w
 by_cases b488:j.val<496
 · let w:Fin 8:=⟨j.val-488,by omega⟩;have eq:j.val=488+w.val:=by dsimp[w];omega
   rw[eq];exact pulse_check_488 w
 let w:Fin 8:=⟨j.val-496,by omega⟩;have eq:j.val=496+w.val:=by dsimp[w];omega
 rw[eq];exact pulse_check_496 w
theorem linear_dict(j:Fin 250):condition .linear j.val:=by
 by_cases b0:j.val<8
 · let w:Fin 8:=⟨j.val-0,by omega⟩;have eq:j.val=0+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_0 w
 by_cases b8:j.val<16
 · let w:Fin 8:=⟨j.val-8,by omega⟩;have eq:j.val=8+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_8 w
 by_cases b16:j.val<24
 · let w:Fin 8:=⟨j.val-16,by omega⟩;have eq:j.val=16+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_16 w
 by_cases b24:j.val<32
 · let w:Fin 8:=⟨j.val-24,by omega⟩;have eq:j.val=24+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_24 w
 by_cases b32:j.val<40
 · let w:Fin 8:=⟨j.val-32,by omega⟩;have eq:j.val=32+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_32 w
 by_cases b40:j.val<48
 · let w:Fin 8:=⟨j.val-40,by omega⟩;have eq:j.val=40+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_40 w
 by_cases b48:j.val<56
 · let w:Fin 8:=⟨j.val-48,by omega⟩;have eq:j.val=48+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_48 w
 by_cases b56:j.val<64
 · let w:Fin 8:=⟨j.val-56,by omega⟩;have eq:j.val=56+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_56 w
 by_cases b64:j.val<72
 · let w:Fin 8:=⟨j.val-64,by omega⟩;have eq:j.val=64+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_64 w
 by_cases b72:j.val<80
 · let w:Fin 8:=⟨j.val-72,by omega⟩;have eq:j.val=72+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_72 w
 by_cases b80:j.val<88
 · let w:Fin 8:=⟨j.val-80,by omega⟩;have eq:j.val=80+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_80 w
 by_cases b88:j.val<96
 · let w:Fin 8:=⟨j.val-88,by omega⟩;have eq:j.val=88+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_88 w
 by_cases b96:j.val<104
 · let w:Fin 8:=⟨j.val-96,by omega⟩;have eq:j.val=96+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_96 w
 by_cases b104:j.val<112
 · let w:Fin 8:=⟨j.val-104,by omega⟩;have eq:j.val=104+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_104 w
 by_cases b112:j.val<120
 · let w:Fin 8:=⟨j.val-112,by omega⟩;have eq:j.val=112+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_112 w
 by_cases b120:j.val<128
 · let w:Fin 8:=⟨j.val-120,by omega⟩;have eq:j.val=120+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_120 w
 by_cases b128:j.val<136
 · let w:Fin 8:=⟨j.val-128,by omega⟩;have eq:j.val=128+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_128 w
 by_cases b136:j.val<144
 · let w:Fin 8:=⟨j.val-136,by omega⟩;have eq:j.val=136+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_136 w
 by_cases b144:j.val<152
 · let w:Fin 8:=⟨j.val-144,by omega⟩;have eq:j.val=144+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_144 w
 by_cases b152:j.val<160
 · let w:Fin 8:=⟨j.val-152,by omega⟩;have eq:j.val=152+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_152 w
 by_cases b160:j.val<168
 · let w:Fin 8:=⟨j.val-160,by omega⟩;have eq:j.val=160+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_160 w
 by_cases b168:j.val<176
 · let w:Fin 8:=⟨j.val-168,by omega⟩;have eq:j.val=168+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_168 w
 by_cases b176:j.val<184
 · let w:Fin 8:=⟨j.val-176,by omega⟩;have eq:j.val=176+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_176 w
 by_cases b184:j.val<192
 · let w:Fin 8:=⟨j.val-184,by omega⟩;have eq:j.val=184+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_184 w
 by_cases b192:j.val<200
 · let w:Fin 8:=⟨j.val-192,by omega⟩;have eq:j.val=192+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_192 w
 by_cases b200:j.val<208
 · let w:Fin 8:=⟨j.val-200,by omega⟩;have eq:j.val=200+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_200 w
 by_cases b208:j.val<216
 · let w:Fin 8:=⟨j.val-208,by omega⟩;have eq:j.val=208+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_208 w
 by_cases b216:j.val<224
 · let w:Fin 8:=⟨j.val-216,by omega⟩;have eq:j.val=216+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_216 w
 by_cases b224:j.val<232
 · let w:Fin 8:=⟨j.val-224,by omega⟩;have eq:j.val=224+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_224 w
 by_cases b232:j.val<240
 · let w:Fin 8:=⟨j.val-232,by omega⟩;have eq:j.val=232+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_232 w
 by_cases b240:j.val<248
 · let w:Fin 8:=⟨j.val-240,by omega⟩;have eq:j.val=240+w.val:=by dsimp[w];omega
   rw[eq];exact linear_check_240 w
 let w:Fin 2:=⟨j.val-248,by omega⟩;have eq:j.val=248+w.val:=by dsimp[w];omega
 rw[eq];exact linear_check_248 w
#print axioms linear_dict
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords
