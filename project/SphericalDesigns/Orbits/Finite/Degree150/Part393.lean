import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1179 : Fast.Chunk cfg 1179 1 :=
  Fast.Band.valid (r:=12) (k:=28) (s:=1) (by decide +kernel)
theorem rows1180 : Fast.Chunk cfg 1180 1 :=
  Fast.Band.valid (r:=12) (k:=29) (s:=1) (by decide +kernel)
theorem rows1181 : Fast.Chunk cfg 1181 1 :=
  Fast.Band.valid (r:=12) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
