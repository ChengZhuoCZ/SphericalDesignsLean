import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows90 : Fast.Chunk cfg 90 2 :=
  Fast.Band.valid (r:=0) (k:=91) (s:=1) (by decide +kernel)
theorem rows92 : Fast.Chunk cfg 92 2 :=
  Fast.Band.valid (r:=0) (k:=93) (s:=1) (by decide +kernel)
theorem rows94 : Fast.Chunk cfg 94 2 :=
  Fast.Band.valid (r:=0) (k:=95) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
