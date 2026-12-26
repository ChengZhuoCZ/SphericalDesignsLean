import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows840 : Fast.Chunk cfg 840 1 :=
  Fast.Band.valid (r:=14) (k:=58) (s:=2) (by decide +kernel)
theorem rows841 : Fast.Chunk cfg 841 1 :=
  Fast.Band.valid (r:=14) (k:=60) (s:=2) (by decide +kernel)
theorem rows842 : Fast.Chunk cfg 842 1 :=
  Fast.Band.valid (r:=14) (k:=62) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
