import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows144 : Fast.Chunk cfg 144 1 :=
  Fast.Band.valid (r:=2) (k:=10) (s:=2) (by decide +kernel)
theorem rows145 : Fast.Chunk cfg 145 1 :=
  Fast.Band.valid (r:=2) (k:=12) (s:=2) (by decide +kernel)
theorem rows146 : Fast.Chunk cfg 146 1 :=
  Fast.Band.valid (r:=2) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
