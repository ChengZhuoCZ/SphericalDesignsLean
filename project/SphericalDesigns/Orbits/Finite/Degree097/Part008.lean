import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows72 : Fast.Chunk cfg 72 3 :=
  Fast.Band.valid (r:=1) (k:=48) (s:=2) (by decide +kernel)
theorem rows75 : Fast.Chunk cfg 75 3 :=
  Fast.Band.valid (r:=1) (k:=54) (s:=2) (by decide +kernel)
theorem rows78 : Fast.Chunk cfg 78 3 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
