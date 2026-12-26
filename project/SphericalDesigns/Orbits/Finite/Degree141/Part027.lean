import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows81 : Fast.Chunk cfg 81 1 :=
  Fast.Band.valid (r:=1) (k:=22) (s:=2) (by decide +kernel)
theorem rows82 : Fast.Chunk cfg 82 1 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=2) (by decide +kernel)
theorem rows83 : Fast.Chunk cfg 83 1 :=
  Fast.Band.valid (r:=1) (k:=26) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
