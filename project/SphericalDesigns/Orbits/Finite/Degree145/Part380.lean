import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1140 : Fast.Chunk cfg 1140 1 :=
  Fast.Band.valid (r:=21) (k:=56) (s:=2) (by decide +kernel)
theorem rows1141 : Fast.Chunk cfg 1141 1 :=
  Fast.Band.valid (r:=21) (k:=58) (s:=2) (by decide +kernel)
theorem rows1142 : Fast.Chunk cfg 1142 1 :=
  Fast.Band.valid (r:=21) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
