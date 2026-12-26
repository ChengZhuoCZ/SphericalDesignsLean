import SphericalDesigns.Gram.Index
import SphericalDesigns.Enclosure.Literal

namespace SphericalDesigns.Construction.Gram.Use32
set_option maxHeartbeats 0
set_option maxRecDepth 131072
noncomputable section

noncomputable def selection : Selection := ⟨2,101,113,wideNat% "AAADzwPOA80DzAPLA8oDyQPIA8cDxgPFA8QDwwPCA8EDwAO/A74DvQO8A7sDugO5A7gDtwO2A7UDtAOzA7IDsQOwA68DrgOtA6wDqwOqA6kDqAOnA6YDpQOkA6MDogOhA6ADnwOeA50DnAObA5oDmQOYA5cDlgOVA5QDkwOSA5EDkAOPA44DjQOMA4sDigOJA4gDhwOGA4UDhAODA4IDgQOAA38DfgN9A3wDewN6A3kDeAN3A3YDdQN0A3MDcgNxA3ADbwNuA20DbANrA2oDaQNoA2cDZgNlA2QDYwNiA2EDYANfA14DXQNcA1sDWgNZA1gDVwNWA1UDVANTA1IDUQNQA08DTgNNA0wDSwNKA0kDSANHA0YDRQNEA0MDQgNBA0ADPwM+Az0DPAM7AzoDOQM4AzcDNgM1AzQDMwMyAzEDMAMvAy4DLQMsAysDKgMpAygDJwMmAyUDJAMjAyIDIQMgAx8DHgMdAxwDGwMaAxkDGAMXAxYDFQMUAxMDEgMRAxADDwMOAw0DDAMLAwoDCQMIAwcDBgMFAwQDAwMCAwEDAAL/Av4C/QL8AvsC+gL5AvgC9wL2AvUC9ALzAvIC8QLwAu8C7gLtAuwC6wLqAukC6ALnAuYC5QLkAuMC4gLhAuAC3wLeAt0C3ALbAtoC2QLYAtcC1gLVAtQC0wLSAtEC0ALPAs4CzQLMAssCygLJAsgCxwLGAsUCxALDAsICwQLAAr8CvgK9ArwCuwK6ArkCuAK3ArYCtQK0ArMCsgKxArACrwKuAq0CrAKrAqoCqQKoAqcCpgKlAqQCowKiAqECoAKfAp4CnQKcApsCmgKZApgClwKWApUClAKTApICkQKQAo8CjgKNAowCiwKKAokCiAKHAoYChQKEAoMCggKBAoACfwJ+An0CfAJ7AnoCeQJ4AncCdgJ1AnQCcwJyAnECcAJvAm4CbQJsAmsCagJpAmgCZwJmAmUCZAJjAmICYQJgAl8CXgThBOAE3wTeBN0E3ATbBNoE2QTYBNcE1gTVBNQEwwTCBMEEwAS/BL4EvQS8BLsEugS5BLgEtwS2BLUEtASfBJ4EnQScBJsEmgSZBJgEiQSIBIcEhgSFBIQEgwSCBIEEgAR/BH4EfQR8BHsEegR5BHgEdwR2BHUEdARzBHIEcQRwBG8EbgRtBGwEawRqBGkEaARnBGYEZQRkBGMEYgTTBNIEDQQMBAsECgP9A/wE0QTQBM8EzgSvBK4ErQSsBJUElARXBFYEzQTMBKsEqgSTBJIEywTKBKkEqATJBMgEpwSmBKUEpATHBMYExQTE"⟩

theorem row0 : selection.run directory entries 0 32 := by decide +kernel
theorem row32 : selection.run directory entries 32 32 := by decide +kernel
theorem row64 : selection.run directory entries 64 32 := by decide +kernel
theorem row96 : selection.run directory entries 96 32 := by decide +kernel
theorem row128 : selection.run directory entries 128 32 := by decide +kernel
theorem row160 : selection.run directory entries 160 32 := by decide +kernel
theorem row192 : selection.run directory entries 192 32 := by decide +kernel
theorem row224 : selection.run directory entries 224 20 := by decide +kernel

theorem valid : WeightsFit (selection.weights directory) (selection.spec directory) :=
  Selection.fit directory_ok (Selection.append (Selection.append (Selection.append row0 row32) (Selection.append row64 row96)) (Selection.append (Selection.append row128 row160) (Selection.append row192 row224)))
end
end SphericalDesigns.Construction.Gram.Use32
