import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B26
namespace SphericalDesigns.Mask.Sample.B26
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b260
 | 1=>b261
 | 2=>b262
 | 3=>b263
 | 4=>b264
 | 5=>b265
 | _=>b266
theorem fromOriginal (g:Nat)(hg:g<7):checked 53 g (bs g)=true:=by
 interval_cases g
 · exact b260_check
 · exact b261_check
 · exact b262_check
 · exact b263_check
 · exact b264_check
 · exact b265_check
 · exact b266_check
def t0 : Nat→ZBox
 | 0=>⟨0x146340f8d65efc2f5,0x1490a3e2ffed08ee6⟩
 | 1=>⟨0x85d560ec079347c4,0x875398b1b87bb82d⟩
 | 2=>⟨-0xda231ca4244cf,0x3786a4b8a5a171⟩
 | 3=>⟨0x26cb2e6e8a39d2f07,0x2796dc5fdd550cd24⟩
 | 4=>⟨0x1017ab5ca6db1ce91,0x101afed2701af0060⟩
 | 5=>⟨-0x1d3f8b5966fa7c0a2,-0x1d0340285bbf9b775⟩
 | _=>⟨0xf2bdca29e4f1689b,0xf7c5891a1d3409dc⟩
theorem t0_verified : guard false (interval 4160 4200 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 53 4160 4200) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 53 4160 4200).lo ∧ 100*(frac 53 4160 4200).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x143e22a248d7d44fa,0x146b66c39e894ff90⟩
 | 1=>⟨0x870f51e4e84ea456,0x8888dc1c27191704⟩
 | 2=>⟨0x2a9e166c2fed74,0x58a6cdf68e4de0⟩
 | 3=>⟨0x2627382cb36a18eef,0x26ef7105d3958ba07⟩
 | 4=>⟨0x101576c73de5719c4,0x1018d5193ae8763d9⟩
 | 5=>⟨-0x1d10ef1608349048a,-0x1cd5d89b605e9e194⟩
 | _=>⟨0xeed7df5d66a05d32,0xf3ce6ca5e58bbc62⟩
theorem t1_verified : guard false (interval 4200 4240 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 53 4200 4240) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 53 4200 4240).lo ∧ 100*(frac 53 4200 4240).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x14191efdb4ae322e5,0x1446653e87260fe0e⟩
 | 1=>⟨0x8844253a0a11d82c,0x89bbcdad5bbcce13⟩
 | 2=>⟨0x517cc424762980,0x72157c0731600a⟩
 | 3=>⟨0x2584df2d40c8c36f8,0x264b9df084d5a3123⟩
 | 4=>⟨0x101262f9570ca9642,0x10161c81819e5877e⟩
 | 5=>⟨-0x1ce0f4bd567fe08a6,-0x1ca24b7e2f40c5376⟩
 | _=>⟨0xeac20c2d28074b11,0xefc06be309e98cb1⟩
theorem t2_verified : guard false (interval 4240 4280 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 53 4240 4280) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 53 4240 4280).lo ∧ 100*(frac 53 4240 4280).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x13f45abe19b3f5a42,0x1421c7bfdd275a1ca⟩
 | 1=>⟨0x8970f92475f22dac,0x8ae9a56de00d959a⟩
 | 2=>⟨0x518b390b7037ab,0x74731157f4219f⟩
 | 3=>⟨0x24e5fe9173d7d6fec,0x25ad34d5ffe807bc7⟩
 | 4=>⟨0x100ec29286775d111,0x101324b6cd901ce66⟩
 | 5=>⟨-0x1caeaefa3c76d96df,-0x1c67858836cfa8eb0⟩
 | _=>⟨0xe6c114996edc23ac,0xebd6ce6d3618a67a⟩
theorem t3_verified : guard false (interval 4280 4320 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 53 4280 4320) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 53 4280 4320).lo ∧ 100*(frac 53 4280 4320).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B26
