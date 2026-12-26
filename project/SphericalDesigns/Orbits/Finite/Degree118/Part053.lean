import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows317 : Fast.Chunk cfg 317 2 :=
  Fast.Band.valid (r:=2) (k:=90) (s:=1) (by decide +kernel)
theorem rows319 : Fast.Chunk cfg 319 2 :=
  Fast.Band.valid (r:=2) (k:=92) (s:=1) (by decide +kernel)
theorem rows321 : Fast.Chunk cfg 321 2 :=
  Fast.Band.valid (r:=2) (k:=94) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
