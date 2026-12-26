import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows162 : Fast.Chunk cfg 162 1 :=
  Fast.Band.valid (r:=1) (k:=16) (s:=1) (by decide +kernel)
theorem rows163 : Fast.Chunk cfg 163 1 :=
  Fast.Band.valid (r:=1) (k:=17) (s:=1) (by decide +kernel)
theorem rows164 : Fast.Chunk cfg 164 1 :=
  Fast.Band.valid (r:=1) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
