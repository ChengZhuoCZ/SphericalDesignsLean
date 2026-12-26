import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows72 : Fast.Chunk cfg 72 1 :=
  Fast.Band.valid (r:=1) (k:=4) (s:=2) (by decide +kernel)
theorem rows73 : Fast.Chunk cfg 73 1 :=
  Fast.Band.valid (r:=1) (k:=6) (s:=2) (by decide +kernel)
theorem rows74 : Fast.Chunk cfg 74 1 :=
  Fast.Band.valid (r:=1) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
