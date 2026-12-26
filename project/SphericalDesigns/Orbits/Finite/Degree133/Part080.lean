import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows240 : Fast.Chunk cfg 240 1 :=
  Fast.Band.valid (r:=3) (k:=92) (s:=2) (by decide +kernel)
theorem rows241 : Fast.Chunk cfg 241 1 :=
  Fast.Band.valid (r:=3) (k:=94) (s:=2) (by decide +kernel)
theorem rows242 : Fast.Chunk cfg 242 1 :=
  Fast.Band.valid (r:=3) (k:=96) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
