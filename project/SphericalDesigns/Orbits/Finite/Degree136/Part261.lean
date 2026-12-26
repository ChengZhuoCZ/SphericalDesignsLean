import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows783 : Fast.Chunk cfg 783 1 :=
  Fast.Band.valid (r:=6) (k:=82) (s:=1) (by decide +kernel)
theorem rows784 : Fast.Chunk cfg 784 1 :=
  Fast.Band.valid (r:=6) (k:=83) (s:=1) (by decide +kernel)
theorem rows785 : Fast.Chunk cfg 785 1 :=
  Fast.Band.valid (r:=6) (k:=84) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
