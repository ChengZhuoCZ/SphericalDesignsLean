import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1413 : Fast.Chunk cfg 1413 1 :=
  Fast.Band.valid (r:=17) (k:=3) (s:=1) (by decide +kernel)
theorem rows1414 : Fast.Chunk cfg 1414 1 :=
  Fast.Band.valid (r:=17) (k:=4) (s:=1) (by decide +kernel)
theorem rows1415 : Fast.Chunk cfg 1415 1 :=
  Fast.Band.valid (r:=17) (k:=5) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
