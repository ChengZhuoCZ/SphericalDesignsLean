import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows148 : Fast.Chunk cfg 148 2 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=2) (by decide +kernel)
theorem rows150 : Fast.Chunk cfg 150 2 :=
  Fast.Band.valid (r:=2) (k:=32) (s:=2) (by decide +kernel)
theorem rows152 : Fast.Chunk cfg 152 2 :=
  Fast.Band.valid (r:=2) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
