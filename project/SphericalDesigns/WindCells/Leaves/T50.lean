import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B50
namespace SphericalDesigns.Mask.Sample.B50
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b500
 | 1=>b501
 | 2=>b502
 | 3=>b503
 | 4=>b504
 | 5=>b505
 | _=>b506
theorem fromOriginal (g:Nat)(hg:g<7):checked 101 g (bs g)=true:=by
 interval_cases g
 · exact b500_check
 · exact b501_check
 · exact b502_check
 · exact b503_check
 · exact b504_check
 · exact b505_check
 · exact b506_check
def t0 : Nat→ZBox
 | 0=>⟨0x8a4983ee6bf7248b,0x8d20bba0aca7317d⟩
 | 1=>⟨0xd5f2dda1317f34d5,0xd6c3076121f635e9⟩
 | 2=>⟨0x15942e755b52f4,0x352def6022ce8a⟩
 | 3=>⟨0x89b0dd98382faa31,0x8d5d0e3817ff869b⟩
 | 4=>⟨0xd5cdd6ce4ab18051,0xd65fedee132b85e2⟩
 | 5=>⟨-0x1b0690d4526c85ddc,-0x1a64b5a9ed2f699b3⟩
 | _=>⟨0x7d8eae695e5cecc0,0x7e78cef57dbd998c⟩
theorem t0_verified : guard false (interval 8000 8020 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 101 8000 8020) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 101 8000 8020).lo ∧ 100*(frac 101 8000 8020).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x8935d92e52cd7a5d,0x8c0ed55001e762bd⟩
 | 1=>⟨0xd6435767eb3a88c4,0xd713a57431f11252⟩
 | 2=>⟨0x12eb949b580dad,0x2ff041052a1f77⟩
 | 3=>⟨0x8844ed289c7911f0,0x8bf388af03554755⟩
 | 4=>⟨0xd5958ebf430ea6da,0xd6278c6c9bfaae7f⟩
 | 5=>⟨-0x1b3ab814357938553,-0x1a9f13c3fc5172ba1⟩
 | _=>⟨0x7d64038bd825f147,0x7e0d146d9766d3e1⟩
theorem t1_verified : guard false (interval 8020 8040 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 101 8020 8040) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 101 8020 8040).lo ∧ 100*(frac 101 8020 8040).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x881fdde495952e7f,0x8afaca0256486c14⟩
 | 1=>⟨0xd69394fd63575076,0xd7642ddc2ccd4ef4⟩
 | 2=>⟨0xcd8b8998a9bc5,0x283d690239fc79⟩
 | 3=>⟨0x86d87cd53921050d,0x8a89af7d93f92b4a⟩
 | 4=>⟨0xd55d6b2a19bbc789,0xd5ef49140ec6919e⟩
 | 5=>⟨-0x1b6f175aa49d8002b,-0x1adad02db1a0e393c⟩
 | _=>⟨0x7d4ae6f7006e45dd,0x7db94aa5c5a7db39⟩
theorem t2_verified : guard false (interval 8040 8060 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 101 8040 8060) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 101 8040 8060).lo ∧ 100*(frac 101 8040 8060).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x8705565d30e33dde,0x89e4b414e342a28a⟩
 | 1=>⟨0xd6e3a53f254968bb,0xd7b4b8a162af0155⟩
 | 2=>⟨0x25ef84df242cb,0x1f44971f25ba82⟩
 | 3=>⟨0x856b399db86b698c,0x891f9db1c957c7cf⟩
 | 4=>⟨0xd52538c9a40ecc81,0xd5b730d81e46e607⟩
 | 5=>⟨-0x1ba5c11495b215635,-0x1b15d53c1a97662f7⟩
 | _=>⟨0x7d2fdfe484594d22,0x7d7da70306874fa9⟩
theorem t3_verified : guard false (interval 8060 8080 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 101 8060 8080) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 101 8060 8080).lo ∧ 100*(frac 101 8060 8080).hi≤129*s:=by decide +kernel
def t4 : Nat→ZBox
 | 0=>⟨0x85e82726e96157c3,0x88cc7540c82fe143⟩
 | 1=>⟨0xd73396bedf70a709,0xd80535943c1d5852⟩
 | 2=>⟨-0x9ac30252e31c3,0x14a11120a1d2c2⟩
 | 3=>⟨0x83fd9e4e69164e11,0x87b5357a37715afc⟩
 | 4=>⟨0xd4ed33ac5856184c,0xd57f4cb683fd1ae5⟩
 | 5=>⟨-0x1bd97ae4269475adb,-0x1b4e81b78d8966e62⟩
 | _=>⟨0x7d2326690be0ca92,0x7d583959fb26df0b⟩
theorem t4_verified : guard false (interval 8080 8100 net) t4=true:=by decide +kernel
theorem t4_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 101 8080 8100) (bs g)) allowance=t4 g:=by interval_cases g <;>decide +kernel
theorem t4_radius : -129*s≤100*(frac 101 8080 8100).lo ∧ 100*(frac 101 8080 8100).hi≤129*s:=by decide +kernel
def t5 : Nat→ZBox
 | 0=>⟨0x84c9158f7301491e,0x87b2aedca088ca8f⟩
 | 1=>⟨0xd783745e5b38c68a,0xd855ad1d68da8c12⟩
 | 2=>⟨-0x15c653f098d597,0x94c205b869974⟩
 | 3=>⟨0x828ff63115436684,0x864aa49b1edc2e03⟩
 | 4=>⟨0xd4b573001fc252e2,0xd547b88ee0ca9803⟩
 | 5=>⟨-0x1c07e70b2ef6594e7,-0x1b81925c5e997bab1⟩
 | _=>⟨0x7d23d1f6c02fde93,0x7d5aed957bf0e08e⟩
theorem t5_verified : guard false (interval 8100 8120 net) t5=true:=by decide +kernel
theorem t5_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 101 8100 8120) (bs g)) allowance=t5 g:=by interval_cases g <;>decide +kernel
theorem t5_radius : -129*s≤100*(frac 101 8100 8120).lo ∧ 100*(frac 101 8100 8120).hi≤129*s:=by decide +kernel
def t6 : Nat→ZBox
 | 0=>⟨0x83a84c55c0001722,0x869944f26d725168⟩
 | 1=>⟨0xd7d343fccdb0afa3,0xd8a63cba73bbe71a⟩
 | 2=>⟨-0x2102754c165236,-0x61a9bc4ea773⟩
 | 3=>⟨0x81226bcf3abf8909,0x84e06a3b7e99c005⟩
 | 4=>⟨0xd47df095aa44f950,0xd510b87fd33131ed⟩
 | 5=>⟨-0x1c320680c5af3e42b,-0x1ba849b3f04ba241d⟩
 | _=>⟨0x7d23d22ff264fcbb,0x7d717b6c67a4c189⟩
theorem t6_verified : guard false (interval 8120 8140 net) t6=true:=by decide +kernel
theorem t6_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 101 8120 8140) (bs g)) allowance=t6 g:=by interval_cases g <;>decide +kernel
theorem t6_radius : -129*s≤100*(frac 101 8120 8140).lo ∧ 100*(frac 101 8120 8140).hi≤129*s:=by decide +kernel
def t7 : Nat→ZBox
 | 0=>⟨0x82860dfe5222179b,0x857e54b736e68c94⟩
 | 1=>⟨0xd82312ca75c4f44e,0xd8f6d7b1730a775a⟩
 | 2=>⟨-0x2a6e2457468228,-0x80993ac3bb4d0⟩
 | 3=>⟨0x7fb5402e366a6ee5,0x8376b555bb7941ab⟩
 | 4=>⟨0xd446b30d3610fb40,0xd4da0719c33fa39e⟩
 | 5=>⟨-0x1c565e01585629a7b,-0x1bc770f2c03a40a6b⟩
 | _=>⟨0x7d1f0a28e6a3df8c,0x7d86a60861a2452c⟩
theorem t7_verified : guard false (interval 8140 8160 net) t7=true:=by decide +kernel
theorem t7_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 101 8140 8160) (bs g)) allowance=t7 g:=by interval_cases g <;>decide +kernel
theorem t7_radius : -129*s≤100*(frac 101 8140 8160).lo ∧ 100*(frac 101 8140 8160).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B50
