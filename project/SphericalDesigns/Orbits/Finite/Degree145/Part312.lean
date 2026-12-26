import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows936 : Fast.Chunk cfg 936 1 :=
  Fast.Band.valid (r:=16) (k:=18) (s:=2) (by decide +kernel)
theorem rows937 : Fast.Chunk cfg 937 1 :=
  Fast.Band.valid (r:=16) (k:=20) (s:=2) (by decide +kernel)
theorem rows938 : Fast.Chunk cfg 938 1 :=
  Fast.Band.valid (r:=16) (k:=22) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
