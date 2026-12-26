import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows618 : Fast.Chunk cfg 618 1 :=
  Fast.Band.valid (r:=4) (k:=75) (s:=1) (by decide +kernel)
theorem rows619 : Fast.Chunk cfg 619 1 :=
  Fast.Band.valid (r:=4) (k:=76) (s:=1) (by decide +kernel)
theorem rows620 : Fast.Chunk cfg 620 1 :=
  Fast.Band.valid (r:=4) (k:=77) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
