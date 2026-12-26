import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows531 : Fast.Chunk cfg 531 1 :=
  Fast.Band.valid (r:=9) (k:=20) (s:=2) (by decide +kernel)
theorem rows532 : Fast.Chunk cfg 532 1 :=
  Fast.Band.valid (r:=9) (k:=22) (s:=2) (by decide +kernel)
theorem rows533 : Fast.Chunk cfg 533 1 :=
  Fast.Band.valid (r:=9) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147
