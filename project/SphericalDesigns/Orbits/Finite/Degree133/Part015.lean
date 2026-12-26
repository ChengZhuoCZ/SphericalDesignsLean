import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows45 : Fast.Chunk cfg 45 1 :=
  Fast.Band.valid (r:=0) (k:=92) (s:=2) (by decide +kernel)
theorem rows46 : Fast.Chunk cfg 46 1 :=
  Fast.Band.valid (r:=0) (k:=94) (s:=2) (by decide +kernel)
theorem rows47 : Fast.Chunk cfg 47 1 :=
  Fast.Band.valid (r:=0) (k:=96) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
