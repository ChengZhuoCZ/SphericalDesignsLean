import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1080 : Fast.Chunk cfg 1080 1 :=
  Fast.Band.valid (r:=9) (k:=46) (s:=1) (by decide +kernel)
theorem rows1081 : Fast.Chunk cfg 1081 1 :=
  Fast.Band.valid (r:=9) (k:=47) (s:=1) (by decide +kernel)
theorem rows1082 : Fast.Chunk cfg 1082 1 :=
  Fast.Band.valid (r:=9) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
