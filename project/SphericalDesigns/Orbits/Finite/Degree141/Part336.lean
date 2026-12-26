import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1008 : Fast.Chunk cfg 1008 1 :=
  Fast.Band.valid (r:=19) (k:=4) (s:=2) (by decide +kernel)
theorem rows1009 : Fast.Chunk cfg 1009 1 :=
  Fast.Band.valid (r:=19) (k:=6) (s:=2) (by decide +kernel)
theorem rows1010 : Fast.Chunk cfg 1010 1 :=
  Fast.Band.valid (r:=19) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
