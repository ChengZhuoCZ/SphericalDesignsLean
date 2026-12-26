import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows210 : Fast.Chunk cfg 210 2 :=
  Fast.Band.valid (r:=1) (k:=90) (s:=1) (by decide +kernel)
theorem rows212 : Fast.Chunk cfg 212 2 :=
  Fast.Band.valid (r:=1) (k:=92) (s:=1) (by decide +kernel)
theorem rows214 : Fast.Chunk cfg 214 2 :=
  Fast.Band.valid (r:=1) (k:=94) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
