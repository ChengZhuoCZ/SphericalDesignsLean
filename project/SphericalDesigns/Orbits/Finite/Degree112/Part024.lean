import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows144 : Fast.Chunk cfg 144 2 :=
  Fast.Band.valid (r:=1) (k:=32) (s:=1) (by decide +kernel)
theorem rows146 : Fast.Chunk cfg 146 2 :=
  Fast.Band.valid (r:=1) (k:=34) (s:=1) (by decide +kernel)
theorem rows148 : Fast.Chunk cfg 148 2 :=
  Fast.Band.valid (r:=1) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
