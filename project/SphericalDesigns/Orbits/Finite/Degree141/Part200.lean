import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows600 : Fast.Chunk cfg 600 1 :=
  Fast.Band.valid (r:=9) (k:=68) (s:=2) (by decide +kernel)
theorem rows601 : Fast.Chunk cfg 601 1 :=
  Fast.Band.valid (r:=9) (k:=70) (s:=2) (by decide +kernel)
theorem rows602 : Fast.Chunk cfg 602 1 :=
  Fast.Band.valid (r:=9) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
