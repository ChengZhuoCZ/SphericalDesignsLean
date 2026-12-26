import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows83 : Fast.Chunk cfg 83 2 :=
  Fast.Band.valid (r:=1) (k:=36) (s:=2) (by decide +kernel)
theorem rows85 : Fast.Chunk cfg 85 2 :=
  Fast.Band.valid (r:=1) (k:=40) (s:=2) (by decide +kernel)
theorem rows87 : Fast.Chunk cfg 87 2 :=
  Fast.Band.valid (r:=1) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
