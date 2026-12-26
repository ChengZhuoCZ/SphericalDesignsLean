import SphericalDesigns.WindMasks.Formula
namespace SphericalDesigns.Mask.Coefficients
open Formula
def squareTree(a b:Formula):Formula:=.plus (.prod a a) (.prod b b)
def UTree:Formula:=.shift (squareTree (.lit mone) (.lit mtwo))
def WTree:Formula:=.shift (squareTree (.times 29 (.lit mone.tail)) (.times 118 (.lit mtwo.tail)))
def ZTree:Formula:=.shift (.shift (.shift (squareTree (.lit (slope mone)) (.lit (slope mtwo)))))
def BTree:Formula:=.prod (.lit mbase) (.lit mbase)
def eb:Formula:=.plus (.lit (con 105)) (.times (-100) BTree)
def ez:Formula:=.plus (.lit (con (4*310^2))) (.times (-10000) ZTree)
def eum:Formula:=.plus (.times 1000 (.plus UTree BTree)) (.lit (con (-985)))
def eur:Formula:=.plus (.times 1000 UTree) (.lit (con (-985)))
def ewm:Formula:=.plus (.times 1000 (.plus WTree (.times 10000 BTree))) (.lit (con (-985*10000)))
def ewr:Formula:=.plus (.times 1000 WTree) (.lit (con (-985*10000)))
def eneg:Formula:=.plus (.lit (con (10000*310^2))) (.times (10^8) (.mirror (.plus (.times (10000*310^2) UTree) (.plus (.times (310^2) WTree) (.times 10000 ZTree)))))
end SphericalDesigns.Mask.Coefficients
