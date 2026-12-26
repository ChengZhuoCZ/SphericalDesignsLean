import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows176 : Fast.Chunk cfg 176 4 :=
  Fast.Band.valid (r:=3) (k:=24) (s:=2) (by decide +kernel)
theorem rows180 : Fast.Chunk cfg 180 4 :=
  Fast.Band.valid (r:=3) (k:=32) (s:=2) (by decide +kernel)
theorem rows184 : Fast.Chunk cfg 184 4 :=
  Fast.Band.valid (r:=3) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119
