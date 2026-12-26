import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows981 : Fast.Chunk cfg 981 1 :=
  Fast.Band.valid (r:=17) (k:=26) (s:=2) (by decide +kernel)
theorem rows982 : Fast.Chunk cfg 982 1 :=
  Fast.Band.valid (r:=17) (k:=28) (s:=2) (by decide +kernel)
theorem rows983 : Fast.Chunk cfg 983 1 :=
  Fast.Band.valid (r:=17) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
