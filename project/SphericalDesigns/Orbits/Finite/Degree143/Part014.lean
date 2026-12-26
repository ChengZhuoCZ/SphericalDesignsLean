import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows83 : Fast.Chunk cfg 83 2 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=2) (by decide +kernel)
theorem rows85 : Fast.Chunk cfg 85 2 :=
  Fast.Band.valid (r:=1) (k:=28) (s:=2) (by decide +kernel)
theorem rows87 : Fast.Chunk cfg 87 2 :=
  Fast.Band.valid (r:=1) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
