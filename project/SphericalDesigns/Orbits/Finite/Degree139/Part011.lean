import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows66 : Fast.Chunk cfg 66 2 :=
  Fast.Band.valid (r:=0) (k:=134) (s:=2) (by decide +kernel)
theorem rows68 : Fast.Chunk cfg 68 1 :=
  Fast.Band.valid (r:=0) (k:=138) (s:=2) (by decide +kernel)
theorem rows69 : Fast.Chunk cfg 69 2 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
