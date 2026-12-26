import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows924 : Fast.Chunk cfg 924 1 :=
  Fast.Band.valid (r:=16) (k:=58) (s:=2) (by decide +kernel)
theorem rows925 : Fast.Chunk cfg 925 1 :=
  Fast.Band.valid (r:=16) (k:=60) (s:=2) (by decide +kernel)
theorem rows926 : Fast.Chunk cfg 926 1 :=
  Fast.Band.valid (r:=16) (k:=62) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
