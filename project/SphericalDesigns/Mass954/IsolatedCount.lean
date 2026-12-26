import SphericalDesigns.Mass954.Slots.B00
import SphericalDesigns.Mass954.Slots.B01
import SphericalDesigns.Mass954.Slots.B02
import SphericalDesigns.Mass954.Slots.B03
import SphericalDesigns.Mass954.Slots.B04
import SphericalDesigns.Mass954.Slots.B05
import SphericalDesigns.Mass954.Slots.B06
import SphericalDesigns.Mass954.Slots.B07
import SphericalDesigns.Mass954.Slots.B08
import SphericalDesigns.Mass954.Slots.B09
import SphericalDesigns.Mass954.Slots.B10
import SphericalDesigns.Mass954.Slots.B11
import SphericalDesigns.Mass954.Slots.B12
import SphericalDesigns.Mass954.Slots.B13
import SphericalDesigns.Mass954.Slots.B14
import SphericalDesigns.Mass954.Slots.B15
import SphericalDesigns.Mass954.Slots.B16
import SphericalDesigns.Mass954.Slots.B17
import SphericalDesigns.Mass954.Slots.B18
import SphericalDesigns.Mass954.Slots.B19
import SphericalDesigns.Mass954.Slots.B20
import SphericalDesigns.Mass954.Slots.B21
import SphericalDesigns.Mass954.Slots.B22
import SphericalDesigns.Mass954.Slots.B23
import SphericalDesigns.Mass954.Slots.B24
import SphericalDesigns.Mass954.Slots.B25
import SphericalDesigns.Mass954.Slots.B26
import SphericalDesigns.Mass954.Slots.B27
import SphericalDesigns.Mass954.Slots.B28
import SphericalDesigns.Mass954.Slots.B29
import SphericalDesigns.Mass954.Slots.B30
import SphericalDesigns.Mass954.Slots.B31
import SphericalDesigns.Mass954.Slots.B32
import SphericalDesigns.Mass954.Slots.B33
import SphericalDesigns.Mass954.Slots.B34
import SphericalDesigns.Mass954.Slots.B35
import SphericalDesigns.Mass954.Slots.B36
import SphericalDesigns.Mass954.Slots.B37
import SphericalDesigns.Mass954.Slots.B38
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxRecDepth 32768
private def cs (a n:Nat):Nat:=((List.range' a n).map twoSlots).sum
private theorem extendCounts {a n x y:Nat}(h:cs 0 a=x)(z:cs a n=y):cs 0 (a+n)=x+y:=by
 unfold cs at *;rw[←List.range'_append_1,List.map_append,List.sum_append_nat,Nat.zero_add,h,z]
private theorem p16:cs 0 16=0:=s0
private theorem p32:cs 0 32=0:=extendCounts (a:=16) (n:=16) p16 s16
private theorem p48:cs 0 48=0:=extendCounts (a:=32) (n:=16) p32 s32
private theorem p64:cs 0 64=0:=extendCounts (a:=48) (n:=16) p48 s48
private theorem p80:cs 0 80=0:=extendCounts (a:=64) (n:=16) p64 s64
private theorem p96:cs 0 96=0:=extendCounts (a:=80) (n:=16) p80 s80
private theorem p112:cs 0 112=0:=extendCounts (a:=96) (n:=16) p96 s96
private theorem p128:cs 0 128=592:=extendCounts (a:=112) (n:=16) p112 s112
private theorem p144:cs 0 144=4066:=extendCounts (a:=128) (n:=16) p128 s128
private theorem p160:cs 0 160=10352:=extendCounts (a:=144) (n:=16) p144 s144
private theorem p176:cs 0 176=19084:=extendCounts (a:=160) (n:=16) p160 s160
private theorem p192:cs 0 192=29874:=extendCounts (a:=176) (n:=16) p176 s176
private theorem p208:cs 0 208=42312:=extendCounts (a:=192) (n:=16) p192 s192
private theorem p224:cs 0 224=55970:=extendCounts (a:=208) (n:=16) p208 s208
private theorem p240:cs 0 240=70412:=extendCounts (a:=224) (n:=16) p224 s224
private theorem p256:cs 0 256=85190:=extendCounts (a:=240) (n:=16) p240 s240
private theorem p272:cs 0 272=99856:=extendCounts (a:=256) (n:=16) p256 s256
private theorem p288:cs 0 288=113962:=extendCounts (a:=272) (n:=16) p272 s272
private theorem p304:cs 0 304=127064:=extendCounts (a:=288) (n:=16) p288 s288
private theorem p320:cs 0 320=138730:=extendCounts (a:=304) (n:=16) p304 s304
private theorem p336:cs 0 336=148542:=extendCounts (a:=320) (n:=16) p320 s320
private theorem p352:cs 0 352=156098:=extendCounts (a:=336) (n:=16) p336 s336
private theorem p368:cs 0 368=161022:=extendCounts (a:=352) (n:=16) p352 s352
private theorem p384:cs 0 384=162962:=extendCounts (a:=368) (n:=16) p368 s368
private theorem p400:cs 0 400=162978:=extendCounts (a:=384) (n:=16) p384 s384
private theorem p416:cs 0 416=162978:=extendCounts (a:=400) (n:=16) p400 s400
private theorem p432:cs 0 432=162978:=extendCounts (a:=416) (n:=16) p416 s416
private theorem p448:cs 0 448=162978:=extendCounts (a:=432) (n:=16) p432 s432
private theorem p464:cs 0 464=162978:=extendCounts (a:=448) (n:=16) p448 s448
private theorem p480:cs 0 480=162978:=extendCounts (a:=464) (n:=16) p464 s464
private theorem p496:cs 0 496=162978:=extendCounts (a:=480) (n:=16) p480 s480
private theorem p504:cs 0 504=162978:=extendCounts (a:=496) (n:=8) p496 s496
theorem concrete_multi_count : (List.range 504 |>.map twoSlots).sum=162978:=by rw[List.range_eq_range'];exact p504
theorem concrete_center_pop(j:Fin 504)(hl:198≤j.val)(hu:j.val≤305):1339≤halfA j.val ∧ 1339≤Fast.pop j.val-halfA j.val:=by
 by_cases h198:j.val<214
 · exact (show 198+(j.val-198)=j.val by omega) ▸ lower198 ⟨j.val-198,by omega⟩
 by_cases h214:j.val<230
 · exact (show 214+(j.val-214)=j.val by omega) ▸ lower214 ⟨j.val-214,by omega⟩
 by_cases h230:j.val<246
 · exact (show 230+(j.val-230)=j.val by omega) ▸ lower230 ⟨j.val-230,by omega⟩
 by_cases h246:j.val<262
 · exact (show 246+(j.val-246)=j.val by omega) ▸ lower246 ⟨j.val-246,by omega⟩
 by_cases h262:j.val<278
 · exact (show 262+(j.val-262)=j.val by omega) ▸ lower262 ⟨j.val-262,by omega⟩
 by_cases h278:j.val<294
 · exact (show 278+(j.val-278)=j.val by omega) ▸ lower278 ⟨j.val-278,by omega⟩
 exact (show 294+(j.val-294)=j.val by omega) ▸ lower294 ⟨j.val-294,by omega⟩
#print axioms concrete_multi_count
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
