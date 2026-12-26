import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows297 : Fast.Chunk cfg 297 5 :=
  Fast.Band.valid (r:=8) (k:=20) (s:=2) (by decide +kernel)
theorem rows302 : Fast.Chunk cfg 302 5 :=
  Fast.Band.valid (r:=8) (k:=30) (s:=2) (by decide +kernel)
theorem rows307 : Fast.Chunk cfg 307 5 :=
  Fast.Band.valid (r:=8) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
