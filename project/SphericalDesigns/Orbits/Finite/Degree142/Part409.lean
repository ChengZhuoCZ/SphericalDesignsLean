import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1227 : Fast.Chunk cfg 1227 1 :=
  Fast.Band.valid (r:=12) (k:=40) (s:=1) (by decide +kernel)
theorem rows1228 : Fast.Chunk cfg 1228 1 :=
  Fast.Band.valid (r:=12) (k:=41) (s:=1) (by decide +kernel)
theorem rows1229 : Fast.Chunk cfg 1229 1 :=
  Fast.Band.valid (r:=12) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
