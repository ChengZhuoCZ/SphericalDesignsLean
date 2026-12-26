import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows438 : Fast.Chunk cfg 438 1 :=
  Fast.Band.valid (r:=3) (k:=46) (s:=1) (by decide +kernel)
theorem rows439 : Fast.Chunk cfg 439 1 :=
  Fast.Band.valid (r:=3) (k:=47) (s:=1) (by decide +kernel)
theorem rows440 : Fast.Chunk cfg 440 1 :=
  Fast.Band.valid (r:=3) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
