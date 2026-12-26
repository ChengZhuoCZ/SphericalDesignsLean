import SphericalDesigns.Orbits.Finite.Degree111.Inputs

namespace SphericalDesigns.Orbits.Degree111
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows95 : Fast.Chunk cfg 95 4 :=
  Fast.Band.valid (r:=1) (k:=80) (s:=2) (by decide +kernel)
theorem rows99 : Fast.Chunk cfg 99 4 :=
  Fast.Band.valid (r:=1) (k:=88) (s:=2) (by decide +kernel)
theorem rows103 : Fast.Chunk cfg 103 4 :=
  Fast.Band.valid (r:=1) (k:=96) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree111
