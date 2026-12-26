import SphericalDesigns.Orbits.Finite.Degree090.Inputs

namespace SphericalDesigns.Orbits.Degree090
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows359 : Fast.Chunk cfg 359 5 :=
  Fast.Band.valid (r:=5) (k:=5) (s:=1) (by decide +kernel)
theorem rows364 : Fast.Chunk cfg 364 5 :=
  Fast.Band.valid (r:=5) (k:=10) (s:=1) (by decide +kernel)
theorem rows369 : Fast.Chunk cfg 369 5 :=
  Fast.Band.valid (r:=5) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree090
