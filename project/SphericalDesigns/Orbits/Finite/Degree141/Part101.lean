import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows303 : Fast.Chunk cfg 303 1 :=
  Fast.Band.valid (r:=4) (k:=64) (s:=2) (by decide +kernel)
theorem rows304 : Fast.Chunk cfg 304 1 :=
  Fast.Band.valid (r:=4) (k:=66) (s:=2) (by decide +kernel)
theorem rows305 : Fast.Chunk cfg 305 1 :=
  Fast.Band.valid (r:=4) (k:=68) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
