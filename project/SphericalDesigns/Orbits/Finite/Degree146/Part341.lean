import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1023 : Fast.Chunk cfg 1023 1 :=
  Fast.Band.valid (r:=8) (k:=72) (s:=1) (by decide +kernel)
theorem rows1024 : Fast.Chunk cfg 1024 1 :=
  Fast.Band.valid (r:=8) (k:=73) (s:=1) (by decide +kernel)
theorem rows1025 : Fast.Chunk cfg 1025 1 :=
  Fast.Band.valid (r:=8) (k:=74) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
