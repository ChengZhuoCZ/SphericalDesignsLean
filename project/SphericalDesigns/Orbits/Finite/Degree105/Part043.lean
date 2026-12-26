import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows254 : Fast.Chunk cfg 254 2 :=
  Fast.Band.valid (r:=5) (k:=20) (s:=2) (by decide +kernel)
theorem rows256 : Fast.Chunk cfg 256 2 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=2) (by decide +kernel)
theorem rows258 : Fast.Chunk cfg 258 2 :=
  Fast.Band.valid (r:=5) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
