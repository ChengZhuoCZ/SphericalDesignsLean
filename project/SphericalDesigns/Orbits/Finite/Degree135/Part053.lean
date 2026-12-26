import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows317 : Fast.Chunk cfg 317 2 :=
  Fast.Band.valid (r:=5) (k:=36) (s:=2) (by decide +kernel)
theorem rows319 : Fast.Chunk cfg 319 2 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=2) (by decide +kernel)
theorem rows321 : Fast.Chunk cfg 321 2 :=
  Fast.Band.valid (r:=5) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
