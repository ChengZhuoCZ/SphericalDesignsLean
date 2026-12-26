import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows855 : Fast.Chunk cfg 855 1 :=
  Fast.Band.valid (r:=15) (k:=2) (s:=2) (by decide +kernel)
theorem rows856 : Fast.Chunk cfg 856 1 :=
  Fast.Band.valid (r:=15) (k:=4) (s:=2) (by decide +kernel)
theorem rows857 : Fast.Chunk cfg 857 1 :=
  Fast.Band.valid (r:=15) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
