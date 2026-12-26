import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows741 : Fast.Chunk cfg 741 1 :=
  Fast.Band.valid (r:=12) (k:=44) (s:=2) (by decide +kernel)
theorem rows742 : Fast.Chunk cfg 742 1 :=
  Fast.Band.valid (r:=12) (k:=46) (s:=2) (by decide +kernel)
theorem rows743 : Fast.Chunk cfg 743 1 :=
  Fast.Band.valid (r:=12) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
