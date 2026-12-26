import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows61 : Fast.Chunk cfg 61 3 :=
  Fast.Band.valid (r:=1) (k:=30) (s:=2) (by decide +kernel)
theorem rows64 : Fast.Chunk cfg 64 3 :=
  Fast.Band.valid (r:=1) (k:=36) (s:=2) (by decide +kernel)
theorem rows67 : Fast.Chunk cfg 67 3 :=
  Fast.Band.valid (r:=1) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
