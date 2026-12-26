import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows894 : Fast.Chunk cfg 894 1 :=
  Fast.Band.valid (r:=9) (k:=40) (s:=1) (by decide +kernel)
theorem rows895 : Fast.Chunk cfg 895 1 :=
  Fast.Band.valid (r:=9) (k:=41) (s:=1) (by decide +kernel)
theorem rows896 : Fast.Chunk cfg 896 1 :=
  Fast.Band.valid (r:=9) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
