import SphericalDesigns.Triangle.Checks.G00
import SphericalDesigns.Triangle.Checks.G01
import SphericalDesigns.Triangle.Checks.G02
import SphericalDesigns.Triangle.Checks.G03
import SphericalDesigns.Triangle.Checks.G04
import SphericalDesigns.Triangle.Checks.G05
import SphericalDesigns.Triangle.Checks.G06
import SphericalDesigns.Triangle.Checks.G07
import SphericalDesigns.Triangle.Checks.G08
import SphericalDesigns.Triangle.Checks.G09
import SphericalDesigns.Triangle.Checks.G10
import SphericalDesigns.Triangle.Checks.G11
import SphericalDesigns.Triangle.Checks.G12
import SphericalDesigns.Triangle.Checks.G13
import SphericalDesigns.Triangle.Checks.G14
import SphericalDesigns.Triangle.Checks.G15
import SphericalDesigns.Triangle.Checks.G16
import SphericalDesigns.Triangle.Checks.G17
import SphericalDesigns.Triangle.Checks.G18
import SphericalDesigns.Triangle.Checks.G19
import SphericalDesigns.Triangle.Checks.G20
import SphericalDesigns.Triangle.Checks.G21
import SphericalDesigns.Triangle.Checks.G22
import SphericalDesigns.Triangle.Checks.G23
import SphericalDesigns.Triangle.Checks.G24
import SphericalDesigns.Triangle.Checks.G25
import SphericalDesigns.Triangle.Checks.G26
import SphericalDesigns.Triangle.Checks.G27
import SphericalDesigns.Triangle.Checks.G28
import SphericalDesigns.Triangle.Checks.G29
import SphericalDesigns.Triangle.Checks.G30
import SphericalDesigns.Triangle.Checks.G31
import SphericalDesigns.Triangle.Checks.G32
import SphericalDesigns.Triangle.Checks.G33
import SphericalDesigns.Triangle.Checks.G34
import SphericalDesigns.Triangle.Checks.G35
import SphericalDesigns.Triangle.Checks.G36
import SphericalDesigns.Triangle.Checks.G37
import SphericalDesigns.Triangle.Checks.G38
import SphericalDesigns.Triangle.Checks.G39
import SphericalDesigns.Triangle.Checks.G40
import SphericalDesigns.Triangle.Checks.G41
import SphericalDesigns.Triangle.Checks.G42
import SphericalDesigns.Triangle.Checks.G43
import SphericalDesigns.Triangle.Checks.G44
import SphericalDesigns.Triangle.Checks.G45
import SphericalDesigns.Triangle.Checks.G46
import SphericalDesigns.Triangle.Checks.G47

namespace SphericalDesigns.Construction.Triangle
set_option maxHeartbeats 12000000
set_option maxRecDepth 65536

theorem all_orders : Interval 0 309 :=
  (Interval.trans (Interval.trans (Interval.trans (Interval.trans (Interval.trans G00.interval (Interval.trans G01.interval G02.interval)) (Interval.trans G03.interval (Interval.trans G04.interval G05.interval))) (Interval.trans (Interval.trans G06.interval (Interval.trans G07.interval G08.interval)) (Interval.trans G09.interval (Interval.trans G10.interval G11.interval)))) (Interval.trans (Interval.trans (Interval.trans G12.interval (Interval.trans G13.interval G14.interval)) (Interval.trans G15.interval (Interval.trans G16.interval G17.interval))) (Interval.trans (Interval.trans G18.interval (Interval.trans G19.interval G20.interval)) (Interval.trans G21.interval (Interval.trans G22.interval G23.interval))))) (Interval.trans (Interval.trans (Interval.trans (Interval.trans G24.interval (Interval.trans G25.interval G26.interval)) (Interval.trans G27.interval (Interval.trans G28.interval G29.interval))) (Interval.trans (Interval.trans G30.interval (Interval.trans G31.interval G32.interval)) (Interval.trans G33.interval (Interval.trans G34.interval G35.interval)))) (Interval.trans (Interval.trans (Interval.trans G36.interval (Interval.trans G37.interval G38.interval)) (Interval.trans G39.interval (Interval.trans G40.interval G41.interval))) (Interval.trans (Interval.trans G42.interval (Interval.trans G43.interval G44.interval)) (Interval.trans G45.interval (Interval.trans G46.interval G47.interval))))))

theorem matrices : Arc.Matrices := conclude all_orders

end SphericalDesigns.Construction.Triangle
