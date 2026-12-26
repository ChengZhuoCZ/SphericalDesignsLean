import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows690 : Fast.Chunk cfg 690 2 :=
  Fast.Band.valid (r:=7) (k:=54) (s:=1) (by decide +kernel)
theorem rows692 : Fast.Chunk cfg 692 2 :=
  Fast.Band.valid (r:=7) (k:=56) (s:=1) (by decide +kernel)
theorem rows694 : Fast.Chunk cfg 694 1 :=
  Fast.Band.valid (r:=7) (k:=58) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
