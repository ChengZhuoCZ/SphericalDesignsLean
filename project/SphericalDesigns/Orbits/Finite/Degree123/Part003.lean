import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows27 : Fast.Chunk cfg 27 3 :=
  Fast.Band.valid (r:=0) (k:=56) (s:=2) (by decide +kernel)
theorem rows30 : Fast.Chunk cfg 30 3 :=
  Fast.Band.valid (r:=0) (k:=62) (s:=2) (by decide +kernel)
theorem rows33 : Fast.Chunk cfg 33 3 :=
  Fast.Band.valid (r:=0) (k:=68) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
