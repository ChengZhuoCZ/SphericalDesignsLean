import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows404 : Fast.Chunk cfg 404 2 :=
  Fast.Band.valid (r:=7) (k:=40) (s:=2) (by decide +kernel)
theorem rows406 : Fast.Chunk cfg 406 2 :=
  Fast.Band.valid (r:=7) (k:=44) (s:=2) (by decide +kernel)
theorem rows408 : Fast.Chunk cfg 408 2 :=
  Fast.Band.valid (r:=7) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
