import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1227 : Fast.Chunk cfg 1227 1 :=
  Fast.Band.valid (r:=27) (k:=26) (s:=2) (by decide +kernel)
theorem rows1228 : Fast.Chunk cfg 1228 1 :=
  Fast.Band.valid (r:=27) (k:=28) (s:=2) (by decide +kernel)
theorem rows1229 : Fast.Chunk cfg 1229 1 :=
  Fast.Band.valid (r:=27) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
