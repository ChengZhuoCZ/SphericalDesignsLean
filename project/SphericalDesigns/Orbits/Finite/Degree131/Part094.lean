import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows563 : Fast.Chunk cfg 563 2 :=
  Fast.Band.valid (r:=14) (k:=8) (s:=2) (by decide +kernel)
theorem rows565 : Fast.Chunk cfg 565 2 :=
  Fast.Band.valid (r:=14) (k:=12) (s:=2) (by decide +kernel)
theorem rows567 : Fast.Chunk cfg 567 2 :=
  Fast.Band.valid (r:=14) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
