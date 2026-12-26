import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows491 : Fast.Chunk cfg 491 2 :=
  Fast.Band.valid (r:=12) (k:=24) (s:=2) (by decide +kernel)
theorem rows493 : Fast.Chunk cfg 493 3 :=
  Fast.Band.valid (r:=13) (k:=0) (s:=2) (by decide +kernel)
theorem rows496 : Fast.Chunk cfg 496 3 :=
  Fast.Band.valid (r:=13) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
