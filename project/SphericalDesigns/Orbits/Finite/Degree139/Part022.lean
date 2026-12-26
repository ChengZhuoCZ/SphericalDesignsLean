import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows131 : Fast.Chunk cfg 131 2 :=
  Fast.Band.valid (r:=1) (k:=124) (s:=2) (by decide +kernel)
theorem rows133 : Fast.Chunk cfg 133 1 :=
  Fast.Band.valid (r:=1) (k:=128) (s:=2) (by decide +kernel)
theorem rows134 : Fast.Chunk cfg 134 2 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
