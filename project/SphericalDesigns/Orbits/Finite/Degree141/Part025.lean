import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows75 : Fast.Chunk cfg 75 1 :=
  Fast.Band.valid (r:=1) (k:=10) (s:=2) (by decide +kernel)
theorem rows76 : Fast.Chunk cfg 76 1 :=
  Fast.Band.valid (r:=1) (k:=12) (s:=2) (by decide +kernel)
theorem rows77 : Fast.Chunk cfg 77 1 :=
  Fast.Band.valid (r:=1) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
