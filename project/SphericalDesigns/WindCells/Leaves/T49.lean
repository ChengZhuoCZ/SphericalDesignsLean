import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B49
namespace SphericalDesigns.Mask.Sample.B49
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b490
 | 1=>b491
 | 2=>b492
 | 3=>b493
 | 4=>b494
 | 5=>b495
 | _=>b496
theorem fromOriginal (g:Nat)(hg:g<7):checked 99 g (bs g)=true:=by
 interval_cases g
 · exact b490_check
 · exact b491_check
 · exact b492_check
 · exact b493_check
 · exact b494_check
 · exact b495_check
 · exact b496_check
def t0 : Nat→ZBox
 | 0=>⟨0x92bf39dc817cd814,0x955eef6b7a5ece49⟩
 | 1=>⟨0xd364ebb1d868996a,0xd435d9d11a632dc5⟩
 | 2=>⟨-0x293728b08fc5bb,-0x6b6678061b06f⟩
 | 3=>⟨0x9515545037ce7121,0x98b2a49a61c30191⟩
 | 4=>⟨0xd792aa9a5d4f8857,0xd820ed3ff27cd941⟩
 | 5=>⟨-0x19deb5326f6cbab3b,-0x19920730e6fd2e1a7⟩
 | _=>⟨0x80b55272e110a469,0x820d2d62481f06fd⟩
theorem t0_verified : guard false (interval 7840 7860 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 99 7840 7860) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 99 7840 7860).lo ∧ 100*(frac 99 7840 7860).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x91b6ce91be851aac,0x9457db72caf75660⟩
 | 1=>⟨0xd3b7ac7c320dd663,0xd4887911699223c5⟩
 | 2=>⟨-0x1e67e091245308,0x235aa47eb4fa5⟩
 | 3=>⟨0x93a73d39e8d0826d,0x9743a35b45f29fee⟩
 | 4=>⟨0xd75a1db81e15bb2a,0xd7e8a43cdd82fbd2⟩
 | 5=>⟨-0x19e8b963a6bcc0494,-0x199f789c176d58b0a⟩
 | _=>⟨0x8061eb4b32ef87de,0x81a9e4b7f8c6fc03⟩
theorem t1_verified : guard false (interval 7860 7880 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 99 7860 7880) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 99 7860 7880).lo ∧ 100*(frac 99 7860 7880).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x90adb6d35b4526dc,0x93505dda75f99f73⟩
 | 1=>⟨0xd40a2df1a2e27bbd,0xd4dad78c11829e14⟩
 | 2=>⟨-0x123d49c93227a4,0xc7746445769ca⟩
 | 3=>⟨0x923a230cc5d1347f,0x95d63f30d26f2504⟩
 | 4=>⟨0xd72193021d76bc9d,0xd7b07d0024c6d6ee⟩
 | 5=>⟨-0x19f80704cb9275f25,-0x19b04fa013e3fa244⟩
 | _=>⟨0x7ffb256e52506a34,0x813953e9618503a9⟩
theorem t2_verified : guard false (interval 7880 7900 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 99 7880 7900) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 99 7880 7900).lo ∧ 100*(frac 99 7880 7900).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x8fa294dc2b0f2a53,0x9248683bf8878e57⟩
 | 1=>⟨0xd45c66746684b69f,0xd52d3a1b65b5d847⟩
 | 2=>⟨-0x5ada07a6fb0ec,0x17c475ca5baef0⟩
 | 3=>⟨0x90cd03c61775ea71,0x946a45c39c90fc4f⟩
 | 4=>⟨0xd6e8fb5f27158b21,0xd7785cf0993e905b⟩
 | 5=>⟨-0x1a143d2f8734e6495,-0x19c5c424fb4cf16f9⟩
 | _=>⟨0x7f7e9f0a4fb2d449,0x80c30ebe447baa58⟩
theorem t3_verified : guard false (interval 7900 7920 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 99 7900 7920) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 99 7900 7920).lo ∧ 100*(frac 99 7900 7920).hi≤129*s:=by decide +kernel
def t4 : Nat→ZBox
 | 0=>⟨0x8e95c44aaf1677e9,0x913f6b0b0420b16c⟩
 | 1=>⟨0xd4ae52d7e4136278,0xd57f6474acae4255⟩
 | 2=>⟨0x665059bd3d8b1,0x2228e13d120f7b⟩
 | 3=>⟨0x8f608e122d4c90dc,0x92ff77dfbfeb21c1⟩
 | 4=>⟨0xd6b057574b0bd129,0xd7403676f3be8ce4⟩
 | 5=>⟨-0x1a3986119ef17c5e2,-0x19e1c0a49427d9415⟩
 | _=>⟨0x7efb78203f9425dc,0x80454ee17c04a52f⟩
theorem t4_verified : guard false (interval 7920 7940 net) t4=true:=by decide +kernel
theorem t4_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 99 7920 7940) (bs g)) allowance=t4 g:=by interval_cases g <;>decide +kernel
theorem t4_radius : -129*s≤100*(frac 99 7920 7940).lo ∧ 100*(frac 99 7920 7940).hi≤129*s:=by decide +kernel
def t5 : Nat→ZBox
 | 0=>⟨0x8d875044a4e2ff56,0x903571c1700f8fb6⟩
 | 1=>⟨0xd4ffd8178f7b4743,0xd5d13d9a20719b92⟩
 | 2=>⟨0x106442dad96618,0x2a8eedbae0d8fb⟩
 | 3=>⟨0x8df4b1500eb78dbb,0x9195c3041c40d9c8⟩
 | 4=>⟨0xd677a9a4ddd8d670,0xd70808d8c59eae4c⟩
 | 5=>⟨-0x1a65e66e9f277923f,-0x1a02d296145d6140a⟩
 | _=>⟨0x7e7ad12b9f7ce882,0x7fc64b6e9c4b20f3⟩
theorem t5_verified : guard false (interval 7940 7960 net) t5=true:=by decide +kernel
theorem t5_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 99 7940 7960) (bs g)) allowance=t5 g:=by interval_cases g <;>decide +kernel
theorem t5_radius : -129*s≤100*(frac 99 7940 7960).lo ∧ 100*(frac 99 7940 7960).hi≤129*s:=by decide +kernel
def t6 : Nat→ZBox
 | 0=>⟨0x8c76f3cbf421e6bd,0x8f2b80d2f6f4a898⟩
 | 1=>⟨0xd550bc0e8805cff2,0xd622cce6dc7eea70⟩
 | 2=>⟨0x15798daf89ef63,0x314e56be261c6c⟩
 | 3=>⟨0x8c88d01a45dfe14d,0x902d38894bc981bd⟩
 | 4=>⟨0xd63ef6a52d7dd0a9,0xd6cfde2d9d0e1d64⟩
 | 5=>⟨-0x1a98d343f09e6b585,-0x1a238bdbd4aafb41c⟩
 | _=>⟨0x7e0278e0bb2e7526,0x7f5424d06a020710⟩
theorem t6_verified : guard false (interval 7960 7980 net) t6=true:=by decide +kernel
theorem t6_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 99 7960 7980) (bs g)) allowance=t6 g:=by interval_cases g <;>decide +kernel
theorem t6_radius : -129*s≤100*(frac 99 7960 7980).lo ∧ 100*(frac 99 7960 7980).hi≤129*s:=by decide +kernel
def t7 : Nat→ZBox
 | 0=>⟨0x8b647345ab059a8e,0x8e2022ebd21360df⟩
 | 1=>⟨0xd5a154eaf3b20e58,0xd67419cbc4e79232⟩
 | 2=>⟨0x16fd50ba227aa4,0x3566768eb0a2d7⟩
 | 3=>⟨0x8b1cd44090ae7027,0x8ec4d8cf30f29135⟩
 | 4=>⟨0xd6064594671052c4,0xd697b379314c0bd7⟩
 | 5=>⟨-0x1ad13127f5f05cfb3,-0x1a49f44320d59c498⟩
 | _=>⟨0x7d90ef3df9d79472,0x7ef0ec9e71d25d60⟩
theorem t7_verified : guard false (interval 7980 8000 net) t7=true:=by decide +kernel
theorem t7_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 99 7980 8000) (bs g)) allowance=t7 g:=by interval_cases g <;>decide +kernel
theorem t7_radius : -129*s≤100*(frac 99 7980 8000).lo ∧ 100*(frac 99 7980 8000).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B49
