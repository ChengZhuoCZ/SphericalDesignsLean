import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows39 : Fast.Chunk cfg 39 1 :=
  Fast.Band.valid (r:=0) (k:=40) (s:=1) (by decide +kernel)
theorem rows40 : Fast.Chunk cfg 40 1 :=
  Fast.Band.valid (r:=0) (k:=41) (s:=1) (by decide +kernel)
theorem rows41 : Fast.Chunk cfg 41 1 :=
  Fast.Band.valid (r:=0) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
