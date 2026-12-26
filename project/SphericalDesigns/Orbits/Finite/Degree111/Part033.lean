import SphericalDesigns.Orbits.Finite.Degree111.Inputs

namespace SphericalDesigns.Orbits.Degree111
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows395 : Fast.Chunk cfg 395 4 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=2) (by decide +kernel)
theorem rows399 : Fast.Chunk cfg 399 4 :=
  Fast.Band.valid (r:=11) (k:=8) (s:=2) (by decide +kernel)
theorem rows403 : Fast.Chunk cfg 403 4 :=
  Fast.Band.valid (r:=11) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree111
