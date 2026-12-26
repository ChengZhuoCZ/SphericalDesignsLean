import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1068 : Fast.Chunk cfg 1068 1 :=
  Fast.Band.valid (r:=9) (k:=34) (s:=1) (by decide +kernel)
theorem rows1069 : Fast.Chunk cfg 1069 1 :=
  Fast.Band.valid (r:=9) (k:=35) (s:=1) (by decide +kernel)
theorem rows1070 : Fast.Chunk cfg 1070 1 :=
  Fast.Band.valid (r:=9) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
