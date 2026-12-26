import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.List.OfFn
import SphericalDesigns.Mass954.Seg00
import SphericalDesigns.Mass954.Seg01
import SphericalDesigns.Mass954.Seg02
import SphericalDesigns.Mass954.Seg03
import SphericalDesigns.Mass954.Seg04
import SphericalDesigns.Mass954.Seg05
import SphericalDesigns.Mass954.Seg06
import SphericalDesigns.Mass954.Seg07
import SphericalDesigns.Mass954.Seg08
import SphericalDesigns.Mass954.Seg09
import SphericalDesigns.Mass954.Seg10
import SphericalDesigns.Mass954.Seg11
import SphericalDesigns.Mass954.Seg12
import SphericalDesigns.Mass954.Seg13
import SphericalDesigns.Mass954.Seg14
import SphericalDesigns.Mass954.Seg15
import SphericalDesigns.Mass954.Seg16
import SphericalDesigns.Mass954.Seg17
import SphericalDesigns.Mass954.Seg18
import SphericalDesigns.Mass954.Seg19
import SphericalDesigns.Mass954.Seg20
import SphericalDesigns.Mass954.Seg21
import SphericalDesigns.Mass954.Seg22
import SphericalDesigns.Mass954.Seg23
import SphericalDesigns.Mass954.Seg24
import SphericalDesigns.Mass954.Seg25
import SphericalDesigns.Mass954.Seg26
import SphericalDesigns.Mass954.Seg27
import SphericalDesigns.Mass954.Seg28
import SphericalDesigns.Mass954.Seg29
import SphericalDesigns.Mass954.Seg30
import SphericalDesigns.Mass954.Seg31
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
open Finset
set_option maxHeartbeats 500000
lemma list_sum(n:ℕ)(f:ℕ→ℕ):((List.range n).map f).sum=∑i∈range n,f i:=by
 rw[←Fin.sum_univ_eq_sum_range f n,←List.map_coe_finRange, List.map_map,←List.ofFn_eq_map,Fin.sum_ofFn];rfl
lemma split_chunk(f:ℕ→ℕ)(i j:ℕ):chunk f 0 (i+j)=chunk f 0 i+chunk f i j:=by
 simp only[chunk,list_sum,Nat.zero_add,sum_range_add]
lemma pref0_00:chunk (maj false) 0 32=13175702943680767:=seg0_00
lemma pref0_01:chunk (maj false) 0 64=13207792584927229:=by rw[show 64=32+32 by decide, split_chunk, pref0_00,seg0_01]
lemma pref0_02:chunk (maj false) 0 96=13207798944317904:=by rw[show 96=64+32 by decide, split_chunk, pref0_01,seg0_02]
lemma pref0_03:chunk (maj false) 0 128=13207798993611626:=by rw[show 128=96+32 by decide, split_chunk, pref0_02,seg0_03]
lemma pref0_04:chunk (maj false) 0 160=13207798995080028:=by rw[show 160=128+32 by decide, split_chunk, pref0_03,seg0_04]
lemma pref0_05:chunk (maj false) 0 192=13207798995174621:=by rw[show 192=160+32 by decide, split_chunk, pref0_04,seg0_05]
lemma pref0_06:chunk (maj false) 0 224=13207798995184871:=by rw[show 224=192+32 by decide, split_chunk, pref0_05,seg0_06]
lemma pref0_07:chunk (maj false) 0 256=13207798995186527:=by rw[show 256=224+32 by decide, split_chunk, pref0_06,seg0_07]
lemma pref0_08:chunk (maj false) 0 288=13207798995186845:=by rw[show 288=256+32 by decide, split_chunk, pref0_07,seg0_08]
lemma pref0_09:chunk (maj false) 0 320=13207798995186915:=by rw[show 320=288+32 by decide, split_chunk, pref0_08,seg0_09]
lemma pref0_10:chunk (maj false) 0 352=13207798995186932:=by rw[show 352=320+32 by decide, split_chunk, pref0_09,seg0_10]
lemma pref0_11:chunk (maj false) 0 384=13207798995186932:=by rw[show 384=352+32 by decide, split_chunk, pref0_10,seg0_11]
lemma pref0_12:chunk (maj false) 0 416=13207798995186932:=by rw[show 416=384+32 by decide, split_chunk, pref0_11,seg0_12]
lemma pref0_13:chunk (maj false) 0 448=13207798995186932:=by rw[show 448=416+32 by decide, split_chunk, pref0_12,seg0_13]
lemma pref0_14:chunk (maj false) 0 480=13207798995186932:=by rw[show 480=448+32 by decide, split_chunk, pref0_13,seg0_14]
lemma pref0_15:chunk (maj false) 0 512=13207798995186932:=by rw[show 512=480+32 by decide, split_chunk, pref0_14,seg0_15]
lemma pref0_16:chunk (maj false) 0 544=13207798995186932:=by rw[show 544=512+32 by decide, split_chunk, pref0_15,seg0_16]
lemma pref0_17:chunk (maj false) 0 576=13207798995186932:=by rw[show 576=544+32 by decide, split_chunk, pref0_16,seg0_17]
lemma pref0_18:chunk (maj false) 0 608=13207798995186932:=by rw[show 608=576+32 by decide, split_chunk, pref0_17,seg0_18]
lemma pref0_19:chunk (maj false) 0 640=13207798995186932:=by rw[show 640=608+32 by decide, split_chunk, pref0_18,seg0_19]
lemma pref0_20:chunk (maj false) 0 672=13207798995186932:=by rw[show 672=640+32 by decide, split_chunk, pref0_19,seg0_20]
lemma pref0_21:chunk (maj false) 0 704=13207798995186946:=by rw[show 704=672+32 by decide, split_chunk, pref0_20,seg0_21]
lemma pref0_22:chunk (maj false) 0 736=13207798995187007:=by rw[show 736=704+32 by decide, split_chunk, pref0_21,seg0_22]
lemma pref0_23:chunk (maj false) 0 768=13207798995187287:=by rw[show 768=736+32 by decide, split_chunk, pref0_22,seg0_23]
lemma pref0_24:chunk (maj false) 0 800=13207798995188811:=by rw[show 800=768+32 by decide, split_chunk, pref0_23,seg0_24]
lemma pref0_25:chunk (maj false) 0 832=13207798995198896:=by rw[show 832=800+32 by decide, split_chunk, pref0_24,seg0_25]
lemma pref0_26:chunk (maj false) 0 864=13207798995287374:=by rw[show 864=832+32 by decide, split_chunk, pref0_25,seg0_26]
lemma pref0_27:chunk (maj false) 0 896=13207798996518252:=by rw[show 896=864+32 by decide, split_chunk, pref0_26,seg0_27]
lemma pref0_28:chunk (maj false) 0 928=13207799034450416:=by rw[show 928=896+32 by decide, split_chunk, pref0_27,seg0_28]
lemma pref0_29:chunk (maj false) 0 960=13207804836742733:=by rw[show 960=928+32 by decide, split_chunk, pref0_28,seg0_29]
lemma pref0_30:chunk (maj false) 0 992=13228497631813423:=by rw[show 992=960+32 by decide, split_chunk, pref0_29,seg0_30]
lemma pref0_31:chunk (maj false) 0 1024=17818413831081666:=by rw[show 1024=992+32 by decide, split_chunk, pref0_30,seg0_31]
lemma pref1_00:chunk (maj true) 0 32=5816629351508161:=seg1_00
lemma pref1_01:chunk (maj true) 0 64=5817777859488749:=by rw[show 64=32+32 by decide, split_chunk, pref1_00,seg1_01]
lemma pref1_02:chunk (maj true) 0 96=5817778295879875:=by rw[show 96=64+32 by decide, split_chunk, pref1_01,seg1_02]
lemma pref1_03:chunk (maj true) 0 128=5817778299255874:=by rw[show 128=96+32 by decide, split_chunk, pref1_02,seg1_03]
lemma pref1_04:chunk (maj true) 0 160=5817778299350681:=by rw[show 160=128+32 by decide, split_chunk, pref1_03,seg1_04]
lemma pref1_05:chunk (maj true) 0 192=5817778299356501:=by rw[show 192=160+32 by decide, split_chunk, pref1_04,seg1_05]
lemma pref1_06:chunk (maj true) 0 224=5817778299357082:=by rw[show 224=192+32 by decide, split_chunk, pref1_05,seg1_06]
lemma pref1_07:chunk (maj true) 0 256=5817778299357165:=by rw[show 256=224+32 by decide, split_chunk, pref1_06,seg1_07]
lemma pref1_08:chunk (maj true) 0 288=5817778299357178:=by rw[show 288=256+32 by decide, split_chunk, pref1_07,seg1_08]
lemma pref1_09:chunk (maj true) 0 320=5817778299357178:=by rw[show 320=288+32 by decide, split_chunk, pref1_08,seg1_09]
lemma pref1_10:chunk (maj true) 0 352=5817778299357178:=by rw[show 352=320+32 by decide, split_chunk, pref1_09,seg1_10]
lemma pref1_11:chunk (maj true) 0 384=5817778299357178:=by rw[show 384=352+32 by decide, split_chunk, pref1_10,seg1_11]
lemma pref1_12:chunk (maj true) 0 416=5817778299357178:=by rw[show 416=384+32 by decide, split_chunk, pref1_11,seg1_12]
lemma pref1_13:chunk (maj true) 0 448=5817778299357178:=by rw[show 448=416+32 by decide, split_chunk, pref1_12,seg1_13]
lemma pref1_14:chunk (maj true) 0 480=5817778299357178:=by rw[show 480=448+32 by decide, split_chunk, pref1_13,seg1_14]
lemma pref1_15:chunk (maj true) 0 512=5817778299357178:=by rw[show 512=480+32 by decide, split_chunk, pref1_14,seg1_15]
lemma pref1_16:chunk (maj true) 0 544=5817778299357178:=by rw[show 544=512+32 by decide, split_chunk, pref1_15,seg1_16]
lemma pref1_17:chunk (maj true) 0 576=5817778299357178:=by rw[show 576=544+32 by decide, split_chunk, pref1_16,seg1_17]
lemma pref1_18:chunk (maj true) 0 608=5817778299357178:=by rw[show 608=576+32 by decide, split_chunk, pref1_17,seg1_18]
lemma pref1_19:chunk (maj true) 0 640=5817778299357178:=by rw[show 640=608+32 by decide, split_chunk, pref1_18,seg1_19]
lemma pref1_20:chunk (maj true) 0 672=5817778299357178:=by rw[show 672=640+32 by decide, split_chunk, pref1_19,seg1_20]
lemma pref1_21:chunk (maj true) 0 704=5817778299357178:=by rw[show 704=672+32 by decide, split_chunk, pref1_20,seg1_21]
lemma pref1_22:chunk (maj true) 0 736=5817778299357178:=by rw[show 736=704+32 by decide, split_chunk, pref1_21,seg1_22]
lemma pref1_23:chunk (maj true) 0 768=5817778299357190:=by rw[show 768=736+32 by decide, split_chunk, pref1_22,seg1_23]
lemma pref1_24:chunk (maj true) 0 800=5817778299357261:=by rw[show 800=768+32 by decide, split_chunk, pref1_23,seg1_24]
lemma pref1_25:chunk (maj true) 0 832=5817778299357737:=by rw[show 832=800+32 by decide, split_chunk, pref1_24,seg1_25]
lemma pref1_26:chunk (maj true) 0 864=5817778299362330:=by rw[show 864=832+32 by decide, split_chunk, pref1_25,seg1_26]
lemma pref1_27:chunk (maj true) 0 896=5817778299434368:=by rw[show 896=864+32 by decide, split_chunk, pref1_26,seg1_27]
lemma pref1_28:chunk (maj true) 0 928=5817778301779193:=by rw[show 928=896+32 by decide, split_chunk, pref1_27,seg1_28]
lemma pref1_29:chunk (maj true) 0 960=5817778546931288:=by rw[show 960=928+32 by decide, split_chunk, pref1_28,seg1_29]
lemma pref1_30:chunk (maj true) 0 992=5818573788039356:=by rw[show 992=960+32 by decide, split_chunk, pref1_29,seg1_30]
lemma pref1_31:chunk (maj true) 0 1024=6083277493825862:=by rw[show 1024=992+32 by decide, split_chunk, pref1_30,seg1_31]
lemma pref2_00:chunk gabs 0 32=28073065730:=seg2_00
lemma pref2_01:chunk gabs 0 64=45040144904:=by rw[show 64=32+32 by decide, split_chunk, pref2_00,seg2_01]
lemma pref2_02:chunk gabs 0 96=60379096445:=by rw[show 96=64+32 by decide, split_chunk, pref2_01,seg2_02]
lemma pref2_03:chunk gabs 0 128=76467848863:=by rw[show 128=96+32 by decide, split_chunk, pref2_02,seg2_03]
lemma pref2_04:chunk gabs 0 160=92448032023:=by rw[show 160=128+32 by decide, split_chunk, pref2_03,seg2_04]
lemma pref2_05:chunk gabs 0 192=108342830594:=by rw[show 192=160+32 by decide, split_chunk, pref2_04,seg2_05]
lemma pref2_06:chunk gabs 0 224=123893276263:=by rw[show 224=192+32 by decide, split_chunk, pref2_05,seg2_06]
lemma pref2_07:chunk gabs 0 256=140928048385:=by rw[show 256=224+32 by decide, split_chunk, pref2_06,seg2_07]
lemma pref2_08:chunk gabs 0 288=158779997911:=by rw[show 288=256+32 by decide, split_chunk, pref2_07,seg2_08]
lemma pref2_09:chunk gabs 0 320=173231934162:=by rw[show 320=288+32 by decide, split_chunk, pref2_08,seg2_09]
lemma pref2_10:chunk gabs 0 352=188330792064:=by rw[show 352=320+32 by decide, split_chunk, pref2_09,seg2_10]
lemma pref2_11:chunk gabs 0 384=203863414109:=by rw[show 384=352+32 by decide, split_chunk, pref2_10,seg2_11]
lemma pref2_12:chunk gabs 0 416=219751524423:=by rw[show 416=384+32 by decide, split_chunk, pref2_11,seg2_12]
lemma pref2_13:chunk gabs 0 448=236896052307:=by rw[show 448=416+32 by decide, split_chunk, pref2_12,seg2_13]
lemma pref2_14:chunk gabs 0 480=252013204516:=by rw[show 480=448+32 by decide, split_chunk, pref2_13,seg2_14]
lemma pref2_15:chunk gabs 0 504=276830680694:=by rw[show 504=480+24 by decide, split_chunk, pref2_14,seg2_15]
theorem ksum(c:Bool): ((List.range 1024).map (maj c)).sum≤18*1024*10^12:=by
 rw[show ((List.range 1024).map (maj c)).sum=chunk (maj c) 0 1024 by simp[chunk]]
 cases c <;>first |rw[pref0_31];decide |rw[pref1_31];decide
theorem gsum: ((List.range 504).map (fun j=>(g (j+1)).natAbs)).sum≤277*10^9:=by
 rw[show ((List.range 504).map (fun j=>(g (j+1)).natAbs)).sum=chunk gabs 0 504 by simp[chunk,gabs]];rw[pref2_15];decide
theorem gsmall (j:Fin 504): (g (j.val+1)).natAbs≤2^32:=by
 change gabs j.val≤_
 by_cases h0:j.val<32
 · have e:=gbounded00 ⟨j.val-0,by omega⟩; rwa[show 0+(j.val-0)=j.val by omega] at e
 by_cases h1:j.val<64
 · have e:=gbounded01 ⟨j.val-32,by omega⟩; rwa[show 32+(j.val-32)=j.val by omega] at e
 by_cases h2:j.val<96
 · have e:=gbounded02 ⟨j.val-64,by omega⟩; rwa[show 64+(j.val-64)=j.val by omega] at e
 by_cases h3:j.val<128
 · have e:=gbounded03 ⟨j.val-96,by omega⟩; rwa[show 96+(j.val-96)=j.val by omega] at e
 by_cases h4:j.val<160
 · have e:=gbounded04 ⟨j.val-128,by omega⟩; rwa[show 128+(j.val-128)=j.val by omega] at e
 by_cases h5:j.val<192
 · have e:=gbounded05 ⟨j.val-160,by omega⟩; rwa[show 160+(j.val-160)=j.val by omega] at e
 by_cases h6:j.val<224
 · have e:=gbounded06 ⟨j.val-192,by omega⟩; rwa[show 192+(j.val-192)=j.val by omega] at e
 by_cases h7:j.val<256
 · have e:=gbounded07 ⟨j.val-224,by omega⟩; rwa[show 224+(j.val-224)=j.val by omega] at e
 by_cases h8:j.val<288
 · have e:=gbounded08 ⟨j.val-256,by omega⟩; rwa[show 256+(j.val-256)=j.val by omega] at e
 by_cases h9:j.val<320
 · have e:=gbounded09 ⟨j.val-288,by omega⟩; rwa[show 288+(j.val-288)=j.val by omega] at e
 by_cases h10:j.val<352
 · have e:=gbounded10 ⟨j.val-320,by omega⟩; rwa[show 320+(j.val-320)=j.val by omega] at e
 by_cases h11:j.val<384
 · have e:=gbounded11 ⟨j.val-352,by omega⟩; rwa[show 352+(j.val-352)=j.val by omega] at e
 by_cases h12:j.val<416
 · have e:=gbounded12 ⟨j.val-384,by omega⟩; rwa[show 384+(j.val-384)=j.val by omega] at e
 by_cases h13:j.val<448
 · have e:=gbounded13 ⟨j.val-416,by omega⟩; rwa[show 416+(j.val-416)=j.val by omega] at e
 by_cases h14:j.val<480
 · have e:=gbounded14 ⟨j.val-448,by omega⟩; rwa[show 448+(j.val-448)=j.val by omega] at e
 by_cases h15:j.val<504
 · have e:=gbounded15 ⟨j.val-480,by omega⟩; rwa[show 480+(j.val-480)=j.val by omega] at e
 omega
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
