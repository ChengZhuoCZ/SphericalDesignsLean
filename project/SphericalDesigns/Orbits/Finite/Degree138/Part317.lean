import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows951 : Fast.Chunk cfg 951 1 :=
  Fast.Band.valid (r:=10) (k:=12) (s:=1) (by decide +kernel)
theorem rows952 : Fast.Chunk cfg 952 1 :=
  Fast.Band.valid (r:=10) (k:=13) (s:=1) (by decide +kernel)
theorem rows953 : Fast.Chunk cfg 953 1 :=
  Fast.Band.valid (r:=10) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
