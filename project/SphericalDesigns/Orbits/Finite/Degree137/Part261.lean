import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows783 : Fast.Chunk cfg 783 1 :=
  Fast.Band.valid (r:=18) (k:=2) (s:=2) (by decide +kernel)
theorem rows784 : Fast.Chunk cfg 784 1 :=
  Fast.Band.valid (r:=18) (k:=4) (s:=2) (by decide +kernel)
theorem rows785 : Fast.Chunk cfg 785 1 :=
  Fast.Band.valid (r:=18) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
