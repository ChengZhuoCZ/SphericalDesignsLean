import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows406 : Fast.Chunk cfg 406 2 :=
  Fast.Band.valid (r:=6) (k:=64) (s:=2) (by decide +kernel)
theorem rows408 : Fast.Chunk cfg 408 2 :=
  Fast.Band.valid (r:=6) (k:=68) (s:=2) (by decide +kernel)
theorem rows410 : Fast.Chunk cfg 410 2 :=
  Fast.Band.valid (r:=6) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
