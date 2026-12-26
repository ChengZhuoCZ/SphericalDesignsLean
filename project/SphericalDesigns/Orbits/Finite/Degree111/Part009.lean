import SphericalDesigns.Orbits.Finite.Degree111.Inputs

namespace SphericalDesigns.Orbits.Degree111
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows107 : Fast.Chunk cfg 107 4 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=2) (by decide +kernel)
theorem rows111 : Fast.Chunk cfg 111 4 :=
  Fast.Band.valid (r:=2) (k:=8) (s:=2) (by decide +kernel)
theorem rows115 : Fast.Chunk cfg 115 4 :=
  Fast.Band.valid (r:=2) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree111
