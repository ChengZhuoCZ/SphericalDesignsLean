import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows162 : Fast.Chunk cfg 162 2 :=
  Fast.Band.valid (r:=1) (k:=44) (s:=1) (by decide +kernel)
theorem rows164 : Fast.Chunk cfg 164 2 :=
  Fast.Band.valid (r:=1) (k:=46) (s:=1) (by decide +kernel)
theorem rows166 : Fast.Chunk cfg 166 2 :=
  Fast.Band.valid (r:=1) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
