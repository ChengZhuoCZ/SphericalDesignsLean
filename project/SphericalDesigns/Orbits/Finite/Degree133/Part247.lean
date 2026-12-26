import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows741 : Fast.Chunk cfg 741 1 :=
  Fast.Band.valid (r:=13) (k:=54) (s:=2) (by decide +kernel)
theorem rows742 : Fast.Chunk cfg 742 1 :=
  Fast.Band.valid (r:=13) (k:=56) (s:=2) (by decide +kernel)
theorem rows743 : Fast.Chunk cfg 743 1 :=
  Fast.Band.valid (r:=13) (k:=58) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
