import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows142 : Fast.Chunk cfg 142 2 :=
  Fast.Band.valid (r:=2) (k:=16) (s:=2) (by decide +kernel)
theorem rows144 : Fast.Chunk cfg 144 2 :=
  Fast.Band.valid (r:=2) (k:=20) (s:=2) (by decide +kernel)
theorem rows146 : Fast.Chunk cfg 146 2 :=
  Fast.Band.valid (r:=2) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
