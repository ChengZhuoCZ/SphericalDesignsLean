import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1017 : Fast.Chunk cfg 1017 1 :=
  Fast.Band.valid (r:=19) (k:=22) (s:=2) (by decide +kernel)
theorem rows1018 : Fast.Chunk cfg 1018 1 :=
  Fast.Band.valid (r:=19) (k:=24) (s:=2) (by decide +kernel)
theorem rows1019 : Fast.Chunk cfg 1019 1 :=
  Fast.Band.valid (r:=19) (k:=26) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
