import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows918 : Fast.Chunk cfg 918 1 :=
  Fast.Band.valid (r:=8) (k:=47) (s:=1) (by decide +kernel)
theorem rows919 : Fast.Chunk cfg 919 1 :=
  Fast.Band.valid (r:=8) (k:=48) (s:=1) (by decide +kernel)
theorem rows920 : Fast.Chunk cfg 920 1 :=
  Fast.Band.valid (r:=8) (k:=49) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
