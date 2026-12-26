import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows981 : Fast.Chunk cfg 981 1 :=
  Fast.Band.valid (r:=12) (k:=10) (s:=1) (by decide +kernel)
theorem rows982 : Fast.Chunk cfg 982 1 :=
  Fast.Band.valid (r:=12) (k:=11) (s:=1) (by decide +kernel)
theorem rows983 : Fast.Chunk cfg 983 1 :=
  Fast.Band.valid (r:=12) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
