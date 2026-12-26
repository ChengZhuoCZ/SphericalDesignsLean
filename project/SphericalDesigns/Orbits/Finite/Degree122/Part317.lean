import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows951 : Fast.Chunk cfg 951 1 :=
  Fast.Band.valid (r:=12) (k:=4) (s:=1) (by decide +kernel)
theorem rows952 : Fast.Chunk cfg 952 1 :=
  Fast.Band.valid (r:=12) (k:=5) (s:=1) (by decide +kernel)
theorem rows953 : Fast.Chunk cfg 953 1 :=
  Fast.Band.valid (r:=12) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
