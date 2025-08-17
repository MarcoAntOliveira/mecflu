from OMPython import OMCSessionZMQ

omc = OMCSessionZMQ()

omc.sendExpression('loadFile("NitrogenGas.mo")')
print("Erros:", omc.sendExpression("getErrorString()"))

omc.sendExpression('simulate(NitrogenGas, startTime=0, stopTime=1)')
print("Simulação:", omc.sendExpression("getErrorString()"))

V_value = omc.sendExpression("val(V, 0.0)")
print("Volume calculado:", V_value)
