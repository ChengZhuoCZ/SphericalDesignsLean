import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows918 : Fast.Chunk cfg 918 1 :=
  Fast.Band.valid (r:=10) (k:=29) (s:=1) (by decide +kernel)
theorem rows919 : Fast.Chunk cfg 919 1 :=
  Fast.Band.valid (r:=10) (k:=30) (s:=1) (by decide +kernel)
theorem rows920 : Fast.Chunk cfg 920 1 :=
  Fast.Band.valid (r:=10) (k:=31) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
