import SphericalDesigns.Orbits.Finite.Degree111.Inputs

namespace SphericalDesigns.Orbits.Degree111
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows167 : Fast.Chunk cfg 167 4 :=
  Fast.Band.valid (r:=3) (k:=24) (s:=2) (by decide +kernel)
theorem rows171 : Fast.Chunk cfg 171 4 :=
  Fast.Band.valid (r:=3) (k:=32) (s:=2) (by decide +kernel)
theorem rows175 : Fast.Chunk cfg 175 4 :=
  Fast.Band.valid (r:=3) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree111
