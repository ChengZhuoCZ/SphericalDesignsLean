import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows174 : Fast.Chunk cfg 174 1 :=
  Fast.Band.valid (r:=1) (k:=48) (s:=1) (by decide +kernel)
theorem rows175 : Fast.Chunk cfg 175 1 :=
  Fast.Band.valid (r:=1) (k:=49) (s:=1) (by decide +kernel)
theorem rows176 : Fast.Chunk cfg 176 1 :=
  Fast.Band.valid (r:=1) (k:=50) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
