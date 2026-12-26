import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows71 : Fast.Chunk cfg 71 2 :=
  Fast.Band.valid (r:=1) (k:=12) (s:=2) (by decide +kernel)
theorem rows73 : Fast.Chunk cfg 73 2 :=
  Fast.Band.valid (r:=1) (k:=16) (s:=2) (by decide +kernel)
theorem rows75 : Fast.Chunk cfg 75 2 :=
  Fast.Band.valid (r:=1) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
