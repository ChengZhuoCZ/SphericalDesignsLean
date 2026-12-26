import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows162 : Fast.Chunk cfg 162 1 :=
  Fast.Band.valid (r:=2) (k:=46) (s:=2) (by decide +kernel)
theorem rows163 : Fast.Chunk cfg 163 1 :=
  Fast.Band.valid (r:=2) (k:=48) (s:=2) (by decide +kernel)
theorem rows164 : Fast.Chunk cfg 164 1 :=
  Fast.Band.valid (r:=2) (k:=50) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
