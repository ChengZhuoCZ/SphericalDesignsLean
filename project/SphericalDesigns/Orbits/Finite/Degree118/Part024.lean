import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows144 : Fast.Chunk cfg 144 2 :=
  Fast.Band.valid (r:=1) (k:=26) (s:=1) (by decide +kernel)
theorem rows146 : Fast.Chunk cfg 146 2 :=
  Fast.Band.valid (r:=1) (k:=28) (s:=1) (by decide +kernel)
theorem rows148 : Fast.Chunk cfg 148 2 :=
  Fast.Band.valid (r:=1) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
