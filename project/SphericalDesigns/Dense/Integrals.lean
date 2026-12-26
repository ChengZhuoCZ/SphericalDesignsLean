import SphericalDesigns.Dense.Read

/-! Integer enclosures for the integrals of cosine products and
regularized integrals with weight cosecant on the polar interval. -/
namespace SphericalDesigns.Dense
open Finset VerifiedDot
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 49152
set_option exponentiation.threshold 1024
set_option Elab.async false

def number (x j : ℕ) : ℤ := (Nat.land (Nat.shiftRight x (Nat.mul 256 j)) (2^193-1):ℤ) - 2^192

lemma number_eq (x j : ℕ) : number x j = signedLane 256 192 x j := by
  change (((x >>> (256*j)) &&& (2^193-1):ℕ):ℤ) - 2^192 = _
  rw [Nat.and_two_pow_sub_one_eq_mod,Nat.shiftRight_eq_div_pow,pow_mul,signedLane,lane,digit,
    Nat.mod_mod_of_dvd _ (pow_dvd_pow _ (by decide : 192+1 ≤ 256))]

def correctAt (i : ℕ) : Bool :=
  let n := (i-512)+(512-i)
  let c := number cosData i
  let r := number harData i
  let a : ℤ := 1-4*(n:ℤ)^2
  let b : ℤ := 2*(n:ℤ)-1
  decide (|c| ≤ 2^165 ∧ |r| ≤ 2^170 ∧
    c = number cosData (512+n) ∧ r = number harData (512+n) ∧
    |c*a-2^163| ≤ |a| ∧
    (if n = 0 then r = 0 else |(r-number harData (512+n-1))*b+2^164| ≤ b))

theorem checkInterval {a b : ℕ} (f : ℕ → Bool)
    (w : every (fun i => f (a+i)) (b-a) = true) : During f a b := by
  intro j l u
  have t := (every_eq _ _).mp w (j-a) (by omega)
  rwa [Nat.add_sub_of_le l] at t

theorem interval0 : During correctAt 0 128 :=
  checkInterval _ (by decide +kernel)

theorem interval1 : During correctAt 128 256 :=
  checkInterval _ (by decide +kernel)

theorem interval2 : During correctAt 256 384 :=
  checkInterval _ (by decide +kernel)

theorem interval3 : During correctAt 384 512 :=
  checkInterval _ (by decide +kernel)

theorem interval4 : During correctAt 512 640 :=
  checkInterval _ (by decide +kernel)

theorem interval5 : During correctAt 640 768 :=
  checkInterval _ (by decide +kernel)

theorem interval6 : During correctAt 768 896 :=
  checkInterval _ (by decide +kernel)

theorem interval7 : During correctAt 896 1024 :=
  checkInterval _ (by decide +kernel)

theorem interval8 : During correctAt 1024 1152 :=
  checkInterval _ (by decide +kernel)

theorem interval9 : During correctAt 1152 1280 :=
  checkInterval _ (by decide +kernel)

theorem interval10 : During correctAt 1280 1408 :=
  checkInterval _ (by decide +kernel)

theorem interval11 : During correctAt 1408 1536 :=
  checkInterval _ (by decide +kernel)

theorem all : During correctAt 0 1536 :=
  (During.trans interval0 (During.trans interval1 (During.trans interval2 (During.trans interval3 (During.trans interval4 (During.trans interval5 (During.trans interval6 (During.trans interval7 (During.trans interval8 (During.trans interval9 (During.trans interval10 interval11)))))))))))

theorem raw (i : ℕ) (t : i < 1536) :
    let n := (i-512)+(512-i)
    let a : ℤ := 1-4*(n:ℤ)^2
    let b : ℤ := 2*(n:ℤ)-1
    |cd i| ≤ 2^165 ∧ |rd i| ≤ 2^170 ∧ cd i = cd (512+n) ∧ rd i = rd (512+n) ∧
    |cd i*a-2^163| ≤ |a| ∧
    (if n = 0 then rd i = 0 else |(rd i-rd (512+n-1))*b+2^164| ≤ b) := by
  have w := all i (Nat.zero_le _) t
  simpa only [correctAt,decide_eq_true_eq,number_eq,cd,rd] using w

end
end SphericalDesigns.Dense
