import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows618 : Fast.Chunk cfg 618 2 :=
  Fast.Band.valid (r:=22) (k:=6) (s:=2) (by decide +kernel)
theorem rows620 : Fast.Chunk cfg 620 3 :=
  Fast.Band.valid (r:=23) (k:=0) (s:=2) (by decide +kernel)
theorem rows623 : Fast.Chunk cfg 623 1 :=
  Fast.Band.valid (r:=24) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
