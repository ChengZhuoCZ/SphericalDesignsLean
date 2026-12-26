import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows492 : Fast.Chunk cfg 492 1 :=
  Fast.Band.valid (r:=8) (k:=26) (s:=2) (by decide +kernel)
theorem rows493 : Fast.Chunk cfg 493 1 :=
  Fast.Band.valid (r:=8) (k:=28) (s:=2) (by decide +kernel)
theorem rows494 : Fast.Chunk cfg 494 1 :=
  Fast.Band.valid (r:=8) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147
