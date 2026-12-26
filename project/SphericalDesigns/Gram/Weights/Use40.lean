import SphericalDesigns.Gram.Index
import SphericalDesigns.Enclosure.Literal

namespace SphericalDesigns.Construction.Gram.Use40
set_option maxHeartbeats 0
set_option maxRecDepth 131072
noncomputable section

noncomputable def selection : Selection := ⟨3,191,206,wideNat% "AAAHewd6B3kHeAd3B3YHdQd0B3MHcgdxB3AHbwduB20HbAdrB2oHaQdoB2cHZgdlB2QHYwdiB2EHYAdfB14HXQdcB1sHWgdZB1gHVwdWB1UHVAdTB1IHUQdQB08HTgdNB0wHSwdKB0kHSAdHB0YHRQdEB0MHQgdBB0AHPwc+Bz0HPAc7BzoHOQc4BzcHNgc1BzQHMwcyBzEHMAcvBy4HLQcsBysHKgcpBygHJwcmByUHJAcjByIHIQcgBx8HHgcdBxwHGwcaBxkHGAcXBxYHFQcUBxMHEgcRBxAHDwcOBw0HDAcLBwoHCQcIBwcHBgcFBwQHAwcCBwEHAAb/Bv4G/Qb8BvsG+gb5BvgG9wb2BvUG9AbzBvIG8QbwBu8G7gbtBuwG6wbqBukG6AbnBuYG5QbkBuMG4gbhBuAG3wbeBt0G3AbbBtoG2QbYBtcG1gbVBtQG0wbSBtEG0AbPBs4GzQbMBssGygbJBsgGxwbGBsUGxAbDBsIGwQbABr8Gvga9BrwGuwa6BrkGuAa3BrYGtQa0BrMGsgaxBrAGrwauBq0GrAarBqoGqQaoBqcGpgalBqQGowaiBqEGoAafBp4GnQacBpsGmgaZBpgGlwaWBpUGlAaTBpIGkQaQBo8GjgaNBowGiwaKBokGiAaHBoYGhQaEBoMGggaBBoAGfwZ+Bn0GfAZ7BnoGeQZ4BncGdgZ1BnQGcwZyBnEGcAZvBm4GbQZsBmsGagZpBmgGZwZmBmUGZAZjBmIGYQZgBl8GXgZdBlwGWwZaBlkGWAZXBlYGVQZUBlMGUgZRBlAGTwZOBk0GTAZLBkoGSQZIBkcGRgZFBkQGQwZCBkEGQAY/Bj4GPQY8BjsGOgY5BjgGNwY2BjUGNAYzBjIGMQYwBi8GLgYtBiwGKwYqBikGKAYnBiYGJQYkBiMGIgYhBiAGHwYeBh0GHAYbBhoGGQYYBhcGFgYVBhQGEwYSBhEGEAYPBg4GDQYMBgsGCgYJBggGBwYGBgUGBAYDBgIGAQYABf8F/gX9BfwF+wX6BfkF+AX3BfYF9QX0BfMF8gXxBfAF7wXuBdMF0gXRBdAFvwW+Bb0FvAW7BboFuQW4BbcFtgW1BbQFswWyBbEFsAWvBa4FrQWsBasFqgWpBagFpwWmBYcFhgWFBYQFgwWCBYEFgAVxBXAFbwVuBW0FbAVrBWoFWQVYBVcFVgVVBVQFUwVSBT8FPgU9BTwFOwU6BTkFOAU3BTYFNQU0BTMFMgUxBTAFLwUuBS0FLAUrBSoFDwUOBQ0FDAULBQoFCQUIBQcFBgUFBQQFAwUCBQEFAAThBOAE3wTeBN0E3ATbBNoE2QTYBNcE1gTVBNQEwwTCBMEEwAS/BL4EvQS8BLsEugS5BLgEtwS2BLUEtASfBJ4EnQScBJsEmgXtBewEiQSIBIcEhgSFBIQEgwSCBIEEgAR/BH4EfQR8BHsEegR5BHgF6wXqBekF6AXnBeYFzQXMBZ8FngWdBZwFmwWaBX0FfAVlBWQFTQVMBSMFIgUhBSAF5QXkBeMF4gWZBZgF4QXgBWMFYgVLBUoF3wXeBZUFlAV7BXoEzQTMBd0F3AXLBcoFkQWQBckFyAXbBdoF2QXYBY0FjAXXBdYF1QXU"⟩

theorem row0 : selection.run directory entries 0 16 := by decide +kernel
theorem row16 : selection.run directory entries 16 16 := by decide +kernel
theorem row32 : selection.run directory entries 32 16 := by decide +kernel
theorem row48 : selection.run directory entries 48 16 := by decide +kernel
theorem row64 : selection.run directory entries 64 16 := by decide +kernel
theorem row80 : selection.run directory entries 80 16 := by decide +kernel
theorem row96 : selection.run directory entries 96 16 := by decide +kernel
theorem row112 : selection.run directory entries 112 16 := by decide +kernel
theorem row128 : selection.run directory entries 128 16 := by decide +kernel
theorem row144 : selection.run directory entries 144 16 := by decide +kernel
theorem row160 : selection.run directory entries 160 16 := by decide +kernel
theorem row176 : selection.run directory entries 176 16 := by decide +kernel
theorem row192 : selection.run directory entries 192 16 := by decide +kernel
theorem row208 : selection.run directory entries 208 16 := by decide +kernel
theorem row224 : selection.run directory entries 224 16 := by decide +kernel
theorem row240 : selection.run directory entries 240 16 := by decide +kernel
theorem row256 : selection.run directory entries 256 16 := by decide +kernel
theorem row272 : selection.run directory entries 272 16 := by decide +kernel
theorem row288 : selection.run directory entries 288 16 := by decide +kernel

theorem valid : WeightsFit (selection.weights directory) (selection.spec directory) :=
  Selection.fit directory_ok (Selection.append (Selection.append (Selection.append (Selection.append row0 row16) (Selection.append row32 row48)) (Selection.append (Selection.append row64 row80) (Selection.append row96 (Selection.append row112 row128)))) (Selection.append (Selection.append (Selection.append row144 row160) (Selection.append row176 (Selection.append row192 row208))) (Selection.append (Selection.append row224 row240) (Selection.append row256 (Selection.append row272 row288)))))
end
end SphericalDesigns.Construction.Gram.Use40
