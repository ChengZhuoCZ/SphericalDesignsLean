import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1035 : Fast.Chunk cfg 1035 1 :=
  Fast.Band.valid (r:=19) (k:=58) (s:=2) (by decide +kernel)
theorem rows1036 : Fast.Chunk cfg 1036 1 :=
  Fast.Band.valid (r:=19) (k:=60) (s:=2) (by decide +kernel)
theorem rows1037 : Fast.Chunk cfg 1037 1 :=
  Fast.Band.valid (r:=19) (k:=62) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
