import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows126 : Fast.Chunk cfg 126 1 :=
  Fast.Band.valid (r:=2) (k:=22) (s:=2) (by decide +kernel)
theorem rows127 : Fast.Chunk cfg 127 1 :=
  Fast.Band.valid (r:=2) (k:=24) (s:=2) (by decide +kernel)
theorem rows128 : Fast.Chunk cfg 128 1 :=
  Fast.Band.valid (r:=2) (k:=26) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
