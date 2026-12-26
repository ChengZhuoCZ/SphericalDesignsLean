import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows12 : Fast.Chunk cfg 12 4 :=
  Fast.Band.valid (r:=0) (k:=26) (s:=2) (by decide +kernel)
theorem rows16 : Fast.Chunk cfg 16 4 :=
  Fast.Band.valid (r:=0) (k:=34) (s:=2) (by decide +kernel)
theorem rows20 : Fast.Chunk cfg 20 4 :=
  Fast.Band.valid (r:=0) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119
