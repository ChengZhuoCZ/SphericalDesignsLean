import SphericalDesigns.Mass954.TieData
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 32768
def low:Array Nat:=#[13,30,48,68,84,100,120,136,154,172,190,208,224,244,260,278,294,314,330,348,366,375,396,413,431,448,465,483,500,517,535,552,569,586,603,621,638,655,672,689,706,723,740,757,774,791,807,824,841,858,875,891,908,924,941,958,974,990,1007,1023,1040,1056,1072,1088,1104,1121,1137,1153,1169,1185,1200,1216,1232,1248,1263,1279,1295,1310,1326,1341,1356,1372,1387,1402,1417,1432,1447,1462,1477,1492,1507,1522,1536,1551,1565,1580,1594,1609,1623,1637,1651,1665,1679,1693,1707,1721,1734,1748,1762,1775,1788,1802,1815,1828,1841,1854,1867,1880,1893,1906,1918,1931,1943,1955,1968,1980]

def lev(j:Nat):Nat:=min 125 (min j (503-j))
def okPop(j:Nat):Prop:=
 prefixes[j]!<prefixes[j+1]! ∧
 (if lev j<21 then pop j=low[lev j]! else True) ∧
 (if lev j=0 then pop j=13 else 2 ∣ pop j) ∧ low[lev j]!≤pop j
def okPref(q:Nat):Prop:=
 (if 1≤q ∧ q≤503 then prefixes[q]!%2=1 else True) ∧
 (if 22≤q ∧ q≤482 ∧ q≠252 then (g q).natAbs+1≤1000000000 else True)
instance(j:Nat):Decidable (okPop j):=by unfold okPop;infer_instance
instance(q:Nat):Decidable (okPref q):=by unfold okPref;infer_instance
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
