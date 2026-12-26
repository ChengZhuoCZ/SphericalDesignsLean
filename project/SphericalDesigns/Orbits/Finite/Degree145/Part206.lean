import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows618 : Fast.Chunk cfg 618 1 :=
  Fast.Band.valid (r:=9) (k:=68) (s:=2) (by decide +kernel)
theorem rows619 : Fast.Chunk cfg 619 1 :=
  Fast.Band.valid (r:=9) (k:=70) (s:=2) (by decide +kernel)
theorem rows620 : Fast.Chunk cfg 620 1 :=
  Fast.Band.valid (r:=9) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
