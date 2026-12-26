import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1005 : Fast.Chunk cfg 1005 1 :=
  Fast.Band.valid (r:=8) (k:=54) (s:=1) (by decide +kernel)
theorem rows1006 : Fast.Chunk cfg 1006 1 :=
  Fast.Band.valid (r:=8) (k:=55) (s:=1) (by decide +kernel)
theorem rows1007 : Fast.Chunk cfg 1007 1 :=
  Fast.Band.valid (r:=8) (k:=56) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
