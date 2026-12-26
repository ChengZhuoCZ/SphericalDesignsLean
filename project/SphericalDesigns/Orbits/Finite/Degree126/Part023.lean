import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows69 : Fast.Chunk cfg 69 1 :=
  Fast.Band.valid (r:=0) (k:=70) (s:=1) (by decide +kernel)
theorem rows70 : Fast.Chunk cfg 70 1 :=
  Fast.Band.valid (r:=0) (k:=71) (s:=1) (by decide +kernel)
theorem rows71 : Fast.Chunk cfg 71 1 :=
  Fast.Band.valid (r:=0) (k:=72) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
