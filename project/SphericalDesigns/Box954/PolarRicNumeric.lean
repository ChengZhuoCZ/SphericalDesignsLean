import Init
namespace SphericalDesigns.Polar.RicCert
def Q:Nat:=2^22
def S:Nat:=2^80
def B:Nat:=2^1024
def ceil(n d:Nat):Nat:=(n+d-1)/d
def fact:Nat→Nat
 | 0 => 1
 | k+1 => (k+1)*fact k
def start(m b:Nat):Nat:=ceil (B*2*(2*m+1)*fact (2*m)*(b*(Q-b))^m)
  ((fact m)^2*m*(m+1)*Q^(2*m))
def ratio0 (q s m a:Nat) := ceil ((2*m+1)*(q-2*a)*s) q
def ratioPos(q s m a k old:Nat):Nat:=
 let n:=m+k;let p:=q-2*a
 max 1 (ceil (s*((2*n+1)*p*old-(2*m+k)*q*s)) ((k+1)*q*old))
def stepGen(q s m a k old:Nat):Nat:= if k=0 then ratio0 q s m a else ratioPos q s m a k old
theorem stepGen_zero (q s m a old:Nat):stepGen q s m a 0 old=ratio0 q s m a:=rfl
theorem stepGen_pos (q s m a k old:Nat)(h:k≠0):stepGen q s m a k old=ratioPos q s m a k old:=if_neg h
abbrev nextR(m a k old:Nat):Nat:=stepGen Q S m a k old
def nextW(m k r old:Nat):Nat:=
 let n:=m+k
 ceil (old*(2*n+3)*n*(k+1)*r^2) (S^2*(2*n+1)*(n+2)*(2*m+k+1))
structure Box where
 ratio : Nat
 amp : Nat
 acc : Nat
 deriving Inhabited
def base(m b:Nat):Box:=⟨S,start m b,0⟩
def advance(m a k:Nat)(x:Box):Box:=
 let r:=nextR m a k x.ratio
 ⟨r,nextW m k r x.amp,x.acc+x.amp⟩
def state(m a b:Nat):Nat→Box
 | 0 => base m b
 | k+1 => advance m a k (state m a b k)
def good(m a b c:Nat):Prop:=
  16*m^2*((state m a b (954-m)).acc)*10^12 ≤ c^2*B
instance(m a b c:Nat):Decidable (good m a b c):=by unfold good;infer_instance
end SphericalDesigns.Polar.RicCert
