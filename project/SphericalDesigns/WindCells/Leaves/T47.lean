import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B47
namespace SphericalDesigns.Mask.Sample.B47
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b470
 | 1=>b471
 | 2=>b472
 | 3=>b473
 | 4=>b474
 | 5=>b475
 | _=>b476
theorem fromOriginal (g:Nat)(hg:g<7):checked 95 g (bs g)=true:=by
 interval_cases g
 · exact b470_check
 · exact b471_check
 · exact b472_check
 · exact b473_check
 · exact b474_check
 · exact b475_check
 · exact b476_check
def t0 : Nat→ZBox
 | 0=>⟨0xa3001449b114fb35,0xa560967309e13a9b⟩
 | 1=>⟨0xce2f2a270930d0d9,0xcefaf43cc0046f52⟩
 | 2=>⟨0x132a1b5df6856a,0x2856959098b566⟩
 | 3=>⟨0xaca394a5adafe37e,0xb03bd387407967b7⟩
 | 4=>⟨0xdb3361fd2a20a5ef,0xdbc15cbd4892911c⟩
 | 5=>⟨-0x1884e202c7d9e49e5,-0x182fcb545317ff4c6⟩
 | _=>⟨0x8405b30467f052e2,0x857988b8520516d5⟩
theorem t0_verified : guard false (interval 7520 7540 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 95 7520 7540) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 95 7520 7540).lo ∧ 100*(frac 95 7520 7540).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0xa20568886f589ca9,0xa4677011f614a16e⟩
 | 1=>⟨0xce841079c0ff6eee,0xcf4f9eedf4aa43a3⟩
 | 2=>⟨0x1d19a8faea65f6,0x2d3cd816a7b137⟩
 | 3=>⟨0xab241d5db57c45b9,0xaebcc70760357489⟩
 | 4=>⟨0xdaf82cc22088fd4a,0xdb867c980e2c36c9⟩
 | 5=>⟨-0x189c62cad534286aa,-0x184a2401d4868d55e⟩
 | _=>⟨0x8392b8aa80b2680a,0x84e09704c4261324⟩
theorem t1_verified : guard false (interval 7540 7560 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 95 7540 7560) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 95 7540 7560).lo ∧ 100*(frac 95 7540 7560).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0xa1099524bd0ac48c,0xa36d50f1121837f8⟩
 | 1=>⟨0xced8992f53845196,0xcfa401b4aeb146c7⟩
 | 2=>⟨0x23d3051f955e39,0x2f172674d58820⟩
 | 3=>⟨0xa9a55f63d3d31001,0xad3ede6958db99bd⟩
 | 4=>⟨0xdabcec06e68ef78f,0xdb4b954dc25ad6f7⟩
 | 5=>⟨-0x18b829ae2411fc078,-0x1867a88c393dbb0f2⟩
 | _=>⟨0x8328cfecfbffc7a1,0x844f28c1b06d3e77⟩
theorem t2_verified : guard false (interval 7560 7580 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 95 7560 7580) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 95 7560 7580).lo ∧ 100*(frac 95 7560 7580).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0xa00b57d4fbf6bcaf,0xa272192572889a3b⟩
 | 1=>⟨0xcf2cc9c1f00baae2,0xcff85c80e193e813⟩
 | 2=>⟨0x20405960a25eac,0x2de6b15261da37⟩
 | 3=>⟨0xa826b6ee06f97602,0xabc1e764c964383b⟩
 | 4=>⟨0xda81a07bc29f4045,0xdb10abdc90382abc⟩
 | 5=>⟨-0x18d90d1c5b0ca2410,-0x1886ff6694875a360⟩
 | _=>⟨0x82bd70a3de27db38,0x83ca5bb4bccf0889⟩
theorem t3_verified : guard false (interval 7580 7600 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 95 7580 7600) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 95 7580 7600).lo ∧ 100*(frac 95 7580 7600).hi≤129*s:=by decide +kernel
def t4 : Nat→ZBox
 | 0=>⟨0x9f0b41008a5a5b26,0xa17595b248900de1⟩
 | 1=>⟨0xcf80aae43fbbe2b5,0xd04c89bcd42b0249⟩
 | 2=>⟨0x17eb740864c8f5,0x29658561f5035d⟩
 | 3=>⟨0xa6a87d91deea9772,0xaa45b87fde70c823⟩
 | 4=>⟨0xda465d8b296a6a21,0xdad5c7718d5ec2c6⟩
 | 5=>⟨-0x18fc2be5c4e2da8e5,-0x18a84f6f08cbbece3⟩
 | _=>⟨0x825dbab94f6fe892,0x83551a529abb6605⟩
theorem t4_verified : guard false (interval 7600 7620 net) t4=true:=by decide +kernel
theorem t4_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 95 7600 7620) (bs g)) allowance=t4 g:=by interval_cases g <;>decide +kernel
theorem t4_radius : -129*s≤100*(frac 95 7600 7620).lo ∧ 100*(frac 95 7600 7620).hi≤129*s:=by decide +kernel
def t5 : Nat→ZBox
 | 0=>⟨0x9e09c3331f13abe2,0xa0782bbe6adbddfc⟩
 | 1=>⟨0xcfd432a3723fad3a,0xd0a07f81a4111f2a⟩
 | 2=>⟨0xceb1e4d09dcb1,0x22e5b6736792ed⟩
 | 3=>⟨0xa52ad7967309f462,0xa8ca68d2cab5531e⟩
 | 4=>⟨0xda0b31d40f51309f,0xda9afd4d0c71a983⟩
 | 5=>⟨-0x191f6ec403bac98cd,-0x18ca57f17359d1846⟩
 | _=>⟨0x8211d92358ccc711,0x82f9708ded25ed21⟩
theorem t5_verified : guard false (interval 7620 7640 net) t5=true:=by decide +kernel
theorem t5_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 95 7620 7640) (bs g)) allowance=t5 g:=by interval_cases g <;>decide +kernel
theorem t5_radius : -129*s≤100*(frac 95 7620 7640).lo ∧ 100*(frac 95 7620 7640).hi≤129*s:=by decide +kernel
def t6 : Nat→ZBox
 | 0=>⟨0x9d06e57955caa6ec,0x9f7a9cdad5a9b7ec⟩
 | 1=>⟨0xd0275373649b6f46,0xd0f457e872413770⟩
 | 2=>⟨-0x470162c8b0df,0x1cadb3fc472882⟩
 | 3=>⟨0xa3adb3db63bff6b2,0xa7503b67bd793b56⟩
 | 4=>⟨0xd9d01cd55533b411,0xda6070b22d943427⟩
 | 5=>⟨-0x1941a5dd154b51188,-0x18ea98cddf2d44a46⟩
 | _=>⟨0x81d806a6b825d504,0x82c456f81a4de256⟩
theorem t6_verified : guard false (interval 7640 7660 net) t6=true:=by decide +kernel
theorem t6_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 95 7640 7660) (bs g)) allowance=t6 g:=by interval_cases g <;>decide +kernel
theorem t6_radius : -129*s≤100*(frac 95 7640 7660).lo ∧ 100*(frac 95 7640 7660).hi≤129*s:=by decide +kernel
def t7 : Nat→ZBox
 | 0=>⟨0x9c02bba4d222e923,0x9e7bc848271ae82c⟩
 | 1=>⟨0xd07a507939c09498,0xd14819e8ed644fea⟩
 | 2=>⟨-0xed327df703e0f,0x14ec6797090dd7⟩
 | 3=>⟨0xa23126688dacd082,0xa5d6ba9f14c4ec78⟩
 | 4=>⟨0xd995314a7063c2d0,0xda261af6e4bbb27f⟩
 | 5=>⟨-0x19619f87dd0741892,-0x1908570600540eca4⟩
 | _=>⟨0x81b03419f04e667c,0x82a394194373346d⟩
theorem t7_verified : guard false (interval 7660 7680 net) t7=true:=by decide +kernel
theorem t7_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 95 7660 7680) (bs g)) allowance=t7 g:=by interval_cases g <;>decide +kernel
theorem t7_radius : -129*s≤100*(frac 95 7660 7680).lo ∧ 100*(frac 95 7660 7680).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B47
