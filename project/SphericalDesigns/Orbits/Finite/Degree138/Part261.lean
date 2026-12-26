import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows783 : Fast.Chunk cfg 783 1 :=
  Fast.Band.valid (r:=7) (k:=21) (s:=1) (by decide +kernel)
theorem rows784 : Fast.Chunk cfg 784 1 :=
  Fast.Band.valid (r:=7) (k:=22) (s:=1) (by decide +kernel)
theorem rows785 : Fast.Chunk cfg 785 1 :=
  Fast.Band.valid (r:=7) (k:=23) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
