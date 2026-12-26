import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows783 : Fast.Chunk cfg 783 1 :=
  Fast.Band.valid (r:=12) (k:=80) (s:=2) (by decide +kernel)
theorem rows784 : Fast.Chunk cfg 784 1 :=
  Fast.Band.valid (r:=12) (k:=82) (s:=2) (by decide +kernel)
theorem rows785 : Fast.Chunk cfg 785 1 :=
  Fast.Band.valid (r:=12) (k:=84) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
