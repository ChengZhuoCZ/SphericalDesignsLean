import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1209 : Fast.Chunk cfg 1209 1 :=
  Fast.Band.valid (r:=14) (k:=6) (s:=1) (by decide +kernel)
theorem rows1210 : Fast.Chunk cfg 1210 1 :=
  Fast.Band.valid (r:=14) (k:=7) (s:=1) (by decide +kernel)
theorem rows1211 : Fast.Chunk cfg 1211 1 :=
  Fast.Band.valid (r:=14) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
