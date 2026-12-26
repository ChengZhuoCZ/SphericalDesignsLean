import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows855 : Fast.Chunk cfg 855 1 :=
  Fast.Band.valid (r:=6) (k:=94) (s:=1) (by decide +kernel)
theorem rows856 : Fast.Chunk cfg 856 1 :=
  Fast.Band.valid (r:=6) (k:=95) (s:=1) (by decide +kernel)
theorem rows857 : Fast.Chunk cfg 857 1 :=
  Fast.Band.valid (r:=6) (k:=96) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
