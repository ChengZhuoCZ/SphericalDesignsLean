import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows798 : Fast.Chunk cfg 798 1 :=
  Fast.Band.valid (r:=6) (k:=43) (s:=1) (by decide +kernel)
theorem rows799 : Fast.Chunk cfg 799 1 :=
  Fast.Band.valid (r:=6) (k:=44) (s:=1) (by decide +kernel)
theorem rows800 : Fast.Chunk cfg 800 1 :=
  Fast.Band.valid (r:=6) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
