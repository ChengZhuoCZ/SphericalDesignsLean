import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows3 : Fast.Chunk cfg 3 1 :=
  Fast.Band.valid (r:=0) (k:=4) (s:=1) (by decide +kernel)
theorem rows4 : Fast.Chunk cfg 4 1 :=
  Fast.Band.valid (r:=0) (k:=5) (s:=1) (by decide +kernel)
theorem rows5 : Fast.Chunk cfg 5 1 :=
  Fast.Band.valid (r:=0) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
