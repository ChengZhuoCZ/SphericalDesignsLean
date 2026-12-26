import SphericalDesigns.BoxCenter954.Dict.Linear0
import SphericalDesigns.BoxCenter954.Dict.Linear1
import SphericalDesigns.BoxCenter954.Dict.Linear2
import SphericalDesigns.BoxCenter954.Dict.Linear3
import SphericalDesigns.Box954.Dual.Sound
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Real CenterWords Kernel.Characteristic.Direct954 SourceSolve
set_option maxRecDepth 65536
set_option maxHeartbeats 1200000
private theorem linDict(j:Fin 250):condition .linear j.val:=by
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
theorem actual_dictionary:SameLinear:=by
 intro c s k
 unfold cfun under
 by_cases bk:-125≤k ∧ k<125
 · rw[if_pos bk,if_pos bk]
   let i:= (k+125).toNat
   have p:i<250:=by dsimp[i];omega
   have eq:=linDict ⟨i,p⟩ c s
   change cdata (if c=s then 0 else ix c+1) i=center i c s at eq
   unfold cdata at eq;rw[if_pos p] at eq
   cases c <;>cases s <;>simpa only [classIx,ix,Bool.false_eq_true,if_false,if_true,reduceCtorEq,Nat.reduceAdd,beq_iff_eq,Nat.mul_comm] using eq
 · rw[if_neg bk,if_neg bk]
#print axioms actual_dictionary
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
