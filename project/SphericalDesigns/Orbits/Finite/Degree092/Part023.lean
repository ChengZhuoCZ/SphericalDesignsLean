import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows204 : Fast.Chunk cfg 204 3 :=
  Fast.Band.valid (r:=2) (k:=27) (s:=1) (by decide +kernel)
theorem rows207 : Fast.Chunk cfg 207 3 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=1) (by decide +kernel)
theorem rows210 : Fast.Chunk cfg 210 3 :=
  Fast.Band.valid (r:=2) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
