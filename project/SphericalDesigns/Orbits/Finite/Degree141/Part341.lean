import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1023 : Fast.Chunk cfg 1023 1 :=
  Fast.Band.valid (r:=19) (k:=34) (s:=2) (by decide +kernel)
theorem rows1024 : Fast.Chunk cfg 1024 1 :=
  Fast.Band.valid (r:=19) (k:=36) (s:=2) (by decide +kernel)
theorem rows1025 : Fast.Chunk cfg 1025 1 :=
  Fast.Band.valid (r:=19) (k:=38) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
