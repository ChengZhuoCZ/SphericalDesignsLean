import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows918 : Fast.Chunk cfg 918 1 :=
  Fast.Band.valid (r:=15) (k:=68) (s:=2) (by decide +kernel)
theorem rows919 : Fast.Chunk cfg 919 1 :=
  Fast.Band.valid (r:=15) (k:=70) (s:=2) (by decide +kernel)
theorem rows920 : Fast.Chunk cfg 920 1 :=
  Fast.Band.valid (r:=15) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
