import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows176 : Fast.Chunk cfg 176 5 :=
  Fast.Band.valid (r:=4) (k:=50) (s:=2) (by decide +kernel)
theorem rows181 : Fast.Chunk cfg 181 3 :=
  Fast.Band.valid (r:=4) (k:=60) (s:=2) (by decide +kernel)
theorem rows184 : Fast.Chunk cfg 184 5 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
