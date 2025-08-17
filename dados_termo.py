from CoolProp.CoolProp import PropsSI, PhaseSI

import pandas as pd
from numpy.random import randn


#linha 1
subs1 = "nitrogen"
P1 = 200 * 101325 #Pa
T = 273 + 20
R1 =  PropsSI("R","P",P1, "T", T, subs1)# A primeira letra  é dimensão
#que eu quero , as duas proximas, são as dimensões que eu vou informar, e o
#nome da substancia
""" Tcrit = PropsSI("Tcrit", "water")
print (f"A temperatura da agua nessas condições é {T1:.2f} celsius")
print(f"Atemperatura critica da agua  é {Tcrit:.2f} celsius") """

print(f"A constante para o Hidrogenio nessas condiçoẽs {R1:.2f}")
