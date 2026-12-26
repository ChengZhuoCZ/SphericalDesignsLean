import SphericalDesigns.Orbits.Finite.Degree075.Inputs

namespace SphericalDesigns.Orbits.Degree075
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows71 : Fast.Chunk cfg 71 14 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=2) (by decide +kernel)
theorem rows85 : Fast.Chunk cfg 85 14 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=2) (by decide +kernel)
theorem rows99 : Fast.Chunk cfg 99 2 :=
  Fast.Band.valid (r:=2) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree075
