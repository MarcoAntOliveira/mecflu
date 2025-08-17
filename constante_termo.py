from CoolProp.CoolProp import PropsSI

subs1 = "Nitrogen"
R1 = PropsSI("GAS_CONSTANT", subs1)  # retorna R em J/mol·K
print(f"A constante para o Nitrogênio é {R1:.2f} J/mol.K")
