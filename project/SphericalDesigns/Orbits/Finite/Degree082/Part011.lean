import SphericalDesigns.Orbits.Finite.Degree082.Inputs

namespace SphericalDesigns.Orbits.Degree082
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows162 : Fast.Chunk cfg 162 5 :=
  Fast.Band.valid (r:=2) (k:=5) (s:=1) (by decide +kernel)
theorem rows167 : Fast.Chunk cfg 167 5 :=
  Fast.Band.valid (r:=2) (k:=10) (s:=1) (by decide +kernel)
theorem rows172 : Fast.Chunk cfg 172 5 :=
  Fast.Band.valid (r:=2) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree082
