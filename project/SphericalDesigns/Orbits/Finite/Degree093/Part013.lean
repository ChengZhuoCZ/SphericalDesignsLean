import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows115 : Fast.Chunk cfg 115 3 :=
  Fast.Band.valid (r:=2) (k:=48) (s:=2) (by decide +kernel)
theorem rows118 : Fast.Chunk cfg 118 3 :=
  Fast.Band.valid (r:=2) (k:=54) (s:=2) (by decide +kernel)
theorem rows121 : Fast.Chunk cfg 121 3 :=
  Fast.Band.valid (r:=2) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
