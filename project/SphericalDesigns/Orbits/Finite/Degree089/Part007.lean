import SphericalDesigns.Orbits.Finite.Degree089.Inputs

namespace SphericalDesigns.Orbits.Degree089
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows194 : Fast.Chunk cfg 194 10 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)
theorem rows204 : Fast.Chunk cfg 204 5 :=
  Fast.Band.valid (r:=6) (k:=20) (s:=2) (by decide +kernel)
theorem rows209 : Fast.Chunk cfg 209 10 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree089
