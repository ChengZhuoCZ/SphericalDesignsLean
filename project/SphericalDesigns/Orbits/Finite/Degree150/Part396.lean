import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1188 : Fast.Chunk cfg 1188 1 :=
  Fast.Band.valid (r:=13) (k:=6) (s:=1) (by decide +kernel)
theorem rows1189 : Fast.Chunk cfg 1189 1 :=
  Fast.Band.valid (r:=13) (k:=7) (s:=1) (by decide +kernel)
theorem rows1190 : Fast.Chunk cfg 1190 1 :=
  Fast.Band.valid (r:=13) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
