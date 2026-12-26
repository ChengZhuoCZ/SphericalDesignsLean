import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows855 : Fast.Chunk cfg 855 1 :=
  Fast.Band.valid (r:=11) (k:=9) (s:=1) (by decide +kernel)
theorem rows856 : Fast.Chunk cfg 856 1 :=
  Fast.Band.valid (r:=11) (k:=10) (s:=1) (by decide +kernel)
theorem rows857 : Fast.Chunk cfg 857 1 :=
  Fast.Band.valid (r:=11) (k:=11) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
