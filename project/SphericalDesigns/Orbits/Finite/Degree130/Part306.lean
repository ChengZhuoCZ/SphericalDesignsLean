import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows918 : Fast.Chunk cfg 918 1 :=
  Fast.Band.valid (r:=12) (k:=7) (s:=1) (by decide +kernel)
theorem rows919 : Fast.Chunk cfg 919 1 :=
  Fast.Band.valid (r:=12) (k:=8) (s:=1) (by decide +kernel)
theorem rows920 : Fast.Chunk cfg 920 1 :=
  Fast.Band.valid (r:=12) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
