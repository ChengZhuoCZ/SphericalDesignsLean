import SphericalDesigns.Orbits.Finite.Degree101.Inputs

namespace SphericalDesigns.Orbits.Degree101
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows194 : Fast.Chunk cfg 194 8 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)
theorem rows202 : Fast.Chunk cfg 202 8 :=
  Fast.Band.valid (r:=5) (k:=16) (s:=2) (by decide +kernel)
theorem rows210 : Fast.Chunk cfg 210 5 :=
  Fast.Band.valid (r:=5) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree101
