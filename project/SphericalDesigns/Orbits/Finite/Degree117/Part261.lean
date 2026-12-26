import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows783 : Fast.Chunk cfg 783 1 :=
  Fast.Band.valid (r:=19) (k:=10) (s:=2) (by decide +kernel)
theorem rows784 : Fast.Chunk cfg 784 1 :=
  Fast.Band.valid (r:=19) (k:=12) (s:=2) (by decide +kernel)
theorem rows785 : Fast.Chunk cfg 785 1 :=
  Fast.Band.valid (r:=19) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
