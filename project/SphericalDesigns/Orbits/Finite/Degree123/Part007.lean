import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows61 : Fast.Chunk cfg 61 3 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=2) (by decide +kernel)
theorem rows64 : Fast.Chunk cfg 64 3 :=
  Fast.Band.valid (r:=1) (k:=6) (s:=2) (by decide +kernel)
theorem rows67 : Fast.Chunk cfg 67 3 :=
  Fast.Band.valid (r:=1) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
