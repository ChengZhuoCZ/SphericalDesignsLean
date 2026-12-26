import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows160 : Fast.Chunk cfg 160 2 :=
  Fast.Band.valid (r:=3) (k:=16) (s:=2) (by decide +kernel)
theorem rows162 : Fast.Chunk cfg 162 2 :=
  Fast.Band.valid (r:=3) (k:=20) (s:=2) (by decide +kernel)
theorem rows164 : Fast.Chunk cfg 164 2 :=
  Fast.Band.valid (r:=3) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
