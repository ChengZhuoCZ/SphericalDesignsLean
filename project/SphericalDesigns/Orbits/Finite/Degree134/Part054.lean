import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows162 : Fast.Chunk cfg 162 1 :=
  Fast.Band.valid (r:=1) (k:=28) (s:=1) (by decide +kernel)
theorem rows163 : Fast.Chunk cfg 163 1 :=
  Fast.Band.valid (r:=1) (k:=29) (s:=1) (by decide +kernel)
theorem rows164 : Fast.Chunk cfg 164 1 :=
  Fast.Band.valid (r:=1) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
