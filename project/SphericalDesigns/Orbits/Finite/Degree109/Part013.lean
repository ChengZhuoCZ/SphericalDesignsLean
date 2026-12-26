import SphericalDesigns.Orbits.Finite.Degree109.Inputs

namespace SphericalDesigns.Orbits.Degree109
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows194 : Fast.Chunk cfg 194 5 :=
  Fast.Band.valid (r:=4) (k:=10) (s:=2) (by decide +kernel)
theorem rows199 : Fast.Chunk cfg 199 5 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=2) (by decide +kernel)
theorem rows204 : Fast.Chunk cfg 204 5 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree109
