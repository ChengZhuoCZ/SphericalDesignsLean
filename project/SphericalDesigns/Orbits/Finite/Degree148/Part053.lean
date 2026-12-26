import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows159 : Fast.Chunk cfg 159 1 :=
  Fast.Band.valid (r:=1) (k:=11) (s:=1) (by decide +kernel)
theorem rows160 : Fast.Chunk cfg 160 1 :=
  Fast.Band.valid (r:=1) (k:=12) (s:=1) (by decide +kernel)
theorem rows161 : Fast.Chunk cfg 161 1 :=
  Fast.Band.valid (r:=1) (k:=13) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
