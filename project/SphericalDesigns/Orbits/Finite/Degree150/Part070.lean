import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows210 : Fast.Chunk cfg 210 1 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=1) (by decide +kernel)
theorem rows211 : Fast.Chunk cfg 211 1 :=
  Fast.Band.valid (r:=1) (k:=61) (s:=1) (by decide +kernel)
theorem rows212 : Fast.Chunk cfg 212 1 :=
  Fast.Band.valid (r:=1) (k:=62) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
