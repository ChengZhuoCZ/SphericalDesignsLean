import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows48 : Fast.Chunk cfg 48 2 :=
  Fast.Band.valid (r:=0) (k:=49) (s:=1) (by decide +kernel)
theorem rows50 : Fast.Chunk cfg 50 2 :=
  Fast.Band.valid (r:=0) (k:=51) (s:=1) (by decide +kernel)
theorem rows52 : Fast.Chunk cfg 52 2 :=
  Fast.Band.valid (r:=0) (k:=53) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
