import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1101 : Fast.Chunk cfg 1101 1 :=
  Fast.Band.valid (r:=9) (k:=67) (s:=1) (by decide +kernel)
theorem rows1102 : Fast.Chunk cfg 1102 1 :=
  Fast.Band.valid (r:=9) (k:=68) (s:=1) (by decide +kernel)
theorem rows1103 : Fast.Chunk cfg 1103 1 :=
  Fast.Band.valid (r:=9) (k:=69) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
