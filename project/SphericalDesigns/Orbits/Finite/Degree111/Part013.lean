import SphericalDesigns.Orbits.Finite.Degree111.Inputs

namespace SphericalDesigns.Orbits.Degree111
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows155 : Fast.Chunk cfg 155 4 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)
theorem rows159 : Fast.Chunk cfg 159 4 :=
  Fast.Band.valid (r:=3) (k:=8) (s:=2) (by decide +kernel)
theorem rows163 : Fast.Chunk cfg 163 4 :=
  Fast.Band.valid (r:=3) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree111
