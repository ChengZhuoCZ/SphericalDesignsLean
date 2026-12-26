import SphericalDesigns.Gram.Samples
import SphericalDesigns.Gram.Support

namespace SphericalDesigns.Construction.Gram
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 65536
def supportBounds : Array ℕ := #[63,79,93,105,115,126,135,145,154,163,171,180,188,196,204,212,220,228,236,244,251,259,267,274,281,289,296,304,311,318,326,333,340,347,354,361,368,376,383,390,397,404,411,418,425,432,438,445,452,459,466,473,480,487,493,500,507,514,521,527,534,541,548,554,561,568,575,581,588,595,602,608,615,622,629,635,642,649,656,662,669,676,682,689,696,702,709,716,722,729,736,742,749,756,762,769,775,782,789,795,802,808,815,822,828,835,841,848,854,861,868,874,881,887,894,900,907,913,920,926,933,939,946,953,959,966,972,979,985,992,998,1005,1011,1017,1024,1030,1037,1043,1050,1056,1063,1069,1076,1082,1089,1095,1102,1108,1114,1121,1127,1134,1140,1147,1153,1160,1166,1172,1179,1185,1192,1198,1205,1211,1217,1224,1230,1237,1243,1249,1256,1262,1269,1275,1281,1288,1294,1301,1307,1313,1320,1326,1333,1339,1345,1352,1358,1364,1371,1377,1384,1390,1396,1403,1409,1415,1422,1428,1434,1441,1447,1454,1460,1466,1473,1479,1485,1492,1498,1504,1511,1517,1523,1530,1536,1542,1549,1555,1561,1568,1574,1580,1587,1593,1599,1606,1612,1618,1625,1631,1637,1644,1650,1656,1663,1669,1675,1681,1688,1694,1700,1707,1713,1719,1726,1732,1738,1745,1751,1757,1763,1770,1776,1782,1789,1795,1801,1808,1814,1820,1826,1833,1839,1845,1852,1858,1864,1870,1877,1883,1889,1896,1902,1908,1914,1921,1927,1933,1939,1946,1952,1958,1965,1971,1977,1983,1990,1996,2002,2008,2015,2021,2027,2034,2040,2046,2052,2059,2065,2071,2077,2084,2090,2096]
def extent (d : ℕ) : ℕ := (supportBounds[d]?).getD 0

theorem support00 : ∀ j : Fin 8, supportAt (bank (0+j.val))
    (extent (0+j.val)) := by decide +kernel

theorem support01 : ∀ j : Fin 8, supportAt (bank (8+j.val))
    (extent (8+j.val)) := by decide +kernel

theorem support02 : ∀ j : Fin 8, supportAt (bank (16+j.val))
    (extent (16+j.val)) := by decide +kernel

theorem support03 : ∀ j : Fin 8, supportAt (bank (24+j.val))
    (extent (24+j.val)) := by decide +kernel

theorem support04 : ∀ j : Fin 8, supportAt (bank (32+j.val))
    (extent (32+j.val)) := by decide +kernel

theorem support05 : ∀ j : Fin 8, supportAt (bank (40+j.val))
    (extent (40+j.val)) := by decide +kernel

theorem support06 : ∀ j : Fin 8, supportAt (bank (48+j.val))
    (extent (48+j.val)) := by decide +kernel

theorem support07 : ∀ j : Fin 8, supportAt (bank (56+j.val))
    (extent (56+j.val)) := by decide +kernel

theorem support08 : ∀ j : Fin 8, supportAt (bank (64+j.val))
    (extent (64+j.val)) := by decide +kernel

theorem support09 : ∀ j : Fin 8, supportAt (bank (72+j.val))
    (extent (72+j.val)) := by decide +kernel

theorem support10 : ∀ j : Fin 8, supportAt (bank (80+j.val))
    (extent (80+j.val)) := by decide +kernel

theorem support11 : ∀ j : Fin 8, supportAt (bank (88+j.val))
    (extent (88+j.val)) := by decide +kernel

theorem support12 : ∀ j : Fin 8, supportAt (bank (96+j.val))
    (extent (96+j.val)) := by decide +kernel

theorem support13 : ∀ j : Fin 8, supportAt (bank (104+j.val))
    (extent (104+j.val)) := by decide +kernel

theorem support14 : ∀ j : Fin 8, supportAt (bank (112+j.val))
    (extent (112+j.val)) := by decide +kernel

theorem support15 : ∀ j : Fin 8, supportAt (bank (120+j.val))
    (extent (120+j.val)) := by decide +kernel

theorem support16 : ∀ j : Fin 8, supportAt (bank (128+j.val))
    (extent (128+j.val)) := by decide +kernel

theorem support17 : ∀ j : Fin 8, supportAt (bank (136+j.val))
    (extent (136+j.val)) := by decide +kernel

theorem support18 : ∀ j : Fin 8, supportAt (bank (144+j.val))
    (extent (144+j.val)) := by decide +kernel

theorem support19 : ∀ j : Fin 8, supportAt (bank (152+j.val))
    (extent (152+j.val)) := by decide +kernel

theorem support20 : ∀ j : Fin 8, supportAt (bank (160+j.val))
    (extent (160+j.val)) := by decide +kernel

theorem support21 : ∀ j : Fin 8, supportAt (bank (168+j.val))
    (extent (168+j.val)) := by decide +kernel

theorem support22 : ∀ j : Fin 8, supportAt (bank (176+j.val))
    (extent (176+j.val)) := by decide +kernel

theorem support23 : ∀ j : Fin 8, supportAt (bank (184+j.val))
    (extent (184+j.val)) := by decide +kernel

theorem support24 : ∀ j : Fin 8, supportAt (bank (192+j.val))
    (extent (192+j.val)) := by decide +kernel

theorem support25 : ∀ j : Fin 8, supportAt (bank (200+j.val))
    (extent (200+j.val)) := by decide +kernel

theorem support26 : ∀ j : Fin 8, supportAt (bank (208+j.val))
    (extent (208+j.val)) := by decide +kernel

theorem support27 : ∀ j : Fin 8, supportAt (bank (216+j.val))
    (extent (216+j.val)) := by decide +kernel

theorem support28 : ∀ j : Fin 8, supportAt (bank (224+j.val))
    (extent (224+j.val)) := by decide +kernel

theorem support29 : ∀ j : Fin 8, supportAt (bank (232+j.val))
    (extent (232+j.val)) := by decide +kernel

theorem support30 : ∀ j : Fin 8, supportAt (bank (240+j.val))
    (extent (240+j.val)) := by decide +kernel

theorem support31 : ∀ j : Fin 8, supportAt (bank (248+j.val))
    (extent (248+j.val)) := by decide +kernel

theorem support32 : ∀ j : Fin 8, supportAt (bank (256+j.val))
    (extent (256+j.val)) := by decide +kernel

theorem support33 : ∀ j : Fin 8, supportAt (bank (264+j.val))
    (extent (264+j.val)) := by decide +kernel

theorem support34 : ∀ j : Fin 8, supportAt (bank (272+j.val))
    (extent (272+j.val)) := by decide +kernel

theorem support35 : ∀ j : Fin 8, supportAt (bank (280+j.val))
    (extent (280+j.val)) := by decide +kernel

theorem support36 : ∀ j : Fin 8, supportAt (bank (288+j.val))
    (extent (288+j.val)) := by decide +kernel

theorem support37 : ∀ j : Fin 8, supportAt (bank (296+j.val))
    (extent (296+j.val)) := by decide +kernel

lemma support_blocks (k : Fin 38) (j : Fin 8) : supportAt (bank (8*k.val+j.val))
    (extent (8*k.val+j.val)) := by
  fin_cases k
  · exact support00 j
  · exact support01 j
  · exact support02 j
  · exact support03 j
  · exact support04 j
  · exact support05 j
  · exact support06 j
  · exact support07 j
  · exact support08 j
  · exact support09 j
  · exact support10 j
  · exact support11 j
  · exact support12 j
  · exact support13 j
  · exact support14 j
  · exact support15 j
  · exact support16 j
  · exact support17 j
  · exact support18 j
  · exact support19 j
  · exact support20 j
  · exact support21 j
  · exact support22 j
  · exact support23 j
  · exact support24 j
  · exact support25 j
  · exact support26 j
  · exact support27 j
  · exact support28 j
  · exact support29 j
  · exact support30 j
  · exact support31 j
  · exact support32 j
  · exact support33 j
  · exact support34 j
  · exact support35 j
  · exact support36 j
  · exact support37 j

theorem bounded : Supports bank extent := by
  apply supports_of_test
  intro d
  have u := support_blocks ⟨d.val/8,by omega⟩ ⟨d.val%8,by omega⟩
  dsimp only at u
  rwa [Nat.div_add_mod] at u

end
end SphericalDesigns.Construction.Gram
