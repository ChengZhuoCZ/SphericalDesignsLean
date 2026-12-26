import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows618 : Fast.Chunk cfg 618 1 :=
  Fast.Band.valid (r:=6) (k:=1) (s:=1) (by decide +kernel)
theorem rows619 : Fast.Chunk cfg 619 1 :=
  Fast.Band.valid (r:=6) (k:=2) (s:=1) (by decide +kernel)
theorem rows620 : Fast.Chunk cfg 620 1 :=
  Fast.Band.valid (r:=6) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
