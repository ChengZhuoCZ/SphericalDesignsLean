import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows981 : Fast.Chunk cfg 981 1 :=
  Fast.Band.valid (r:=18) (k:=20) (s:=2) (by decide +kernel)
theorem rows982 : Fast.Chunk cfg 982 1 :=
  Fast.Band.valid (r:=18) (k:=22) (s:=2) (by decide +kernel)
theorem rows983 : Fast.Chunk cfg 983 1 :=
  Fast.Band.valid (r:=18) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
