import Init

/-! Operations on entire rows for the finite, reflection-symmetric estimates.
No evaluation oracle is used. The fixed spacing is larger than the sum of
the two input widths and the logarithm of the maximum number of columns. -/
namespace SphericalDesigns.Dense
noncomputable section
set_option maxRecDepth 32768

def pitch := 256
def half := 112
def bias : Nat := 2^112
def mask : Nat := 2^113-1
def ones (d : Nat) := Nat.div (Nat.sub (Nat.shiftLeft 1 (Nat.mul 256 d)) 1) (2^256 - 1)
def stripe (d : Nat) := Nat.shiftLeft (ones d) 112
def band (d : Nat) := Nat.mul (ones d) mask
def sweep (d x : Nat) := Nat.land x (band d)
def clean (d x : Nat) := Nat.beq (sweep d x) x

def bits (k x : Nat) := Nat.land (Nat.shiftRight x k) mask
def entry (d row x : Nat) : Int := (bits (Nat.mul 256 row) (Nat.add x (stripe d)) : Int)-bias

def fits (d x : Nat) := clean d (Nat.add x (stripe d))
/-- The two fields encode a column and a weighted copy. The second one
is nonnegative. Signs can be moved to the first field. -/
abbrev Duo := Nat × Nat

/-- Distribute columns with zero first entries across kernel expression
hashes. The low 64 bits are discarded on every access. -/
def tagged (x : Nat) :=
  Nat.add (Nat.shiftLeft x 64) (Nat.land (Nat.shiftRight x 256) (2^64-1))

def pair (d : Nat) (y w : Int) : Duo :=
  let z := w * y
  (tagged (stripe d + (if z < 0 then -y else y) : Int).toNat, z.natAbs)

def mass (s : List Duo) : Nat :=
  List.rec (motive:=fun _ => Nat) 0 (fun x _ rest => Nat.add x.2 rest) s

def product (s : List Duo) (k : Nat) : Nat :=
  List.rec (motive:=fun _ => Nat) 0 (fun x _ rest =>
    Nat.add (Nat.mul (Nat.land (Nat.shiftRight x.1 (Nat.add k 64)) mask) x.2) rest) s

def row (s : List Duo) (u : Nat) : Int :=
  (product s (Nat.mul 256 u) : Int) - Nat.shiftLeft (mass s) 112

def sumNat (s : List Nat) : Nat :=
  List.rec (motive:=fun _ => Nat) 0 (fun x _ rest => Nat.add x rest) s

def squares (s : List Nat) (pad k : Nat) : Nat :=
  List.rec (motive:=fun _ => Nat) 0 (fun x _ rest =>
    Nat.add (Nat.mul (Nat.land (Nat.shiftRight (Nat.add x pad) k) mask) x) rest) s

/-- All entries at and above the index limit in each batch are zero. -/
structure Batch where
  lim : Nat
  cols : List Nat

def blockFits (d : Nat) (b : Batch) : Bool :=
  Nat.ble b.lim d && b.cols.all (fits b.lim)

def used (bs : List Batch) (u : Nat) : Nat :=
  List.rec (motive:=fun _ => Nat) 0 (fun b _ rest =>
    bif Nat.ble b.lim u then rest else Nat.add (sumNat b.cols) rest) bs

def pieces (bs : List Batch) (u : Nat) : Nat :=
  List.rec (motive:=fun _ => Nat) 0 (fun b _ rest =>
    bif Nat.ble b.lim u then rest else Nat.add (squares b.cols (stripe b.lim) (Nat.mul 256 u)) rest) bs

def factorRow (bs : List Batch) (u : Nat) : Int :=
  (pieces bs u : Int) - Nat.shiftLeft (used bs u) 112

def length (bs : List Batch) : Nat :=
  List.rec (motive:=fun _ => Nat) 0 (fun b _ rest => Nat.add b.cols.length rest) bs

def factorFit (d : Nat) (bs : List Batch) :=
  bs.all (blockFits d) && Nat.ble (length bs) 512

def every (f : Nat → Bool) (n : Nat) : Bool :=
  Nat.rec (motive:=fun _ => Bool) true (fun i h => f i && h) n

end
end SphericalDesigns.Dense
