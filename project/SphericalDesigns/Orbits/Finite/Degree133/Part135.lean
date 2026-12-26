import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows405 : Fast.Chunk cfg 405 1 :=
  Fast.Band.valid (r:=6) (k:=68) (s:=2) (by decide +kernel)
theorem rows406 : Fast.Chunk cfg 406 1 :=
  Fast.Band.valid (r:=6) (k:=70) (s:=2) (by decide +kernel)
theorem rows407 : Fast.Chunk cfg 407 1 :=
  Fast.Band.valid (r:=6) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
